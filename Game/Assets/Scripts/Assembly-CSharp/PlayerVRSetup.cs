using System.Collections;
using System.Diagnostics;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SpatialTracking;
using UnityEngine.XR;

public class PlayerVRSetup : MonoBehaviour
{
	public enum VRSDK
	{
		Null = -1,
		None = 1,
		Oculus = 2,
		OpenVR = 3
	}

	[Header("Oculus")]
	[SerializeField]
	private Transform oculusVRRig;

	[SerializeField]
	private Camera oculusVRCamera;

	[Header("OpenVR")]
	[SerializeField]
	private Transform openVRRig;

	[SerializeField]
	private Camera openVRCamera;

	[Header("Desktop")]
	[SerializeField]
	private Camera desktopCamera;

	[Space]
	[SerializeField]
	private Transform headGroup;

	public static bool virtualDesktopInjected = false;

	private static bool openVRHasFocus = true;

	private static WaitForSecondsRealtime discardStreamingMipmapsWait = new WaitForSecondsRealtime(1f);

	private static PlayerVRSetup _instance = null;

	private static VRSDK _vrMode = VRSDK.Null;

	private static Camera _playerCamera = null;

	private static Camera _playerCameraRenderer = null;

	private static StreamingController _streamingController = null;

	private static Transform _playerRig = null;

	private static Transform _heightContainer;

	private static Transform _leftHand = null;

	private static Transform _rightHand = null;

	private static float desktopScale = 0.8f;

	private Material _playerMaterial;

	private static float _playerHue = -1f;

	public static PlayerVRSetup Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = Object.FindObjectOfType<PlayerVRSetup>();
			}
			return _instance;
		}
	}

	public static VRSDK VRMode
	{
		get
		{
			if (_vrMode == VRSDK.Null)
			{
				// OpenXR drives the OpenVR rig for every headset; see OpenXRDevice.
				_vrMode = (OpenXRDevice.IsActive ? VRSDK.OpenVR : VRSDK.None);
			}
			return _vrMode;
		}
	}

	public static bool VREnabled
	{
		get
		{
			return VRMode != VRSDK.None;
		}
	}

	public static bool HasInputFocus
	{
		get
		{
			if (VRMode == VRSDK.Oculus)
			{
				return OVRManager.hasVrFocus;
			}
			if (VRMode == VRSDK.OpenVR)
			{
				return openVRHasFocus;
			}
			return true;
		}
	}

	public static Camera PlayerCamera
	{
		get
		{
			if (_playerCamera == null)
			{
				if (VRMode == VRSDK.Oculus)
				{
					_playerCamera = Instance.oculusVRCamera;
				}
				else if (VRMode == VRSDK.OpenVR)
				{
					_playerCamera = Instance.openVRCamera;
				}
				else
				{
					_playerCamera = Instance.desktopCamera;
				}
			}
			return _playerCamera;
		}
	}

	public static Camera PlayerCameraRenderer
	{
		get
		{
			if (_playerCameraRenderer == null)
			{
				if (VREnabled)
				{
					_playerCameraRenderer = PlayerCamera;
				}
				else
				{
					_playerCameraRenderer = PlayerCamera;
					Camera[] componentsInChildren = PlayerCamera.GetComponentsInChildren<Camera>();
					foreach (Camera camera in componentsInChildren)
					{
						if (camera.transform != PlayerCamera.transform)
						{
							_playerCameraRenderer = camera;
						}
					}
				}
			}
			return _playerCameraRenderer;
		}
	}

	public static StreamingController StreamingController
	{
		get
		{
			if (_streamingController == null)
			{
				_streamingController = PlayerCamera.GetComponentInChildren<StreamingController>();
			}
			if (_streamingController == null)
			{
				_streamingController = PlayerCamera.gameObject.AddComponent<StreamingController>();
				_streamingController.streamingMipmapBias = -1.25f;
			}
			return _streamingController;
		}
	}

	public static Transform PlayerRig
	{
		get
		{
			if (_playerRig == null)
			{
				if (VRMode == VRSDK.Oculus)
				{
					_playerRig = Instance.oculusVRRig;
				}
				else if (VRMode == VRSDK.OpenVR)
				{
					_playerRig = Instance.openVRRig;
				}
				else
				{
					_playerRig = Instance.transform;
				}
			}
			return _playerRig;
		}
	}

	public static Transform HeightContainer
	{
		get
		{
			if (_heightContainer == null)
			{
				if (VRMode == VRSDK.None)
				{
					_heightContainer = PlayerCamera.transform;
				}
				else
				{
					_heightContainer = PlayerCamera.transform.parent;
				}
			}
			return _heightContainer;
		}
	}

	public static Transform LeftHand
	{
		get
		{
			if (!VREnabled)
			{
				return null;
			}
			if ((bool)_leftHand)
			{
				return _leftHand;
			}
			if (VRMode == VRSDK.Oculus)
			{
				_leftHand = PlayerRig.Find("TrackingSpace/LeftHandAnchor");
			}
			else if (VRMode == VRSDK.OpenVR)
			{
				_leftHand = PlayerRig.Find("Controller (left)");
			}
			return _leftHand;
		}
	}

	public static Transform RightHand
	{
		get
		{
			if (!VREnabled)
			{
				return null;
			}
			if ((bool)_rightHand)
			{
				return _rightHand;
			}
			if (VRMode == VRSDK.Oculus)
			{
				_rightHand = PlayerRig.Find("TrackingSpace/RightHandAnchor");
			}
			else if (VRMode == VRSDK.OpenVR)
			{
				_rightHand = PlayerRig.Find("Controller (right)");
			}
			return _rightHand;
		}
	}

	public static float PlayerScale
	{
		get
		{
			return Instance.transform.localScale.y;
		}
		set
		{
			PlayerController.ScaleTarget = value;
			desktopScale = value;
		}
	}

	private static Material PlayerMaterial
	{
		get
		{
			if (VREnabled && Instance != null && Instance._playerMaterial == null)
			{
				for (int i = 0; i < 2; i++)
				{
					if (!HandGrabber.HandGrabbers[i])
					{
						continue;
					}
					HandGrabber obj = HandGrabber.HandGrabbers[i];
					SkinnedMeshRenderer[] array = (((object)obj != null) ? obj.GetComponentsInChildren<SkinnedMeshRenderer>(true) : null);
					foreach (SkinnedMeshRenderer skinnedMeshRenderer in array)
					{
						if (skinnedMeshRenderer.sharedMaterial.name.StartsWith("HandFresnel"))
						{
							if (Instance._playerMaterial == null)
							{
								Instance._playerMaterial = Object.Instantiate(skinnedMeshRenderer.sharedMaterial);
							}
							skinnedMeshRenderer.sharedMaterial = Instance._playerMaterial;
						}
					}
				}
			}
			return Instance._playerMaterial;
		}
	}

	public static float PlayerHue
	{
		get
		{
			if (!(_playerHue >= 0f))
			{
				return 0.575f;
			}
			return _playerHue;
		}
		set
		{
			_playerHue = ((value >= 0f) ? value : 0.575f);
			Material playerMaterial = PlayerMaterial;
			if ((object)playerMaterial != null)
			{
				playerMaterial.SetColor("_BaseColor", Color.HSVToRGB(_playerHue, 0.47f, 1f));
			}
		}
	}

	private void Awake()
	{
		if (VREnabled)
		{
			desktopCamera.gameObject.SetActive(false);
			PlayerRig.SetParent(base.transform);
			PlayerRig.localPosition = Vector3.zero;
			PlayerRig.localRotation = Quaternion.identity;
			PlayerRig.localScale = Vector3.one;
			PlayerRig.gameObject.SetActive(true);
			Transform transform = headGroup.Find("ObstacleCollider");
			if ((bool)transform)
			{
				Object.Destroy(transform.gameObject);
			}
			PlayerScale = Settings.PlayerScale * 0.8f;
			CommandBuffer commandBuffer = new CommandBuffer();
			commandBuffer.ClearRenderTarget(false, true, Color.black);
			PlayerCamera.AddCommandBuffer(CameraEvent.BeforeGBuffer, commandBuffer);
			// Unity 6 no longer moves the camera with the headset by itself.
			PlayerCamera.gameObject.AddComponent<TrackedPoseDriver>().SetPoseSource(TrackedPoseDriver.DeviceType.GenericXRDevice, TrackedPoseDriver.TrackedPose.Center);
			XRSettings.gameViewRenderMode = GameViewRenderMode.RightEye;
		}
		else
		{
			PlayerScale = desktopScale;
		}
		if (VRMode == VRSDK.Oculus)
		{
			foreach (ProcessModule module in Process.GetCurrentProcess().Modules)
			{
				if (module.ModuleName.Contains("VirtualDesktop.Injector"))
				{
					virtualDesktopInjected = true;
					break;
				}
			}
		}
		Transform transform2 = headGroup.Find("HeadShadow");
		if (!VREnabled)
		{
			Object.Destroy(transform2.gameObject);
		}
		Renderer component;
		headGroup.Find("Nose").GetComponent<Renderer>(out component);
		Renderer component2;
		headGroup.Find("Nose/Clown").GetComponent<Renderer>(out component2);
		if (VREnabled && !string.IsNullOrEmpty(Settings.Nose))
		{
			component.gameObject.SetActive(true);
			if ((bool)transform2)
			{
				transform2.localPosition = new Vector3(0f, 0f, -0.02f);
				transform2.localScale = new Vector3(1.25f, 0.7f, 1.25f);
			}
			Color color;
			if (ColorUtility.TryParseHtmlString(Settings.Nose, out color))
			{
				if (!string.IsNullOrEmpty(Settings.NoseOffset))
				{
					string[] array = Settings.NoseOffset.Split(',');
					if (array.Length == 3)
					{
						float y = Settings.ParseFloat(array[0], 0f, -2f, 2f) * 0.01f;
						float z = Settings.ParseFloat(array[1], 0f, -1f, 1f) * 0.01f;
						float num = Settings.ParseFloat(array[2], 1f, 0.5f, 1.5f);
						component.transform.Translate(0f, y, z, Space.Self);
						component.transform.localScale *= num;
					}
				}
				component.material.SetColor("_Color", color);
				component.enabled = true;
			}
			else
			{
				component2.enabled = true;
			}
		}
		else
		{
			Object.Destroy(component.gameObject);
		}
		headGroup.SetParent(PlayerCamera.transform);
		headGroup.localPosition = Vector3.zero;
		headGroup.localRotation = Quaternion.identity;
		headGroup.localScale = Vector3.one;
		PlayerCamera.nearClipPlane = 0.002f;
		if (LevelSerializer.playerPosition != null)
		{
			LevelSerializer.LoadPlayerPosition();
		}
		StartCoroutine(DiscardStreamingMipmaps());
	}

	private void Start()
	{
		int num = 60;
		if (VREnabled)
		{
			num = Mathf.RoundToInt(OpenXRDevice.RefreshRate);
		}
		if (VRMode == VRSDK.Oculus)
		{
			OVRManager.eyeTextureFormat = OVRManager.EyeTextureFormat.R11G11B10_FP;
		}
		if (VREnabled)
		{
			PlayerHue = Settings.PlayerHue;
		}
		else
		{
			Application.targetFrameRate = num;
		}
		Time.fixedDeltaTime = 1f / (float)Mathf.Min(num, 90);
		float num2 = 60f / (float)Mathf.Min(num, 90);
		Physics.defaultSolverIterations = Mathf.RoundToInt(num2 * 20f);
		Physics.defaultSolverVelocityIterations = Mathf.RoundToInt(num2 * 4f);
	}

	private void OnEnable()
	{
		if (VRMode == VRSDK.OpenVR)
		{
			SteamVR_Events.InputFocus.Listen(OnOpenVRInputFocus);
		}
	}

	private void OnDisable()
	{
		if (VRMode == VRSDK.OpenVR)
		{
			SteamVR_Events.InputFocus.Remove(OnOpenVRInputFocus);
		}
	}

	private void OnOpenVRInputFocus(bool hasFocus)
	{
		openVRHasFocus = hasFocus;
	}

	private IEnumerator DiscardStreamingMipmaps()
	{
		while (true)
		{
			Texture.streamingTextureDiscardUnusedMips = true;
			yield return null;
			Texture.streamingTextureDiscardUnusedMips = false;
			yield return discardStreamingMipmapsWait;
		}
	}
}
