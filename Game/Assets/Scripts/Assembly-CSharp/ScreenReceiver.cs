using System;
using Klak.Spout;
using UnityEngine;

public class ScreenReceiver : MonoBehaviour
{
	private static Material scanlinesMaterial;

	private RenderTexture renderTexture;

	private RenderTexture renderTexturePoint;

	private bool hasRendered;

	private bool isDestroying;

	public ScreenController screenController;

	[NonSerialized]
	public bool receiving;

	private IntPtr receiver;

	private IntPtr previousReceiver = IntPtr.Zero;

	private string _sharingName = "Empty Dummy EmuVR";

	private Texture2D _texture;

	public string SharingName
	{
		get
		{
			return _sharingName;
		}
		set
		{
			if (!(_sharingName == value))
			{
				_sharingName = value;
				ResetReceiver();
			}
		}
	}

	public Texture2D Texture
	{
		get
		{
			return _texture;
		}
		set
		{
			_texture = value;
			if ((bool)screenController.screenMaterial && Application.isPlaying && !isDestroying)
			{
				UnityEngine.Object.Destroy(renderTexture);
				UnityEngine.Object.Destroy(renderTexturePoint);
				int num = ((screenController.filterMode == FilterMode.Point) ? 1 : 2);
				renderTexture = new RenderTexture(_texture.width * num, _texture.height * num, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear);
				renderTexture.wrapMode = ((!screenController.IsRenderingNoise) ? TextureWrapMode.Clamp : TextureWrapMode.Repeat);
				renderTexture.useMipMap = !screenController.IsRenderingNoise;
				renderTexture.filterMode = FilterMode.Trilinear;
				screenController.screenMaterial.SetTexture("_EmissionMap", renderTexture);
				if (screenController.filterMode == FilterMode.Point)
				{
					renderTexturePoint = new RenderTexture(_texture.width, _texture.height, 0, RenderTextureFormat.ARGB32, RenderTextureReadWrite.Linear);
					renderTexturePoint.wrapMode = TextureWrapMode.Clamp;
					renderTexturePoint.filterMode = FilterMode.Point;
					screenController.screenMaterial.SetTexture("_EmissionMap_Point", renderTexturePoint);
				}
				screenController.OnTextureShareChange(_texture);
			}
		}
	}

	private void Start()
	{
		if (scanlinesMaterial == null)
		{
			scanlinesMaterial = new Material(Shader.Find("EmuVR/Scanlines"));
			scanlinesMaterial.hideFlags = HideFlags.HideAndDontSave;
		}
		foreach (GameObject screen in screenController.screens)
		{
			OnWillRenderObjectListener.AddListener(screen, OnWillRenderObjectCallback);
		}
	}

	private void Update()
	{
		if (GameManager.isHeadless)
		{
			return;
		}
		if (receiver != IntPtr.Zero && !PluginEntry.CheckValid(receiver))
		{
			previousReceiver = receiver;
			receiver = IntPtr.Zero;
			receiving = false;
			screenController.OnTextureShareStop();
		}
		if (receiver == IntPtr.Zero)
		{
			receiver = PluginEntry.CreateReceiver(SharingName);
			if (receiver == IntPtr.Zero)
			{
				return;
			}
		}
		Util.IssuePluginEvent(PluginEntry.Event.Update, receiver);
		if (receiver != IntPtr.Zero)
		{
			IntPtr texturePointer = PluginEntry.GetTexturePointer(receiver);
			if (texturePointer != IntPtr.Zero && !receiving)
			{
				receiving = true;
				CreateNewTexture(texturePointer);
			}
		}
		hasRendered = false;
	}

	private void CreateNewTexture(IntPtr ptr)
	{
		if (ptr != IntPtr.Zero)
		{
			screenController.OnTextureShareStart();
			Texture = Texture2D.CreateExternalTexture(PluginEntry.GetTextureWidth(receiver), PluginEntry.GetTextureHeight(receiver), TextureFormat.RGBA32, false, true, ptr);
			if (previousReceiver != IntPtr.Zero)
			{
				Util.IssuePluginEvent(PluginEntry.Event.Dispose, previousReceiver);
				previousReceiver = IntPtr.Zero;
			}
		}
	}

	public void ResetReceiver()
	{
		if (receiver != IntPtr.Zero)
		{
			Util.IssuePluginEvent(PluginEntry.Event.Dispose, receiver);
			receiver = IntPtr.Zero;
			receiving = false;
		}
	}

	private void OnWillRenderObjectCallback()
	{
		if (Application.isPlaying && (bool)screenController && screenController.tvOn && !hasRendered)
		{
			hasRendered = true;
			if (screenController.receivingTexture && screenController.Scanlines)
			{
				Graphics.Blit(Texture, renderTexture, scanlinesMaterial);
			}
			else
			{
				Graphics.Blit(Texture, renderTexture);
			}
			if ((bool)renderTexturePoint)
			{
				Graphics.Blit(Texture, renderTexturePoint);
			}
		}
	}

	private void OnDestroy()
	{
		isDestroying = true;
		if (receiver != IntPtr.Zero)
		{
			Util.IssuePluginEvent(PluginEntry.Event.Dispose, receiver);
			receiver = IntPtr.Zero;
		}
		if (Texture != null)
		{
			Texture = null;
		}
		if (renderTexture != null)
		{
			UnityEngine.Object.Destroy(renderTexture);
			renderTexture = null;
		}
	}
}
