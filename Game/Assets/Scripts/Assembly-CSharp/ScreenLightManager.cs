using System;
using System.Collections.Generic;
using Unity.Collections;
using UnityEngine;
using UnityEngine.Rendering;

public class ScreenLightManager : MonoBehaviour
{
	[NonSerialized]
	public static bool updateLightColors = true;

	private float screenLightRate = 30f;

	private float screenLightTimer;

	private bool async = true;

	private Queue<AsyncGPUReadbackRequest> asyncRequests = new Queue<AsyncGPUReadbackRequest>();

	private List<ScreenController> screenControllers = new List<ScreenController>();

	public Shader blitShader;

	private Material blitMaterial;

	private bool debugMode;

	private Transform debugCube;

	private Material debugMat;

	private RenderTexture debugTexture;

	private int debugWidth;

	private int debugHeight;

	private RenderTexture[] swap = new RenderTexture[2];

	private RenderTexture[] rt = new RenderTexture[1];

	private int[] widths = new int[1];

	private int[] heights = new int[1];

	private int[] colorSum = new int[3];

	private void Start()
	{
		blitMaterial = new Material(blitShader);
		blitMaterial.hideFlags = HideFlags.HideAndDontSave;
	}

	private void Update()
	{
		if (!async)
		{
			screenLightTimer += Time.unscaledDeltaTime;
			if (!(screenLightTimer > 1f / screenLightRate))
			{
				return;
			}
			screenLightTimer = 0f;
		}
		screenControllers.Clear();
		foreach (ScreenController screenController in ScreenController.screenControllers)
		{
			if (screenController.IsRenderingLight)
			{
				screenControllers.Add(screenController);
			}
		}
		if (screenControllers.Count <= 0)
		{
			return;
		}
		if (Settings.ScreenLightColorUpdate == 0 || (Settings.ScreenLightColorUpdate == 1 && !updateLightColors))
		{
			foreach (ScreenController screenController2 in screenControllers)
			{
				screenController2.LightColor = Color.gray;
			}
			return;
		}
		if (rt.Length < screenControllers.Count)
		{
			rt = new RenderTexture[screenControllers.Count];
			widths = new int[screenControllers.Count];
			heights = new int[screenControllers.Count];
		}
		int num = 0;
		int num2 = 0;
		for (int i = 0; i < screenControllers.Count; i++)
		{
			rt[i] = screenControllers[i].GetBlitTexture();
			widths[i] = rt[i].width;
			heights[i] = rt[i].height;
			num2 += heights[i];
			if (widths[i] > num)
			{
				num = widths[i];
			}
		}
		RenderTexture.ReleaseTemporary(swap[0]);
		RenderTexture.ReleaseTemporary(swap[1]);
		swap[0] = RenderTexture.GetTemporary(num, num2, 0);
		swap[1] = RenderTexture.GetTemporary(num, num2, 0);
		int num3 = 0;
		int num4 = 1;
		float num5 = 0f;
		for (int j = 0; j < screenControllers.Count; j++)
		{
			num4 = num3;
			num3 = (num3 + 1) % 2;
			Vector2 vector = new Vector2((float)widths[j] / (float)num, (float)heights[j] / (float)num2);
			blitMaterial.SetVector("_Offset", new Vector3(vector.x, vector.y, num5));
			blitMaterial.SetTexture("_SecondaryTex", rt[j]);
			Graphics.Blit(swap[num4], swap[num3], blitMaterial);
			RenderTexture.ReleaseTemporary(rt[j]);
			num5 += (float)heights[j] / (float)num2;
		}
		Color32[] array = null;
		NativeArray<Color32> nativeArray = default(NativeArray<Color32>);
		if (async)
		{
			if (asyncRequests.Count < 4)
			{
				asyncRequests.Enqueue(AsyncGPUReadback.Request(swap[num3]));
			}
			while (asyncRequests.Count > 0)
			{
				AsyncGPUReadbackRequest asyncGPUReadbackRequest = asyncRequests.Peek();
				if (asyncGPUReadbackRequest.hasError)
				{
					asyncRequests.Dequeue();
					continue;
				}
				if (!asyncGPUReadbackRequest.done)
				{
					break;
				}
				nativeArray = asyncGPUReadbackRequest.GetData<Color32>();
				asyncRequests.Dequeue();
			}
		}
		else
		{
			RenderTexture active = RenderTexture.active;
			RenderTexture.active = swap[num3];
			Texture2D texture2D = new Texture2D(swap[num3].width, swap[num3].height, TextureFormat.ARGB32, false);
			texture2D.ReadPixels(new Rect(0f, 0f, texture2D.width, texture2D.height), 0, 0);
			RenderTexture.active = active;
			array = texture2D.GetPixels32();
			UnityEngine.Object.DestroyImmediate(texture2D);
		}
		if (async && !nativeArray.IsCreated)
		{
			return;
		}
		int num6 = (async ? nativeArray.Length : array.Length);
		if (num6 != num * num2)
		{
			return;
		}
		int num7 = num6 - 1;
		for (int k = 0; k < screenControllers.Count; k++)
		{
			if (num7 < 0)
			{
				break;
			}
			int num8 = 0;
			colorSum[0] = (colorSum[1] = (colorSum[2] = 0));
			int num9 = heights[k] * num;
			for (int l = 0; l < num9; l++)
			{
				if (num7 < 0)
				{
					break;
				}
				Color32 color = (async ? nativeArray[num7] : array[num7]);
				if (color.r + color.g + color.b > 100)
				{
					colorSum[0] += color.r;
					colorSum[1] += color.g;
					colorSum[2] += color.b;
					num8++;
				}
				num7--;
			}
			int num10 = heights[k] * widths[k];
			num8 = (int)((float)num10 - (float)(num10 - num8) * 0.8f);
			colorSum[0] /= num8;
			colorSum[1] /= num8;
			colorSum[2] /= num8;
			Color32 color2 = new Color32((byte)colorSum[0], (byte)colorSum[1], (byte)colorSum[2], byte.MaxValue);
			screenControllers[k].LightColor = color2;
		}
		if (debugMode)
		{
			UpdateDebugTexture(swap[num3]);
		}
	}

	private void UpdateDebugTexture(RenderTexture texture)
	{
		if (texture.width != debugWidth || texture.height != debugHeight)
		{
			if (debugCube == null)
			{
				debugCube = GameObject.CreatePrimitive(PrimitiveType.Cube).transform;
				debugCube.name = "DebugCube";
				debugCube.position = new Vector3(-1.565f, 1.242f, 2.17f);
				debugCube.rotation = Quaternion.Euler(0f, 180f, 0f);
				debugMat = debugCube.GetComponent<Renderer>().material;
				debugMat.EnableKeyword("_EMISSION");
				debugMat.SetColor("_Color", Color.black);
				debugMat.SetColor("_EmissionColor", Color.white);
				debugMat.SetFloat("_Metallic", 1f);
				debugMat.SetFloat("_Glossiness", 0f);
				debugMat.color = Color.black;
				UnityEngine.Object.DestroyImmediate(debugCube.GetComponent<Collider>());
			}
			foreach (Transform item in debugCube)
			{
				UnityEngine.Object.Destroy(item.gameObject);
			}
			float num = 0.5f - (float)heights[0] / (float)texture.height / 2f;
			for (int i = 0; i < screenControllers.Count; i++)
			{
				Transform obj = GameObject.CreatePrimitive(PrimitiveType.Cube).transform;
				obj.name = "child" + i;
				UnityEngine.Object.DestroyImmediate(obj.GetComponent<Collider>());
				obj.parent = debugCube;
				Material material = obj.gameObject.GetComponent<MeshRenderer>().material;
				material.EnableKeyword("_EMISSION");
				material.SetTexture("_EmissionMap", Texture2D.whiteTexture);
				material.SetColor("_Color", Color.black);
				material.SetFloat("_Metallic", 1f);
				material.SetFloat("_Glossiness", 0f);
				obj.localPosition = new Vector3(-0.002f, num, -1f);
				obj.localRotation = Quaternion.identity;
				obj.localScale = new Vector3(1.2f, (float)heights[i] / (float)texture.height, 1f);
				if (i < screenControllers.Count - 1)
				{
					num -= (float)(heights[i] + heights[i + 1]) / 2f / (float)texture.height;
				}
			}
			UnityEngine.Object.Destroy(debugTexture);
			debugTexture = new RenderTexture(texture.width, texture.height, 0, RenderTextureFormat.ARGB32);
			debugTexture.filterMode = FilterMode.Point;
			debugMat.SetTexture("_EmissionMap", debugTexture);
			debugWidth = texture.width;
			debugHeight = texture.height;
			float num2 = Mathf.Max(debugWidth, debugHeight);
			debugCube.localScale = new Vector3((float)debugWidth / num2, (float)debugHeight / num2, 0.001f);
		}
		for (int j = 0; j < screenControllers.Count; j++)
		{
			Transform child = debugCube.GetChild(j);
			if ((object)child != null)
			{
				MeshRenderer component = child.GetComponent<MeshRenderer>();
				if ((object)component != null)
				{
					component.material.SetColor("_EmissionColor", screenControllers[j].LightColor);
				}
			}
		}
		Graphics.Blit(texture, debugTexture);
	}
}
