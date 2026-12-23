using System.Collections.Generic;
using EmuVR.InputManager;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.XR;

public class SelectableManager : MonoBehaviour
{
	private static Color OutlineColorDefault = Color.white;

	private static Color HighlightColorDefault = new Color(0.5f, 1f, 0.5f);

	private static Color SocketColorDefault = new Color(1f, 0.3f, 1f);

	private static Color OutlineColorFrozen = new Color(1f, 0.4f, 0.4f);

	private static Color HighlightColorFrozen = new Color(0.7f, 0.5f, 0.6f);

	private static Camera playerCamera;

	private static CommandBuffer commandBuffer;

	private static Material silhouetteMaterial;

	private static Material outlineMaterial;

	private static LongPressControl longPressControl;

	private static Selectable currentSelectable;

	private static CameraEvent cameraEvent = CameraEvent.AfterForwardAlpha;

	private static List<Renderer> childRenderers = new List<Renderer>();

	private static List<Material> childMaterials = new List<Material>();

	public static float _highlightIntensity;

	public static Color _outlineColor;

	public static Color _highlightColor;

	public static Color _socketColor;

	private static GameObject _selectedObject;

	private static List<GameObject> _hoveredObjects = new List<GameObject>();

	private static List<GameObject> _socketObjects = new List<GameObject>();

	public static float HighlightIntensity
	{
		get
		{
			return _highlightIntensity;
		}
		set
		{
			_highlightIntensity = value;
			if ((bool)outlineMaterial)
			{
				outlineMaterial.SetFloat("intensity", value);
			}
		}
	}

	public static Color OutlineColor
	{
		get
		{
			return _outlineColor;
		}
		set
		{
			_outlineColor = value;
			if ((bool)outlineMaterial)
			{
				outlineMaterial.SetColor("outlineColor", value);
			}
		}
	}

	public static Color HighlightColor
	{
		get
		{
			return _highlightColor;
		}
		set
		{
			_highlightColor = value;
			if ((bool)outlineMaterial)
			{
				outlineMaterial.SetColor("highlightColor", value);
			}
		}
	}

	public static Color SocketColor
	{
		get
		{
			return _socketColor;
		}
		set
		{
			_socketColor = value;
			if ((bool)outlineMaterial)
			{
				outlineMaterial.SetColor("socketColor", value);
			}
		}
	}

	public static GameObject SelectedObject
	{
		get
		{
			return _selectedObject;
		}
		set
		{
			if ((bool)value)
			{
				currentSelectable = value.GetComponent<Selectable>();
			}
			else if ((bool)ObjectGrabber.carriedObject)
			{
				currentSelectable = _selectedObject.GetComponent<Selectable>();
			}
			else
			{
				currentSelectable = null;
			}
			_selectedObject = value;
			if ((bool)playerCamera)
			{
				UpdateHighlightCommandBuffer();
			}
		}
	}

	public static bool SelectedIsGrabbable
	{
		get
		{
			if ((bool)currentSelectable)
			{
				return currentSelectable.CanGrab;
			}
			return false;
		}
	}

	public static void AddHovered(GameObject hovered)
	{
		if (!_hoveredObjects.Contains(hovered))
		{
			_hoveredObjects.Add(hovered);
			if ((bool)playerCamera)
			{
				UpdateHighlightCommandBuffer();
			}
		}
	}

	public static void RemoveHovered(GameObject hovered)
	{
		if (_hoveredObjects.Contains(hovered))
		{
			_hoveredObjects.Remove(hovered);
			if ((bool)playerCamera)
			{
				UpdateHighlightCommandBuffer();
			}
		}
	}

	public static void AddSocket(GameObject socket)
	{
		if (!_socketObjects.Contains(socket))
		{
			_socketObjects.Add(socket);
			if ((bool)playerCamera)
			{
				UpdateHighlightCommandBuffer();
			}
		}
	}

	public static void RemoveSocket(GameObject socket)
	{
		if (_socketObjects.Contains(socket))
		{
			_socketObjects.Remove(socket);
			if ((bool)playerCamera)
			{
				UpdateHighlightCommandBuffer();
			}
		}
	}

	private void Awake()
	{
		commandBuffer = new CommandBuffer();
		commandBuffer.name = "Highlight Command Buffer";
	}

	private void Start()
	{
		longPressControl = new LongPressControl(this);
		playerCamera = PlayerVRSetup.PlayerCameraRenderer;
		silhouetteMaterial = new Material(Shader.Find("Highlight/Silhouette"));
		outlineMaterial = new Material(Shader.Find("Highlight/Outline"));
		Reload();
	}

	public static void Reload()
	{
		HighlightIntensity = 5f;
		HighlightColor = HighlightColorDefault;
		SocketColor = SocketColorDefault;
		OutlineColor = OutlineColorDefault;
	}

	private void Update()
	{
		if (((bool)SelectedObject || (bool)ObjectGrabber.carriedObject) && !GameSystem.ControlledSystem && currentSelectable != null)
		{
			if (longPressControl.GetLongPress(Button.EngageSystem))
			{
				currentSelectable.Message("Action1");
			}
			if (longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.Canceled))
			{
				currentSelectable.Message("Action1Short");
			}
			if (longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.Triggered))
			{
				currentSelectable.Message("Action1Long");
			}
			if (longPressControl.GetLongPress(Button.ToggleTV))
			{
				currentSelectable.Message("Action2");
			}
			if (longPressControl.GetLongPress(Button.ToggleTV, LongPressMode.Canceled))
			{
				currentSelectable.Message("Action2Short");
			}
			if (longPressControl.GetLongPress(Button.ToggleTV, LongPressMode.Triggered))
			{
				currentSelectable.Message("Action2Long");
			}
		}
		if (!PlayerVRSetup.VREnabled)
		{
			return;
		}
		for (int i = 0; i < 2; i++)
		{
			if ((bool)HandGrabber.HandGrabbers[i].GrabbedObject && InputManager.GetButtonDown((i == 0) ? Button.ActionLeft : Button.ActionRight))
			{
				HandGrabber.HandGrabbers[i].GrabbedObject.GetComponent<Selectable>().Message("Action1");
			}
		}
	}

	public static void Clear()
	{
		_socketObjects.Clear();
		_hoveredObjects.Clear();
		SelectedObject = null;
	}

	public static void UpdateHighlightCommandBuffer()
	{
		if ((bool)playerCamera)
		{
			playerCamera.RemoveCommandBuffer(cameraEvent, commandBuffer);
		}
		if (Settings.HideHUD || playerCamera == null || (SelectedObject == null && _hoveredObjects.Count == 0 && _socketObjects.Count == 0))
		{
			return;
		}
		commandBuffer.Clear();
		commandBuffer.DisableShaderKeyword("OUTLINE_MODE");
		commandBuffer.DisableShaderKeyword("HIGHLIGHT_MODE");
		commandBuffer.DisableShaderKeyword("VR_OUTLINE_MODE");
		if (PlayerVRSetup.VREnabled)
		{
			commandBuffer.EnableShaderKeyword("VR_OUTLINE_MODE");
		}
		int num = Shader.PropertyToID("_CopyScreen");
		if (XRSettings.enabled)
		{
			commandBuffer.GetTemporaryRT(num, XRSettings.eyeTextureDesc.width, XRSettings.eyeTextureDesc.height, 0, FilterMode.Point, XRSettings.eyeTextureDesc.colorFormat);
		}
		else
		{
			commandBuffer.GetTemporaryRT(num, -1, -1, 0, FilterMode.Point, RenderTextureFormat.DefaultHDR);
		}
		commandBuffer.SetRenderTarget(num);
		commandBuffer.Blit(BuiltinRenderTextureType.CameraTarget, num);
		int num2 = Shader.PropertyToID("_Test");
		commandBuffer.GetTemporaryRT(num2, -1, -1, 0, FilterMode.Bilinear);
		commandBuffer.SetRenderTarget(num2);
		commandBuffer.ClearRenderTarget(false, true, Color.black);
		int num3;
		Color outlineColor;
		if ((bool)SelectedObject)
		{
			num3 = (FlexNetworkTransform.IsFrozen(SelectedObject.transform) ? 1 : 0);
			if (num3 != 0)
			{
				outlineColor = OutlineColorFrozen;
				goto IL_018e;
			}
		}
		else
		{
			num3 = 0;
		}
		outlineColor = OutlineColorDefault;
		goto IL_018e;
		IL_018e:
		OutlineColor = outlineColor;
		HighlightColor = ((num3 != 0) ? HighlightColorFrozen : HighlightColorDefault);
		if (SelectedObject != null)
		{
			SelectedObject.GetComponentsInChildren(childRenderers);
			foreach (Renderer childRenderer in childRenderers)
			{
				if (!(childRenderer is LineRenderer))
				{
					childRenderer.GetSharedMaterials(childMaterials);
					for (int i = 0; i < childMaterials.Count; i++)
					{
						commandBuffer.DrawRenderer(childRenderer, silhouetteMaterial, i, 0);
					}
				}
			}
			commandBuffer.EnableShaderKeyword("OUTLINE_MODE");
		}
		if (_hoveredObjects.Count > 0)
		{
			foreach (GameObject hoveredObject in _hoveredObjects)
			{
				hoveredObject.GetComponentsInChildren(childRenderers);
				foreach (Renderer childRenderer2 in childRenderers)
				{
					if (!(childRenderer2 is LineRenderer))
					{
						childRenderer2.GetSharedMaterials(childMaterials);
						for (int j = 0; j < childMaterials.Count; j++)
						{
							commandBuffer.DrawRenderer(childRenderer2, silhouetteMaterial, j, 1);
						}
					}
				}
			}
			commandBuffer.EnableShaderKeyword("HIGHLIGHT_MODE");
		}
		if (_socketObjects.Count > 0)
		{
			for (int num4 = _socketObjects.Count - 1; num4 >= 0; num4--)
			{
				if (_socketObjects[num4] == null)
				{
					_socketObjects.Remove(_socketObjects[num4]);
				}
				else
				{
					_socketObjects[num4].GetComponentsInChildren(childRenderers);
					foreach (Renderer childRenderer3 in childRenderers)
					{
						if (!(childRenderer3 is LineRenderer))
						{
							childRenderer3.GetSharedMaterials(childMaterials);
							for (int k = 0; k < childMaterials.Count; k++)
							{
								commandBuffer.DrawRenderer(childRenderer3, silhouetteMaterial, k, 2);
							}
						}
					}
				}
			}
			commandBuffer.EnableShaderKeyword("OUTLINE_MODE");
		}
		commandBuffer.SetGlobalTexture("_SceneTex", num);
		commandBuffer.Blit(num2, BuiltinRenderTextureType.CameraTarget, outlineMaterial);
		commandBuffer.ReleaseTemporaryRT(num);
		commandBuffer.ReleaseTemporaryRT(num2);
		playerCamera.AddCommandBuffer(cameraEvent, commandBuffer);
	}
}
