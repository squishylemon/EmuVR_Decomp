using System;
using System.Collections.Generic;
using UnityEngine;

public class VirtualGamepadInput : MonoBehaviour
{
	public enum Button
	{
		A = 0,
		B = 1,
		X = 2,
		Y = 3,
		LShoulder = 4,
		RShoulder = 5,
		Start = 6,
		Back = 7,
		LThumbstick = 8,
		RThumbstick = 9,
		Guide = 10,
		DpadRight = 11,
		DpadLeft = 12,
		DpadDown = 13,
		DpadUp = 14,
		DpadModifier = 15,
		LTrigger = 16,
		RTrigger = 17
	}

	public enum Axis
	{
		LThumbstickLeft = 0,
		LThumbstickRight = 1,
		LThumbstickUp = 2,
		LThumbstickDown = 3,
		RThumbstickLeft = 4,
		RThumbstickRight = 5,
		RThumbstickUp = 6,
		RThumbstickDown = 7,
		LTrigger = 8,
		RTrigger = 9
	}

	private enum VRMode
	{
		None = -1,
		Oculus = 0,
		SteamVR = 1,
		Vive = 2
	}

	private class InputMap
	{
		public int[][] values = new int[3][];

		public InputMap(int[] oculusButtons, int[] steamVRButtons, int[] viveButtons)
		{
			values[0] = oculusButtons;
			values[1] = steamVRButtons;
			values[2] = viveButtons;
		}
	}

	private const int BUTTON_COUNT = 18;

	private const int AXIS_COUNT = 10;

	private const int AXIS_MAX_VALUE = 32767;

	private const int DPAD_BEGIN = 11;

	private const int DPAD_END = 15;

	private static int L_TRIGGER_INDEX = 16;

	private static int R_TRIGGER_INDEX = 17;

	private static int L_ANALOG_INDEX = 18;

	private static int R_ANALOG_INDEX = 19;

	private static Axis[] negativeAxis = new Axis[4]
	{
		Axis.LThumbstickLeft,
		Axis.LThumbstickDown,
		Axis.RThumbstickLeft,
		Axis.RThumbstickDown
	};

	public static float[] axes = new float[10];

	public static float[] prevAxes = new float[10];

	public static bool[] isPressed = new bool[18];

	public static bool[] wasPressed = new bool[18];

	public static bool[] isDown = new bool[18];

	public static bool[] isUp = new bool[18];

	private static Vector2 leftAnalog = Vector2.zero;

	private static Vector2 rightAnalog = Vector2.zero;

	private static bool inited = false;

	private Retroarch retroarch;

	private static VRMode vrMode = VRMode.None;

	private static KeyCode[] keyCodes;

	private static InputMap map;

	private static Dictionary<string, InputMap> maps = new Dictionary<string, InputMap>();

	private static void InitMaps()
	{
		maps["default"] = new InputMap(new int[20]
		{
			1, 2, 67108864, 134217728, 1024, 268435456, 512, 256, -1, -1,
			-1, 128, 64, 32, 16, 4, 536870912, 4, 1, 2
		}, new int[20]
		{
			1007, 1001, 1033, 1066, 32, 33, 1, 7, -1, -1,
			-1, 503, 502, 501, 500, 1032, 66, 1032, 0, 1
		}, new int[20]
		{
			1004, 1033, 1001, 1002, 1003, 1005, 1, 1006, -1, -1,
			-1, 5, 3, 6, 4, 2, 33, 2, 0, 1
		});
		map = maps["default"];
	}

	private void Awake()
	{
		if (!inited)
		{
			inited = true;
			keyCodes = (KeyCode[])Enum.GetValues(typeof(KeyCode));
			InitMaps();
		}
	}

	public static void LoadMap(string key)
	{
		if (string.IsNullOrEmpty(key) || !maps.ContainsKey(key))
		{
			key = "default";
		}
		map = maps[key];
	}

	private void Update()
	{
		if (GameManager.isHeadless && !Application.isEditor)
		{
			return;
		}
		if (PlayerVRSetup.VREnabled && vrMode == VRMode.None)
		{
			if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
			{
				vrMode = VRMode.Oculus;
			}
			else if (SteamVRInput.TouchModeChecked)
			{
				if (SteamVRInput.IsViveController)
				{
					vrMode = VRMode.Vive;
				}
				else
				{
					vrMode = VRMode.SteamVR;
				}
			}
		}
		Retroarch retroarch = null;
		GameSystem controlledSystem = GameSystem.ControlledSystem;
		if ((object)controlledSystem != null)
		{
			Retroarch obj = controlledSystem.Retroarch;
			if ((((object)obj != null) ? new bool?(obj.isRunning) : ((bool?)null)) == true && GameSystem.ControlledSystem.Retroarch.InputEnabled && PlayerVRSetup.HasInputFocus && GameSystem.ControlledCanReceiveCommand)
			{
				retroarch = GameSystem.ControlledSystem.Retroarch;
			}
		}
		bool flag = false;
		if (this.retroarch != retroarch)
		{
			this.retroarch = retroarch;
			flag = true;
			for (int i = 0; i < 18; i++)
			{
				isPressed[i] = false;
				wasPressed[i] = false;
				isDown[i] = false;
				isUp[i] = false;
			}
			for (int j = 0; j < 10; j++)
			{
				axes[j] = 0f;
				prevAxes[j] = 0f;
			}
		}
		if (!this.retroarch)
		{
			return;
		}
		KeyCode[] array = keyCodes;
		foreach (KeyCode keyCode in array)
		{
			int num = (int)keyCode;
			if (num < 323)
			{
				if (Input.GetKeyDown(keyCode))
				{
					this.retroarch.SendCommand("KEYINPUT DOWN " + num);
				}
				if (Input.GetKeyUp(keyCode))
				{
					this.retroarch.SendCommand("KEYINPUT UP " + num);
				}
			}
		}
		if (!PlayerVRSetup.VREnabled || this.retroarch.game.lightgun > 0)
		{
			return;
		}
		int num2 = (int)vrMode;
		bool flag2 = map.values[num2][15] < 0 || isPressed[15];
		for (int l = 0; l < 18; l++)
		{
			int num3 = map.values[num2][l];
			if (num3 < 0)
			{
				continue;
			}
			if (vrMode == VRMode.Oculus)
			{
				isPressed[l] = OVRInput.Get((OVRInput.RawButton)num3, OVRInput.Controller.Touch);
			}
			else if (vrMode == VRMode.SteamVR)
			{
				isPressed[l] = SteamVRInput.Get((SteamVRInput.TouchButton)num3);
			}
			else if (vrMode == VRMode.Vive)
			{
				isPressed[l] = SteamVRInput.Get((SteamVRInput.Button)num3);
			}
			if (!flag2 && l >= 11 && l < 15)
			{
				isPressed[l] = false;
			}
			isDown[l] = false;
			isUp[l] = false;
			if (flag)
			{
				wasPressed[l] = isPressed[l];
			}
			if (wasPressed[l] != isPressed[l])
			{
				if (isPressed[l])
				{
					isDown[l] = true;
				}
				else
				{
					isUp[l] = true;
				}
				wasPressed[l] = isPressed[l];
			}
			if (l < 15)
			{
				if (isDown[l])
				{
					this.retroarch.SendCommand("BINPUT DOWN " + l);
				}
				if (isUp[l])
				{
					this.retroarch.SendCommand("BINPUT UP " + l);
				}
			}
		}
		leftAnalog = Vector2.zero;
		rightAnalog = Vector2.zero;
		int num4 = map.values[num2][L_ANALOG_INDEX];
		int num5 = map.values[num2][R_ANALOG_INDEX];
		if (num4 >= 0 && !flag2)
		{
			if (vrMode == VRMode.Oculus)
			{
				leftAnalog = OVRInput.Get((OVRInput.RawAxis2D)num4, OVRInput.Controller.Touch, true);
			}
			else if (vrMode == VRMode.SteamVR)
			{
				leftAnalog = SteamVRInput.GetAnalog((HandType)num4);
			}
			else if (vrMode == VRMode.Vive)
			{
				leftAnalog = SteamVRInput.GetViveTouchpadAxis((HandType)num4);
			}
		}
		if (num5 >= 0)
		{
			if (vrMode == VRMode.Oculus)
			{
				rightAnalog = OVRInput.Get((OVRInput.RawAxis2D)num5, OVRInput.Controller.Touch, true);
			}
			else if (vrMode == VRMode.SteamVR)
			{
				rightAnalog = SteamVRInput.GetAnalog((HandType)num5);
			}
			else if ((vrMode == VRMode.Vive) & flag2)
			{
				rightAnalog = SteamVRInput.GetTouchpadAxis((HandType)num5);
			}
		}
		leftAnalog = CircleToSquare(leftAnalog);
		rightAnalog = CircleToSquare(rightAnalog);
		for (int m = 0; m < 10; m++)
		{
			Axis axis = (Axis)m;
			axes[m] = 0f;
			switch (axis)
			{
			case Axis.LThumbstickLeft:
			case Axis.LThumbstickRight:
				axes[m] = leftAnalog.x;
				break;
			case Axis.LThumbstickUp:
			case Axis.LThumbstickDown:
				axes[m] = leftAnalog.y;
				break;
			case Axis.RThumbstickLeft:
			case Axis.RThumbstickRight:
				axes[m] = rightAnalog.x;
				break;
			case Axis.RThumbstickUp:
			case Axis.RThumbstickDown:
				axes[m] = rightAnalog.y;
				break;
			case Axis.LTrigger:
				axes[m] = (isPressed[L_TRIGGER_INDEX] ? 1 : 0);
				break;
			case Axis.RTrigger:
				axes[m] = (isPressed[R_TRIGGER_INDEX] ? 1 : 0);
				break;
			}
			if (negativeAxis.IndexOf(axis) > -1)
			{
				axes[m] = Mathf.Min(0f, axes[m]);
			}
			else
			{
				axes[m] = Mathf.Max(0f, axes[m]);
			}
			axes[m] = (float)Mathf.RoundToInt(Mathf.Clamp(axes[m], -1f, 1f) * 7f) / 7f;
			if (prevAxes[m] != axes[m])
			{
				prevAxes[m] = axes[m];
				this.retroarch.SendCommand("AINPUT " + m + " " + (int)(axes[m] * 32767f));
			}
		}
	}

	private static Vector2 CircleToSquare(Vector2 point, float innerRoundness = 5f)
	{
		float num = Mathf.Atan2(point.y, point.x) + (float)Math.PI;
		Vector2 vector = Vector2.zero;
		if (num <= (float)Math.PI / 4f || num > 5.4977875f)
		{
			vector = point * (1f / Mathf.Cos(num));
		}
		else if (num > (float)Math.PI / 4f && num <= (float)Math.PI * 3f / 4f)
		{
			vector = point * (1f / Mathf.Sin(num));
		}
		else if (num > (float)Math.PI * 3f / 4f && num <= 3.926991f)
		{
			vector = point * (-1f / Mathf.Cos(num));
		}
		else if (num > 3.926991f && num <= 5.4977875f)
		{
			vector = point * (-1f / Mathf.Sin(num));
		}
		if (innerRoundness == 0f)
		{
			return vector;
		}
		float t = Mathf.Pow(point.magnitude, innerRoundness);
		return Vector2.Lerp(point, vector, t);
	}
}
