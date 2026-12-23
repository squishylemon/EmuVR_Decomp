using System.Collections;
using System.Collections.Generic;
using EmuVR.InputManager;
using UnityEngine;
using Valve.VR;

public class SteamVRInput : MonoBehaviour
{
	private struct ButtonStatus
	{
		public bool pressed;

		public bool down;

		public bool up;
	}

	public enum Button
	{
		LTrigger = 33,
		LGrip = 2,
		LMenu = 1,
		LTouchPad = 32,
		LPadUp = 4,
		LPadDown = 6,
		LPadLeft = 3,
		LPadRight = 5,
		RTrigger = 1033,
		RGrip = 1002,
		RMenu = 1001,
		RTouchPad = 1032,
		RPadUp = 1004,
		RPadDown = 1006,
		RPadLeft = 1003,
		RPadRight = 1005
	}

	public enum TouchButton
	{
		Y = 1,
		X = 7,
		LThumbstick = 32,
		LTrigger = 33,
		LGrip = 66,
		B = 1001,
		A = 1007,
		RThumbstick = 1032,
		RTrigger = 1033,
		RGrip = 1066,
		LDpadUp = 500,
		LDpadDown = 501,
		LDpadLeft = 502,
		LDpadRight = 503,
		RDpadUp = 504,
		RDpadDown = 505,
		RDpadLeft = 506,
		RDpadRight = 507
	}

	public enum TouchPadAxis
	{
		Left = 0,
		Right = 1
	}

	public enum TriggerValue
	{
		Left = 0,
		Right = 1
	}

	public enum TouchAxis
	{
		LTrigger = 0,
		LGrip = 1,
		RTrigger = 2,
		RGrip = 3,
		Trigger = 4,
		Grip = 5
	}

	private struct Vibration
	{
		public ushort force;

		public float endTime;
	}

	private const int BUTTON_ENUM_OFFSET = 1000;

	private const float AXIS_DEADZONE_THRESHOLD = 0.2f;

	private const float DPAD_THRESHOLD = 0.4f;

	private const float TOUCH_DPAD_THRESHOLD = 0.55f;

	public static bool TouchMode = false;

	public static bool IsViveController = false;

	public static bool TouchModeChecked = false;

	[SerializeField]
	private HandType handType;

	private int handTypeId;

	private int touchDpadOffset;

	private int deviceIndex = -99;

	private SteamVR_TrackedObject trackedObject;

	private static SteamVR_Controller.Device[] controllers = new SteamVR_Controller.Device[2];

	private static Button?[] lastDPadDown = new Button?[2];

	private static Button?[] dPadDown = new Button?[2];

	private static Button?[] dPadUp = new Button?[2];

	private static bool[] downAndTouching = new bool[2];

	private static bool[] touchDpad = new bool[8];

	private static bool[] touchDpadDown = new bool[8];

	private static bool[] touchDpadUp = new bool[8];

	private static bool[] lastTouchDpad = new bool[8];

	private static ButtonStatus[] buttonStatus;

	private static List<Vibration>[] vibrations = new List<Vibration>[2];

	private void Awake()
	{
		trackedObject = GetComponent<SteamVR_TrackedObject>();
		handTypeId = (int)handType;
		vibrations[handTypeId] = new List<Vibration>();
		TouchModeChecked = false;
	}

	private void Update()
	{
		int index = (int)trackedObject.index;
		if (deviceIndex != index)
		{
			deviceIndex = index;
			controllers[handTypeId] = SteamVR_Controller.Input(deviceIndex);
			touchDpadOffset = handTypeId * 4;
			if (!TouchModeChecked)
			{
				TouchModeChecked = true;
				uint trackedDeviceIndexForControllerRole = OpenVR.System.GetTrackedDeviceIndexForControllerRole((ETrackedControllerRole)(handTypeId + 1));
				string stringProperty = SteamVR.instance.GetStringProperty(ETrackedDeviceProperty.Prop_ControllerType_String, trackedDeviceIndexForControllerRole);
				TouchMode = !Settings.DisableSteamVRTouch && (!stringProperty.Contains("vive") || stringProperty == "vive_cosmos_controller");
				IsViveController = !TouchMode;
				HandGrabber.OffsetHands(stringProperty);
				Analytics.handControllers = stringProperty;
				Debug.Log(stringProperty);
			}
			lastDPadDown[handTypeId] = null;
			dPadDown[handTypeId] = null;
			dPadUp[handTypeId] = null;
			downAndTouching[handTypeId] = false;
		}
		if (TouchMode)
		{
			VRControllerAxis_t rAxis = GetController(handType).GetState().rAxis0;
			touchDpad[touchDpadOffset] = rAxis.y > 0.55f;
			touchDpad[1 + touchDpadOffset] = rAxis.y < -0.55f;
			touchDpad[2 + touchDpadOffset] = rAxis.x < -0.55f;
			touchDpad[3 + touchDpadOffset] = rAxis.x > 0.55f;
			for (int i = 0; i < 4; i++)
			{
				int num = i + touchDpadOffset;
				touchDpadDown[num] = false;
				touchDpadUp[num] = false;
				if (lastTouchDpad[num] != touchDpad[num])
				{
					lastTouchDpad[num] = touchDpad[num];
					if (touchDpad[num])
					{
						touchDpadDown[num] = true;
					}
					else
					{
						touchDpadUp[num] = true;
					}
				}
			}
		}
		else
		{
			dPadUp[handTypeId] = null;
			if (GetController(handType).GetPressUp(EVRButtonId.k_EButton_Axis0))
			{
				dPadUp[handTypeId] = lastDPadDown[handTypeId];
				lastDPadDown[handTypeId] = null;
			}
			dPadDown[handTypeId] = null;
			if (GetController(handType).GetPressDown(EVRButtonId.k_EButton_Axis0))
			{
				dPadDown[handTypeId] = GetTouchDPad(handType);
				lastDPadDown[handTypeId] = dPadDown[handTypeId];
				downAndTouching[handTypeId] = true;
			}
			if (GetController(handType).GetTouchUp(EVRButtonId.k_EButton_Axis0))
			{
				downAndTouching[handTypeId] = false;
			}
		}
		for (int num2 = vibrations[handTypeId].Count - 1; num2 >= 0; num2--)
		{
			Vibration item = vibrations[handTypeId][num2];
			if (item.endTime < Time.unscaledTime)
			{
				vibrations[handTypeId].Remove(item);
			}
			else
			{
				GetController(handType).TriggerHapticPulse(item.force);
			}
		}
	}

	public static SteamVR_Controller.Device GetController(HandType handType)
	{
		return controllers[(int)handType] ?? SteamVR_Controller.Input(63);
	}

	public static bool Get(Button button)
	{
		if (TouchMode)
		{
			return false;
		}
		switch (button)
		{
		case Button.LPadLeft:
		case Button.LPadUp:
		case Button.LPadRight:
		case Button.LPadDown:
			if (Get(Button.LTouchPad))
			{
				return button == lastDPadDown[0];
			}
			return false;
		case Button.RPadLeft:
		case Button.RPadUp:
		case Button.RPadRight:
		case Button.RPadDown:
			if (Get(Button.RTouchPad))
			{
				return button - 1000 == lastDPadDown[1];
			}
			return false;
		default:
			return GetController(GetHandAndButton(ref button)).GetPress((EVRButtonId)button);
		}
	}

	public static bool GetDown(Button button)
	{
		if (TouchMode)
		{
			return false;
		}
		switch (button)
		{
		case Button.LPadLeft:
		case Button.LPadUp:
		case Button.LPadRight:
		case Button.LPadDown:
			return button == dPadDown[0];
		case Button.RPadLeft:
		case Button.RPadUp:
		case Button.RPadRight:
		case Button.RPadDown:
			return button - 1000 == dPadDown[1];
		default:
			return GetController(GetHandAndButton(ref button)).GetPressDown((EVRButtonId)button);
		}
	}

	public static bool GetUp(Button button)
	{
		if (TouchMode)
		{
			return false;
		}
		switch (button)
		{
		case Button.LPadLeft:
		case Button.LPadUp:
		case Button.LPadRight:
		case Button.LPadDown:
			return button == dPadUp[0];
		case Button.RPadLeft:
		case Button.RPadUp:
		case Button.RPadRight:
		case Button.RPadDown:
			return button - 1000 == dPadUp[1];
		default:
			return GetController(GetHandAndButton(ref button)).GetPressUp((EVRButtonId)button);
		}
	}

	public static Vector2 Get(TouchPadAxis touchPadAxis)
	{
		if (TouchMode)
		{
			return Vector2.zero;
		}
		return CalculateDeadzone(GetController((HandType)touchPadAxis).GetAxis());
	}

	public static float Get(TriggerValue triggerValue)
	{
		if (TouchMode)
		{
			return 0f;
		}
		return GetController((HandType)triggerValue).GetAxis(EVRButtonId.k_EButton_Axis1).x;
	}

	public static Vector2 GetViveTouchpadAxis(HandType handType)
	{
		if (Settings.ViveTouchMode == ViveTouchMode.PressAndTouch)
		{
			return GetTouchpadAxisFromDown(handType);
		}
		if (Settings.ViveTouchMode == ViveTouchMode.Press)
		{
			return GetTouchpadAxis(handType, true);
		}
		return GetTouchpadAxis(handType);
	}

	public static Vector2 GetTouchpadAxis(HandType handType, bool pressing = false)
	{
		if (TouchMode)
		{
			return Vector2.zero;
		}
		if (pressing)
		{
			if (GetController(handType).GetPress(EVRButtonId.k_EButton_Axis0))
			{
				return CalculateDeadzone(GetController(handType).GetAxis());
			}
			return Vector2.zero;
		}
		return CalculateDeadzone(GetController(handType).GetAxis());
	}

	public static Vector2 GetTouchpadAxisFromDown(HandType handType)
	{
		if (TouchMode)
		{
			return Vector2.zero;
		}
		if (DownAndTouching(handType))
		{
			return CalculateDeadzone(GetController(handType).GetAxis());
		}
		return Vector2.zero;
	}

	public static bool DownAndTouching(HandType handType)
	{
		if (TouchMode)
		{
			return false;
		}
		return downAndTouching[(int)handType];
	}

	public static float GetTriggerValue(HandType handType)
	{
		if (TouchMode)
		{
			return 0f;
		}
		return GetController(handType).GetAxis(EVRButtonId.k_EButton_Axis1).x;
	}

	private static Button? GetTouchDPad(HandType handType)
	{
		Vector2 axis = GetController(handType).GetAxis();
		Button? result = null;
		if (axis.magnitude < 0.4f)
		{
			return result;
		}
		float num = AxisToAngle(axis);
		if (num < 45f || num >= 315f)
		{
			result = Button.LPadUp;
		}
		else if (num < 135f)
		{
			result = Button.LPadRight;
		}
		else if (num < 225f)
		{
			result = Button.LPadDown;
		}
		else if (num < 315f)
		{
			result = Button.LPadLeft;
		}
		return result;
	}

	public static bool Get(TouchButton button)
	{
		if (!TouchMode)
		{
			return false;
		}
		bool flag = false;
		int num = (int)button;
		if (num >= 500 && num < 508)
		{
			return touchDpad[num - 500];
		}
		return GetController(GetHandAndButton(ref button)).GetPress((ulong)(1L << (int)button));
	}

	public static bool GetDown(TouchButton button)
	{
		if (!TouchMode)
		{
			return false;
		}
		int num = (int)button;
		if (num >= 500 && num < 508)
		{
			return touchDpadDown[num - 500];
		}
		return GetController(GetHandAndButton(ref button)).GetPressDown((ulong)(1L << (int)button));
	}

	public static bool GetUp(TouchButton button)
	{
		if (!TouchMode)
		{
			return false;
		}
		int num = (int)button;
		if (num >= 500 && num < 508)
		{
			return touchDpadUp[num - 500];
		}
		return GetController(GetHandAndButton(ref button)).GetPressUp((ulong)(1L << (int)button));
	}

	public static bool GetTouch(TouchButton button)
	{
		if (!TouchMode)
		{
			return false;
		}
		return GetController(GetHandAndButton(ref button)).GetTouch((ulong)(1L << (int)button));
	}

	public static Vector2 GetAnalog(HandType handType)
	{
		if (!TouchMode)
		{
			return Vector2.zero;
		}
		VRControllerAxis_t rAxis = GetController(handType).GetState().rAxis0;
		return CalculateDeadzone(new Vector2(rAxis.x, rAxis.y));
	}

	public static float GetAxis(TouchAxis axis)
	{
		if (!TouchMode)
		{
			return 0f;
		}
		switch (axis)
		{
		case TouchAxis.LTrigger:
			return GetController(HandType.Left).GetState().rAxis1.x;
		case TouchAxis.LGrip:
			return GetController(HandType.Left).GetState().rAxis2.x;
		case TouchAxis.RTrigger:
			return GetController(HandType.Right).GetState().rAxis1.x;
		case TouchAxis.RGrip:
			return GetController(HandType.Right).GetState().rAxis2.x;
		default:
			return 0f;
		}
	}

	public static float GetAxis(TouchAxis axis, HandType handType)
	{
		if (handType == HandType.Left)
		{
			switch (axis)
			{
			case TouchAxis.Trigger:
				return GetAxis(TouchAxis.LTrigger);
			case TouchAxis.Grip:
				return GetAxis(TouchAxis.LGrip);
			}
		}
		else
		{
			switch (axis)
			{
			case TouchAxis.Trigger:
				return GetAxis(TouchAxis.RTrigger);
			case TouchAxis.Grip:
				return GetAxis(TouchAxis.RGrip);
			}
		}
		return 0f;
	}

	public static void Vibrate(HandType handType, float force, int time)
	{
		if (time > 20)
		{
			Vibration item = new Vibration
			{
				force = (ushort)(force * 3999f),
				endTime = Time.unscaledTime + (float)time / 1000f
			};
			vibrations[(int)handType].Add(item);
		}
		else
		{
			GetController(handType).TriggerHapticPulse((ushort)(force * 3999f));
		}
	}

	private IEnumerator VibrateRoutine(HandType handType, float force, int duration)
	{
		float startTime = Time.realtimeSinceStartup;
		while (Time.realtimeSinceStartup - startTime <= (float)duration)
		{
			int num = Mathf.RoundToInt(Mathf.Lerp(0f, 3999f, Mathf.Clamp01(force)));
			GetController(handType).TriggerHapticPulse((ushort)num);
			yield return null;
		}
	}

	private static HandType GetHandAndButton(ref Button button)
	{
		if (button >= (Button)1000)
		{
			button -= 1000;
			return HandType.Right;
		}
		return HandType.Left;
	}

	private static HandType GetHandAndButton(ref TouchButton button)
	{
		if (button >= (TouchButton)1000)
		{
			button -= 1000;
			return HandType.Right;
		}
		return HandType.Left;
	}

	private static Vector2 CalculateDeadzone(Vector2 a, float deadzone = 0.2f)
	{
		if (a.sqrMagnitude <= deadzone * deadzone)
		{
			return Vector2.zero;
		}
		a *= (a.magnitude - deadzone) / (1f - deadzone);
		if (a.sqrMagnitude > 1f)
		{
			return a.normalized;
		}
		return a;
	}

	private static float AxisToAngle(Vector2 v)
	{
		if (v.x < 0f)
		{
			return 360f - Mathf.Atan2(v.x, v.y) * 57.29578f * -1f;
		}
		return Mathf.Atan2(v.x, v.y) * 57.29578f;
	}
}
