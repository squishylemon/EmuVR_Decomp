using System;
using UnityEngine;
using XInputDotNetPure;

public class XInput : MonoBehaviour
{
	private struct ButtonStatus
	{
		public bool pressed;

		public bool down;

		public bool up;
	}

	public enum Button
	{
		A = 0,
		B = 1,
		X = 2,
		Y = 3,
		Start = 4,
		Back = 5,
		Guide = 6,
		LShoulder = 7,
		LThumbstick = 8,
		RShoulder = 9,
		RThumbstick = 10,
		DpadUp = 11,
		DpadDown = 12,
		DpadLeft = 13,
		DpadRight = 14,
		LIndexTrigger = 15,
		RIndexTrigger = 16,
		LThumbstickUp = 17,
		LThumbstickDown = 18,
		LThumbstickLeft = 19,
		LThumbstickRight = 20,
		RThumbstickUp = 21,
		RThumbstickDown = 22,
		RThumbstickLeft = 23,
		RThumbstickRight = 24
	}

	public enum Trigger
	{
		LIndexTrigger = 0,
		RIndexTrigger = 1
	}

	public enum Axis
	{
		LThumbstick = 0,
		RThumbstick = 1
	}

	private const float AXIS_AS_BUTTON_THRESHOLD = 0.5f;

	private static PlayerIndex index;

	private static GamePadState state;

	private static GamePadState prevState;

	private static ButtonStatus[] buttonStatus;

	private static bool anyButtonPressed;

	public static bool IsConnected
	{
		get
		{
			return state.IsConnected;
		}
	}

	private void Awake()
	{
		ResetStatus();
	}

	private void Update()
	{
		if (GameManager.isHeadless)
		{
			return;
		}
		anyButtonPressed = false;
		if (!state.IsConnected && (Time.realtimeSinceStartup < 15f || Time.frameCount % 60 == 0))
		{
			for (int i = 0; i < 4; i++)
			{
				PlayerIndex playerIndex = (PlayerIndex)i;
				GamePadState gamePadState = GamePad.GetState(playerIndex);
				if (gamePadState.IsConnected)
				{
					index = playerIndex;
					state = gamePadState;
					Analytics.xinput = true;
					break;
				}
			}
		}
		if (!state.IsConnected)
		{
			return;
		}
		prevState = state;
		state = GamePad.GetState(index);
		if (!state.IsConnected)
		{
			ResetStatus();
			return;
		}
		for (int j = 0; j < buttonStatus.Length; j++)
		{
			Button button = (Button)j;
			bool buttonPressed = GetButtonPressed(state, button);
			bool buttonPressed2 = GetButtonPressed(prevState, button);
			buttonStatus[j].pressed = buttonPressed;
			buttonStatus[j].down = buttonPressed && !buttonPressed2;
			buttonStatus[j].up = !buttonPressed & buttonPressed2;
			if (buttonPressed)
			{
				anyButtonPressed = true;
			}
		}
	}

	public static bool AnyInput()
	{
		if (state.IsConnected)
		{
			if (!anyButtonPressed && !(Get(Axis.LThumbstick).sqrMagnitude > 0f) && !(Get(Axis.RThumbstick).sqrMagnitude > 0f) && !(Get(Trigger.LIndexTrigger) > 0f))
			{
				return Get(Trigger.RIndexTrigger) > 0f;
			}
			return true;
		}
		return false;
	}

	public static bool Get(Button button)
	{
		return buttonStatus[(int)button].pressed;
	}

	public static bool GetDown(Button button)
	{
		return buttonStatus[(int)button].down;
	}

	public static bool GetUp(Button button)
	{
		return buttonStatus[(int)button].up;
	}

	public static float Get(Trigger trigger)
	{
		switch (trigger)
		{
		case Trigger.LIndexTrigger:
			return state.Triggers.Left;
		case Trigger.RIndexTrigger:
			return state.Triggers.Right;
		default:
			return 0f;
		}
	}

	public static Vector2 Get(Axis axis)
	{
		switch (axis)
		{
		case Axis.LThumbstick:
			return new Vector2(state.ThumbSticks.Left.X, state.ThumbSticks.Left.Y);
		case Axis.RThumbstick:
			return new Vector2(state.ThumbSticks.Right.X, state.ThumbSticks.Right.Y);
		default:
			return Vector2.zero;
		}
	}

	private void ResetStatus()
	{
		buttonStatus = new ButtonStatus[Enum.GetNames(typeof(Button)).Length];
		state = default(GamePadState);
	}

	private bool GetButtonPressed(GamePadState state, Button button)
	{
		switch (button)
		{
		case Button.A:
			return state.Buttons.A == ButtonState.Pressed;
		case Button.B:
			return state.Buttons.B == ButtonState.Pressed;
		case Button.X:
			return state.Buttons.X == ButtonState.Pressed;
		case Button.Y:
			return state.Buttons.Y == ButtonState.Pressed;
		case Button.Start:
			return state.Buttons.Start == ButtonState.Pressed;
		case Button.Back:
			return state.Buttons.Back == ButtonState.Pressed;
		case Button.Guide:
			return state.Buttons.Guide == ButtonState.Pressed;
		case Button.LShoulder:
			return state.Buttons.LeftShoulder == ButtonState.Pressed;
		case Button.LThumbstick:
			return state.Buttons.LeftStick == ButtonState.Pressed;
		case Button.RShoulder:
			return state.Buttons.RightShoulder == ButtonState.Pressed;
		case Button.RThumbstick:
			return state.Buttons.RightStick == ButtonState.Pressed;
		case Button.DpadUp:
			return state.DPad.Up == ButtonState.Pressed;
		case Button.DpadDown:
			return state.DPad.Down == ButtonState.Pressed;
		case Button.DpadLeft:
			return state.DPad.Left == ButtonState.Pressed;
		case Button.DpadRight:
			return state.DPad.Right == ButtonState.Pressed;
		case Button.LIndexTrigger:
			return state.Triggers.Left > 0.5f;
		case Button.RIndexTrigger:
			return state.Triggers.Right > 0.5f;
		case Button.LThumbstickUp:
			return state.ThumbSticks.Left.Y > 0.5f;
		case Button.LThumbstickDown:
			return state.ThumbSticks.Left.Y < -0.5f;
		case Button.LThumbstickLeft:
			return state.ThumbSticks.Left.X < -0.5f;
		case Button.LThumbstickRight:
			return state.ThumbSticks.Left.X > 0.5f;
		case Button.RThumbstickUp:
			return state.ThumbSticks.Right.Y > 0.5f;
		case Button.RThumbstickDown:
			return state.ThumbSticks.Right.Y < -0.5f;
		case Button.RThumbstickLeft:
			return state.ThumbSticks.Right.X < -0.5f;
		case Button.RThumbstickRight:
			return state.ThumbSticks.Right.X > 0.5f;
		default:
			return false;
		}
	}
}
