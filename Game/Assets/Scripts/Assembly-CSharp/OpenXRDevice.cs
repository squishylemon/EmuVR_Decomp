using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.XR;
using UnityEngine.XR.Management;
using Valve.VR;

// Unity 6 has no built-in OpenVR/Oculus support, so VR runs through OpenXR.
// The game keeps using its SteamVR rig and input code; this class supplies the headset, poses,
// buttons and haptics that used to come from the OpenVR runtime, in OpenVR's own structures.
public static class OpenXRDevice
{
	public const int HMD_INDEX = 0;

	public const int LEFT_INDEX = 1;

	public const int RIGHT_INDEX = 2;

	// Bit numbers that OpenVR's legacy input reports, as SteamVRInput expects them.
	private const int BIT_MENU = 1;

	private const int BIT_GRIP = 2;

	private const int BIT_A = 7;

	private const int BIT_START = 10;

	private const int BIT_AXIS0 = 32;

	private const int BIT_TRIGGER = 33;

	private static readonly InputFeatureUsage<bool> triggerTouch = new InputFeatureUsage<bool>("TriggerTouch");

	private static readonly List<XRDisplaySubsystem> displays = new List<XRDisplaySubsystem>();

	private static readonly List<XRInputSubsystem> inputs = new List<XRInputSubsystem>();

	public static bool IsActive { get; private set; }

	public static string HeadsetName
	{
		get
		{
			return InputDevices.GetDeviceAtXRNode(XRNode.Head).name ?? "Unknown";
		}
	}

	public static float RefreshRate
	{
		get
		{
			SubsystemManager.GetSubsystems(displays);
			float rate;
			if (displays.Count > 0 && displays[0].TryGetDisplayRefreshRate(out rate) && rate > 45f)
			{
				return rate;
			}
			return 90f;
		}
	}

	// The scene's Awake calls already ask whether VR is on, so this must run before the scene loads.
	// It must also run before the splash screen: once that is up, starting VR breaks resizing the game window.
	[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSplashScreen)]
	private static void Start()
	{
		IsActive = false;
		if (IsDisabledByCommandLine() || !HasRuntime())
		{
			return;
		}
		XRGeneralSettings settings = XRGeneralSettings.Instance;
		XRManagerSettings manager = ((settings != null) ? settings.Manager : null);
		if (manager == null)
		{
			return;
		}
		if (manager.activeLoader == null)
		{
			manager.InitializeLoaderSync();
		}
		if (manager.activeLoader == null)
		{
			Debug.Log("No VR headset available, starting in desktop mode.");
			return;
		}
		manager.StartSubsystems();
		SubsystemManager.GetSubsystems(inputs);
		foreach (XRInputSubsystem input in inputs)
		{
			input.TrySetTrackingOriginMode(TrackingOriginModeFlags.Floor);
		}
		IsActive = true;
		Application.quitting += Stop;
	}

	private static void Stop()
	{
		// IsActive stays true: the game reloads its scene while quitting and must still pick the VR rig.
		Application.quitting -= Stop;
		XRManagerSettings manager = XRGeneralSettings.Instance.Manager;
		if (manager.activeLoader != null)
		{
			manager.StopSubsystems();
			manager.DeinitializeLoader();
		}
	}

	// The "Force Desktop" launcher passes "-vrmode none".
	private static bool IsDisabledByCommandLine()
	{
		string[] args = Environment.GetCommandLineArgs();
		int index = Array.FindIndex(args, (string arg) => arg.Equals("-vrmode", StringComparison.OrdinalIgnoreCase));
		return Application.isBatchMode || (index >= 0 && index + 1 < args.Length && args[index + 1].Equals("none", StringComparison.OrdinalIgnoreCase));
	}

	// Starting OpenXR without a runtime only logs errors, so look for one first.
	private static bool HasRuntime()
	{
		if (!string.IsNullOrEmpty(Environment.GetEnvironmentVariable("XR_RUNTIME_JSON")))
		{
			return true;
		}
		using (Microsoft.Win32.RegistryKey key = Microsoft.Win32.Registry.LocalMachine.OpenSubKey("SOFTWARE\\Khronos\\OpenXR\\1"))
		{
			return key != null && !string.IsNullOrEmpty(key.GetValue("ActiveRuntime") as string);
		}
	}

	private static InputDevice GetDevice(int index)
	{
		switch (index)
		{
		case HMD_INDEX:
			return InputDevices.GetDeviceAtXRNode(XRNode.Head);
		case LEFT_INDEX:
			return InputDevices.GetDeviceAtXRNode(XRNode.LeftHand);
		case RIGHT_INDEX:
			return InputDevices.GetDeviceAtXRNode(XRNode.RightHand);
		default:
			return default(InputDevice);
		}
	}

	public static bool IsConnected(int index)
	{
		return IsActive && GetDevice(index).isValid;
	}

	// Returns the controller type names that SteamVR uses; HandGrabber picks the hand offsets from them.
	public static string GetControllerType(int index)
	{
		string name = GetDevice(index).name ?? "";
		if (name.Contains("Vive"))
		{
			return "vive_controller";
		}
		if (name.Contains("Index"))
		{
			return "knuckles";
		}
		if (name.Contains("Reverb"))
		{
			return "hpmotioncontroller";
		}
		if (name.Contains("Windows MR"))
		{
			return "holographic_controller";
		}
		return "oculus_touch";
	}

	// OpenXR reports where the hand grips the controller, OpenVR the controller's own origin.
	// These are the approximate grip position and pitch from that origin. They are untested on real controllers:
	// if the hands sit wrong in VR, adjust them here.
	private static void GetGripOffset(int index, out Vector3 position, out Quaternion rotation)
	{
		switch (GetControllerType(index))
		{
		case "vive_controller":
			position = new Vector3(0f, 0f, -0.097f);
			rotation = Quaternion.Euler(-5.037f, 0f, 0f);
			break;
		case "knuckles":
			position = new Vector3(0f, -0.015f, -0.13f);
			rotation = Quaternion.Euler(-15.392f, 0f, 0f);
			break;
		default:
			position = new Vector3((index == LEFT_INDEX) ? -0.007f : 0.007f, -0.0018f, -0.102f);
			rotation = Quaternion.Euler(-20.6f, 0f, 0f);
			break;
		}
	}

	public static TrackedDevicePose_t GetPose(int index)
	{
		TrackedDevicePose_t pose = default(TrackedDevicePose_t);
		InputDevice device = GetDevice(index);
		if (!IsActive || !device.isValid)
		{
			return pose;
		}
		pose.bDeviceIsConnected = true;
		Vector3 position;
		Quaternion rotation;
		if (!device.TryGetFeatureValue(CommonUsages.devicePosition, out position) || !device.TryGetFeatureValue(CommonUsages.deviceRotation, out rotation))
		{
			return pose;
		}
		InputTrackingState tracking;
		if (device.TryGetFeatureValue(CommonUsages.trackingState, out tracking) && (tracking & InputTrackingState.Rotation) == 0)
		{
			return pose;
		}
		Vector3 velocity;
		Vector3 angularVelocity;
		device.TryGetFeatureValue(CommonUsages.deviceVelocity, out velocity);
		device.TryGetFeatureValue(CommonUsages.deviceAngularVelocity, out angularVelocity);
		if (index != HMD_INDEX)
		{
			Vector3 gripPosition;
			Quaternion gripRotation;
			GetGripOffset(index, out gripPosition, out gripRotation);
			rotation *= Quaternion.Inverse(gripRotation);
			Vector3 toOrigin = rotation * -gripPosition;
			position += toOrigin;
			velocity += Vector3.Cross(angularVelocity, toOrigin);
		}
		pose.mDeviceToAbsoluteTracking = new SteamVR_Utils.RigidTransform(position, rotation).ToHmdMatrix34();
		pose.vVelocity.v0 = velocity.x;
		pose.vVelocity.v1 = velocity.y;
		pose.vVelocity.v2 = 0f - velocity.z;
		pose.vAngularVelocity.v0 = 0f - angularVelocity.x;
		pose.vAngularVelocity.v1 = 0f - angularVelocity.y;
		pose.vAngularVelocity.v2 = angularVelocity.z;
		pose.eTrackingResult = ETrackingResult.Running_OK;
		pose.bPoseIsValid = true;
		return pose;
	}

	public static VRControllerState_t GetState(int index)
	{
		VRControllerState_t state = default(VRControllerState_t);
		if (!IsActive || index == HMD_INDEX)
		{
			return state;
		}
		InputDevice device = GetDevice(index);
		if (!device.isValid)
		{
			return state;
		}
		string type = GetControllerType(index);
		// Windows MR controllers have no A/B buttons: the menu button and touchpad click stand in for them.
		bool isWindowsMR = type == "holographic_controller";
		bool isVive = type == "vive_controller";
		SetBit(ref state.ulButtonPressed, BIT_MENU, Get(device, (isVive || isWindowsMR) ? CommonUsages.menuButton : CommonUsages.secondaryButton));
		SetBit(ref state.ulButtonPressed, BIT_A, Get(device, isWindowsMR ? CommonUsages.secondary2DAxisClick : CommonUsages.primaryButton));
		SetBit(ref state.ulButtonPressed, BIT_START, !isVive && !isWindowsMR && Get(device, CommonUsages.menuButton));
		SetBit(ref state.ulButtonPressed, BIT_GRIP, Get(device, CommonUsages.gripButton));
		SetBit(ref state.ulButtonPressed, BIT_AXIS0, Get(device, CommonUsages.primary2DAxisClick));
		Vector2 stick;
		device.TryGetFeatureValue(CommonUsages.primary2DAxis, out stick);
		state.rAxis0.x = stick.x;
		state.rAxis0.y = stick.y;
		device.TryGetFeatureValue(CommonUsages.trigger, out state.rAxis1.x);
		device.TryGetFeatureValue(CommonUsages.grip, out state.rAxis2.x);
		// Index controllers only report the trigger button at the very end of the pull.
		SetBit(ref state.ulButtonPressed, BIT_TRIGGER, Get(device, CommonUsages.triggerButton) || state.rAxis1.x > 0.75f);
		// Not every controller has touch sensors, so anything in use also counts as touched.
		state.ulButtonTouched = state.ulButtonPressed;
		SetBit(ref state.ulButtonTouched, BIT_MENU, Get(device, CommonUsages.secondaryTouch));
		SetBit(ref state.ulButtonTouched, BIT_A, Get(device, CommonUsages.primaryTouch));
		SetBit(ref state.ulButtonTouched, BIT_AXIS0, Get(device, CommonUsages.primary2DAxisTouch) || stick != Vector2.zero);
		SetBit(ref state.ulButtonTouched, BIT_TRIGGER, Get(device, triggerTouch) || state.rAxis1.x > 0.05f);
		SetBit(ref state.ulButtonTouched, BIT_GRIP, state.rAxis2.x > 0.05f);
		return state;
	}

	private static bool Get(InputDevice device, InputFeatureUsage<bool> usage)
	{
		bool value;
		return device.TryGetFeatureValue(usage, out value) && value;
	}

	private static void SetBit(ref ulong mask, int bit, bool value)
	{
		if (value)
		{
			mask |= 1uL << bit;
		}
	}

	public static void Vibrate(int index, float amplitude, float seconds)
	{
		if (IsActive && index != HMD_INDEX)
		{
			GetDevice(index).SendHapticImpulse(0u, Mathf.Clamp01(amplitude), seconds);
		}
	}
}
