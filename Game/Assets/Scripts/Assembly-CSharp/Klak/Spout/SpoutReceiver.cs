using System;
using UnityEngine;

namespace Klak.Spout
{
	[AddComponentMenu("Klak/Spout/Spout Receiver")]
	public sealed class SpoutReceiver : MonoBehaviour
	{
		[SerializeField]
		private string _sourceName;

		[SerializeField]
		private RenderTexture _targetTexture;

		[SerializeField]
		private Renderer _targetRenderer;

		[SerializeField]
		private string _targetMaterialProperty;

		[SerializeField]
		private bool _keepLastFrameOnTextureLost;

		private RenderTexture _receivedTexture;

		private IntPtr _plugin;

		private Texture2D _sharedTexture;

		private Material _blitMaterial;

		private MaterialPropertyBlock _propertyBlock;

		public string sourceName
		{
			get
			{
				return _sourceName;
			}
			set
			{
				if (!(_sourceName == value))
				{
					_sourceName = value;
					RequestReconnect();
				}
			}
		}

		public RenderTexture targetTexture
		{
			get
			{
				return _targetTexture;
			}
			set
			{
				_targetTexture = value;
			}
		}

		public Renderer targetRenderer
		{
			get
			{
				return _targetRenderer;
			}
			set
			{
				_targetRenderer = value;
			}
		}

		public string targetMaterialProperty
		{
			get
			{
				return _targetMaterialProperty;
			}
			set
			{
				_targetMaterialProperty = value;
			}
		}

		public bool keepLastFrameOnTextureLost
		{
			get
			{
				return _keepLastFrameOnTextureLost;
			}
			set
			{
				_keepLastFrameOnTextureLost = value;
			}
		}

		public Texture receivedTexture
		{
			get
			{
				if (!(_targetTexture != null))
				{
					return _receivedTexture;
				}
				return _targetTexture;
			}
		}

		internal void RequestReconnect()
		{
			OnDisable();
		}

		private void OnDisable()
		{
			if (_plugin != IntPtr.Zero)
			{
				Util.IssuePluginEvent(PluginEntry.Event.Dispose, _plugin);
				_plugin = IntPtr.Zero;
			}
			Util.Destroy(_sharedTexture);
		}

		private void OnDestroy()
		{
			Util.Destroy(_blitMaterial);
			Util.Destroy(_receivedTexture);
		}

		private void Update()
		{
			if (_plugin != IntPtr.Zero && !PluginEntry.CheckValid(_plugin))
			{
				Util.IssuePluginEvent(PluginEntry.Event.Dispose, _plugin);
				_plugin = IntPtr.Zero;
			}
			if (_plugin == IntPtr.Zero)
			{
				_plugin = PluginEntry.CreateReceiver(_sourceName);
				if (_plugin == IntPtr.Zero)
				{
					return;
				}
			}
			Util.IssuePluginEvent(PluginEntry.Event.Update, _plugin);
			IntPtr texturePointer = PluginEntry.GetTexturePointer(_plugin);
			int textureWidth = PluginEntry.GetTextureWidth(_plugin);
			int textureHeight = PluginEntry.GetTextureHeight(_plugin);
			if (_sharedTexture != null && (textureWidth != _sharedTexture.width || textureHeight != _sharedTexture.height))
			{
				Util.Destroy(_sharedTexture);
				if (!keepLastFrameOnTextureLost)
				{
					Util.Destroy(_receivedTexture);
				}
			}
			if (_sharedTexture == null && texturePointer != IntPtr.Zero)
			{
				_sharedTexture = Texture2D.CreateExternalTexture(textureWidth, textureHeight, TextureFormat.ARGB32, false, false, texturePointer);
				_sharedTexture.hideFlags = HideFlags.DontSave;
				Util.Destroy(_receivedTexture);
			}
			else if (_sharedTexture == null && _receivedTexture != null && !_keepLastFrameOnTextureLost)
			{
				Util.Destroy(_receivedTexture);
			}
			if (_sharedTexture != null)
			{
				if (_blitMaterial == null)
				{
					_blitMaterial = new Material(Shader.Find("Hidden/Spout/Blit"));
					_blitMaterial.hideFlags = HideFlags.DontSave;
				}
				if (_targetTexture != null)
				{
					Graphics.Blit(_sharedTexture, _targetTexture, _blitMaterial, 1);
				}
				else
				{
					if (_receivedTexture == null)
					{
						Debug.Log("create received texture");
						_receivedTexture = new RenderTexture(_sharedTexture.width, _sharedTexture.height, 0);
						_receivedTexture.hideFlags = HideFlags.DontSave;
					}
					Graphics.Blit(_sharedTexture, _receivedTexture, _blitMaterial, 1);
				}
			}
			if (_targetRenderer != null && (receivedTexture != null || !keepLastFrameOnTextureLost))
			{
				if (_propertyBlock == null)
				{
					_propertyBlock = new MaterialPropertyBlock();
				}
				_targetRenderer.GetPropertyBlock(_propertyBlock);
				_propertyBlock.SetTexture(_targetMaterialProperty, (receivedTexture != null) ? receivedTexture : Texture2D.blackTexture);
				_targetRenderer.SetPropertyBlock(_propertyBlock);
			}
		}
	}
}
