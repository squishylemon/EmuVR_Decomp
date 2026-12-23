using System;
using UnityEngine;
using Valve.VR;

public class ActiveInputManager : MonoBehaviour
{
	public enum HandTypeQuery
	{
		Any = -1,
		Left = 0,
		Right = 1
	}

	public const float SHOW_HAND_COOLDOWN = 2f;

	public static bool IsHandActive = false;

	private static float HandActiveLastTime = -1f;

	private static KeyCode[] keyCodes;

	public static bool ShouldHideHand
	{
		get
		{
			if (!IsHandActive && HandActiveLastTime >= 0f)
			{
				return Time.realtimeSinceStartup > HandActiveLastTime + 2f;
			}
			return false;
		}
	}

	private void Start()
	{
		keyCodes = (KeyCode[])Enum.GetValues(typeof(KeyCode));
	}

	private void Update()
	{
		if (PlayerVRSetup.VREnabled)
		{
			if (XInput.AnyInput() || GetKeyboardOrMouseAnyInput())
			{
				ActivateHand(false);
			}
			else if ((PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus && GetOculusAnyInput()) || (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR && GetOpenVRAnyInput()))
			{
				ActivateHand(true);
			}
		}
	}

	public static void ActivateHand(bool active)
	{
		IsHandActive = active;
		if (active)
		{
			HandActiveLastTime = Time.realtimeSinceStartup;
		}
		else if (HandActiveLastTime < 0f)
		{
			HandActiveLastTime = 0f;
		}
	}

	public static bool GetOculusAnyInput(HandTypeQuery query = HandTypeQuery.Any)
	{
		switch (query)
		{
		case HandTypeQuery.Left:
			if (!OVRInput.Get(OVRInput.RawTouch.A) && !OVRInput.Get(OVRInput.RawTouch.B) && !OVRInput.Get(OVRInput.RawTouch.LIndexTrigger) && !OVRInput.Get(OVRInput.RawTouch.LThumbstick) && !OVRInput.Get(OVRInput.RawTouch.LThumbRest) && !OVRInput.Get(OVRInput.RawTouch.LTouchpad))
			{
				return OVRInput.Get(OVRInput.RawButton.Start);
			}
			return true;
		case HandTypeQuery.Right:
			if (!OVRInput.Get(OVRInput.RawTouch.X) && !OVRInput.Get(OVRInput.RawTouch.Y) && !OVRInput.Get(OVRInput.RawTouch.RIndexTrigger) && !OVRInput.Get(OVRInput.RawTouch.RThumbstick) && !OVRInput.Get(OVRInput.RawTouch.RThumbRest))
			{
				return OVRInput.Get(OVRInput.RawTouch.RTouchpad);
			}
			return true;
		default:
			return OVRInput.Get(OVRInput.RawTouch.Any);
		}
	}

	public static bool GetOpenVRAnyInput(HandTypeQuery query = HandTypeQuery.Any)
	{
		bool flag;
		bool flag2;
		if (SteamVRInput.TouchMode)
		{
			flag = SteamVRInput.GetTouch(SteamVRInput.TouchButton.Y) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.X) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.LThumbstick) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.LTrigger) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.LGrip) || SteamVRInput.Get(SteamVRInput.TouchButton.Y) || SteamVRInput.Get(SteamVRInput.TouchButton.X) || SteamVRInput.Get(SteamVRInput.TouchButton.LThumbstick) || SteamVRInput.Get(SteamVRInput.TouchButton.LTrigger) || SteamVRInput.Get(SteamVRInput.TouchButton.LGrip) || SteamVRInput.Get(SteamVRInput.TouchButton.LDpadUp) || SteamVRInput.Get(SteamVRInput.TouchButton.LDpadDown) || SteamVRInput.Get(SteamVRInput.TouchButton.LDpadLeft) || SteamVRInput.Get(SteamVRInput.TouchButton.LDpadRight);
			flag2 = SteamVRInput.GetTouch(SteamVRInput.TouchButton.B) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.A) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.RThumbstick) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.RTrigger) || SteamVRInput.GetTouch(SteamVRInput.TouchButton.RGrip) || SteamVRInput.Get(SteamVRInput.TouchButton.B) || SteamVRInput.Get(SteamVRInput.TouchButton.A) || SteamVRInput.Get(SteamVRInput.TouchButton.RThumbstick) || SteamVRInput.Get(SteamVRInput.TouchButton.RTrigger) || SteamVRInput.Get(SteamVRInput.TouchButton.RGrip) || SteamVRInput.Get(SteamVRInput.TouchButton.RDpadUp) || SteamVRInput.Get(SteamVRInput.TouchButton.RDpadDown) || SteamVRInput.Get(SteamVRInput.TouchButton.RDpadLeft) || SteamVRInput.Get(SteamVRInput.TouchButton.RDpadRight);
		}
		else
		{
			flag = SteamVRInput.GetController(HandType.Left).GetTouch(EVRButtonId.k_EButton_Axis0) || SteamVRInput.GetTriggerValue(HandType.Left) > 1E-05f || SteamVRInput.Get(SteamVRInput.Button.LGrip) || SteamVRInput.Get(SteamVRInput.Button.LMenu);
			flag2 = SteamVRInput.GetController(HandType.Right).GetTouch(EVRButtonId.k_EButton_Axis0) || SteamVRInput.GetTriggerValue(HandType.Right) > 1E-05f || SteamVRInput.Get(SteamVRInput.Button.RGrip) || SteamVRInput.Get(SteamVRInput.Button.RMenu);
		}
		switch (query)
		{
		case HandTypeQuery.Left:
			return flag;
		case HandTypeQuery.Right:
			return flag2;
		default:
			return flag | flag2;
		}
	}

	public static bool GetHandAnyInput(HandTypeQuery query = HandTypeQuery.Any)
	{
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			return GetOculusAnyInput(query);
		}
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			return GetOpenVRAnyInput(query);
		}
		return false;
	}

	public static bool GetKeyboardOrMouseAnyInput()
	{
		KeyCode[] array = keyCodes;
		foreach (KeyCode keyCode in array)
		{
			if (Input.GetKey(keyCode) && keyCode < KeyCode.JoystickButton0)
			{
				return true;
			}
		}
		return false;
	}
}
