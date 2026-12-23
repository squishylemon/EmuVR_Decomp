using System.Collections;
using System.Collections.Generic;
using TMPro;
using UnityEngine;

public class LabelTextRendererManager : MonoBehaviour
{
	private static LabelTextRendererManager _instance = null;

	private static Dictionary<string, LabelTextRenderer> renderers = new Dictionary<string, LabelTextRenderer>();

	[SerializeField]
	private Camera camera;

	[SerializeField]
	private LabelTextRenderer defaultRenderer;

	[SerializeField]
	private LabelTextRenderer genericSystem;

	[SerializeField]
	private LabelTextRenderer genericCart;

	private Queue<ILabelRenderer> labelRenderers = new Queue<ILabelRenderer>();

	public static LabelTextRendererManager Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = Object.FindObjectOfType<LabelTextRendererManager>() ?? Object.Instantiate(Resources.Load<GameObject>("LabelTextRenderers/LabelTextRendererManager")).GetComponent<LabelTextRendererManager>();
				Object.DontDestroyOnLoad(_instance.gameObject);
			}
			return _instance;
		}
	}

	private void Update()
	{
		int num = 0;
		while (labelRenderers.Count > 0)
		{
			ILabelRenderer labelRenderer = labelRenderers.Dequeue();
			if (labelRenderer != null)
			{
				labelRenderer.LoadLabel();
			}
			if (num <= 30 && !PlayerVRSetup.VREnabled)
			{
				num++;
				continue;
			}
			break;
		}
	}

	public static void AddLabelRenderer(string title, ILabelRenderer labelRenderer)
	{
		if (!GameManager.isHeadless && !LabelData.CheckLabel(title, labelRenderer.LabelRenderer))
		{
			Instance.labelRenderers.Enqueue(labelRenderer);
			if (!Application.isEditor)
			{
				labelRenderer.LabelRenderer.sharedMaterial.mainTexture = LabelData.loadingIcon;
			}
		}
	}

	public static void AddLabelRenderer(string title, ILabelRenderer labelRenderer, List<Renderer> renderers)
	{
		if (GameManager.isHeadless)
		{
			return;
		}
		bool flag = false;
		foreach (Renderer renderer in renderers)
		{
			if (!LabelData.CheckLabel(title, renderer))
			{
				flag = true;
			}
		}
		if (flag)
		{
			Instance.labelRenderers.Enqueue(labelRenderer);
		}
	}

	public static RenderTexture RenderText(string title, int width, int height, LabelTextRenderer.LabelType labelType)
	{
		switch (labelType)
		{
		case LabelTextRenderer.LabelType.GenericSystem:
			return RenderText(title, width, height, Instance.genericSystem);
		case LabelTextRenderer.LabelType.GenericCart:
			return RenderText(title, width, height, Instance.genericCart);
		default:
			return null;
		}
	}

	public static RenderTexture RenderText(string text, int width, int height, LabelTextRenderer prefab, RenderTexture renderTexture = null)
	{
		if (prefab == null)
		{
			prefab = Instance.defaultRenderer;
		}
		LabelTextRenderer value;
		if (!renderers.TryGetValue(prefab.name, out value))
		{
			value = Object.Instantiate(prefab.gameObject).GetComponent<LabelTextRenderer>();
			value.transform.SetParent(Instance.transform);
			value.transform.localPosition = new Vector3(0f, 0f, 0.5f);
			value.transform.localRotation = Quaternion.identity;
			RectTransform component = value.GetComponent<RectTransform>();
			value.transform.localScale = new Vector3((float)width / (256f * component.rect.width), (float)height / (256f * component.rect.height), 1f / 256f);
			renderers.Add(prefab.name, value);
		}
		value.gameObject.SetActive(true);
		foreach (TextMeshProUGUI title in value.titles)
		{
			title.text = text;
			if (title.enableAutoSizing)
			{
				continue;
			}
			title.fontSize = title.fontSizeMax;
			for (int i = 0; i < 300; i++)
			{
				title.fontSize -= 0.3f;
				title.ForceMeshUpdate();
				if (!title.isTextOverflowing && !title.isTextTruncated)
				{
					break;
				}
				if (title.fontSize < title.fontSizeMin)
				{
					title.fontSize = title.fontSizeMin;
					break;
				}
			}
		}
		if (renderTexture == null)
		{
			renderTexture = RenderTexture.GetTemporary(width, height, 0, RenderTextureFormat.ARGB32);
		}
		Instance.camera.backgroundColor = value.background.color;
		Instance.camera.targetTexture = renderTexture;
		Instance.camera.Render();
		Instance.camera.targetTexture = null;
		value.gameObject.SetActive(false);
		return renderTexture;
	}

	public static void LoadGenericLabel(string title, Renderer renderer, int width, int height, LabelTextRenderer.LabelType labelType)
	{
		Instance.StartCoroutine(Instance.LoadGenericLabelCoroutine(title, renderer, width, height, labelType));
	}

	private IEnumerator LoadGenericLabelCoroutine(string title, Renderer renderer, int width, int height, LabelTextRenderer.LabelType labelType)
	{
		string id = ((labelType == LabelTextRenderer.LabelType.GenericSystem) ? "generic_system: " : "generic_medium: ") + title;
		string loadingId = id + "_loading";
		if (LabelData.CheckLabel(loadingId, renderer))
		{
			while (!LabelData.CheckLabel(id, renderer) && !(renderer == null))
			{
				yield return null;
			}
		}
		else
		{
			if (LabelData.UpdateRenderer(id, renderer))
			{
				yield break;
			}
			string hash = HashCode.Of(id);
			Texture cachedTexture = null;
			bool isDone = false;
			BC7Enc.LoadDDS(hash, (Texture2D tex) =>
			{
				isDone = true;
				cachedTexture = tex;
			});
			while (!isDone)
			{
				yield return null;
			}
			if ((bool)cachedTexture)
			{
				LabelData.AddLabel(id, cachedTexture, renderer);
				yield break;
			}
			RenderTexture renderTexture = RenderText(title, width, height, labelType);
			RenderTexture texture = LabelData.BlitLoadingOverlay(renderTexture);
			LabelData.AddLabel(loadingId, texture, renderer, false);
			isDone = false;
			Texture2D compressedTex = null;
			BC7Enc.Encode(renderTexture, TextureFormat.DXT5, 7, (Texture2D tex) =>
			{
				compressedTex = tex;
				isDone = true;
			});
			while (!isDone)
			{
				yield return null;
			}
			LabelData.AddLabel(id, compressedTex, renderer, false);
			BC7Enc.SaveDDS(hash, compressedTex);
		}
	}
}
