using UnityEngine;

namespace EmuVR.InputManager
{
	public class InputManager
	{
		private delegate bool GetXInputButtonDelegate(XInput.Button button);

		private delegate bool GetKeyDelegate(KeyCode key);

		private delegate bool GetMouseButtonDelegate(int button);

		private delegate bool GetOVRButtonDelegate(OVRInput.RawButton button, OVRInput.Controller controller = OVRInput.Controller.Touch);

		private delegate bool GetSteamTouchInputButtonDelegate(SteamVRInput.TouchButton button);

		private delegate bool GetSteamVRInputButtonDelegate(SteamVRInput.Button button);

		private static GetXInputButtonDelegate getDownXInputButtonDelegate = XInput.GetDown;

		private static GetKeyDelegate getDownKeyDelegate = Input.GetKeyDown;

		private static GetMouseButtonDelegate getDownMouseButtonDelegate = Input.GetMouseButtonDown;

		private static GetOVRButtonDelegate getDownOVRButtonDelegate = OVRInput.GetDown;

		private static GetSteamTouchInputButtonDelegate getDownSteamTouchInputButtonDelegate = SteamVRInput.GetDown;

		private static GetSteamVRInputButtonDelegate getDownSteamVRInputButtonDelegate = SteamVRInput.GetDown;

		private static GetXInputButtonDelegate getXInputButtonDelegate = XInput.Get;

		private static GetKeyDelegate getKeyDelegate = Input.GetKey;

		private static GetMouseButtonDelegate getMouseButtonDelegate = Input.GetMouseButton;

		private static GetOVRButtonDelegate getOVRButtonDelegate = OVRInput.Get;

		private static GetSteamTouchInputButtonDelegate getSteamTouchInputButtonDelegate = SteamVRInput.Get;

		private static GetSteamVRInputButtonDelegate getSteamVRInputButtonDelegate = SteamVRInput.Get;

		private static GetXInputButtonDelegate getUpXInputButtonDelegate = XInput.GetUp;

		private static GetKeyDelegate getUpKeyDelegate = Input.GetKeyUp;

		private static GetMouseButtonDelegate getUpMouseButtonDelegate = Input.GetMouseButtonUp;

		private static GetOVRButtonDelegate getUpOVRButtonDelegate = OVRInput.GetUp;

		private static GetSteamTouchInputButtonDelegate getUpSteamTouchInputButtonDelegate = SteamVRInput.GetUp;

		private static GetSteamVRInputButtonDelegate getUpSteamVRInputButtonDelegate = SteamVRInput.GetUp;

		private static GetKeyDelegate getKeyDelegateDummy = (KeyCode key) => false;

		public static bool GetButtonDown(Button button)
		{
			if (PlayerVRSetup.HasInputFocus)
			{
				return GetButtonGeneric(getDownXInputButtonDelegate, getDownKeyDelegate, getDownMouseButtonDelegate, getDownOVRButtonDelegate, getDownSteamTouchInputButtonDelegate, getDownSteamVRInputButtonDelegate, button);
			}
			return false;
		}

		public static bool GetButton(Button button)
		{
			if (PlayerVRSetup.HasInputFocus)
			{
				return GetButtonGeneric(getXInputButtonDelegate, getKeyDelegate, getMouseButtonDelegate, getOVRButtonDelegate, getSteamTouchInputButtonDelegate, getSteamVRInputButtonDelegate, button);
			}
			return false;
		}

		public static bool GetButtonUp(Button button)
		{
			if (PlayerVRSetup.HasInputFocus)
			{
				return GetButtonGeneric(getUpXInputButtonDelegate, getUpKeyDelegate, getUpMouseButtonDelegate, getUpOVRButtonDelegate, getUpSteamTouchInputButtonDelegate, getUpSteamVRInputButtonDelegate, button);
			}
			return false;
		}

		public static Vector2 GetAnalog(Analog analog)
		{
			if (!PlayerVRSetup.HasInputFocus)
			{
				return Vector2.zero;
			}
			Vector2 zero = Vector2.zero;
			switch (analog)
			{
			case Analog.Walk:
				zero = XInput.Get(XInput.Axis.LThumbstick);
				if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
				{
					zero = CalculateAbsMax(zero, OVRInput.Get(OVRInput.RawAxis2D.LThumbstick, OVRInput.Controller.Touch));
				}
				else if (SteamVRInput.TouchMode)
				{
					zero = CalculateAbsMax(zero, SteamVRInput.GetAnalog(HandType.Left));
				}
				else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR && !SteamVRInput.Get(SteamVRInput.Button.RMenu))
				{
					zero = CalculateAbsMax(zero, SteamVRInput.GetViveTouchpadAxis(HandType.Left));
				}
				return zero;
			case Analog.RotateCameraMouse:
				return new Vector2(Input.GetAxis("Mouse X"), Input.GetAxis("Mouse Y"));
			case Analog.RotateCameraController:
			case Analog.RotateObjectController:
				return XInput.Get(XInput.Axis.RThumbstick);
			case Analog.RotateCameraVR:
				zero = XInput.Get(XInput.Axis.RThumbstick);
				if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
				{
					zero = CalculateAbsMax(zero, OVRInput.Get(OVRInput.RawAxis2D.RThumbstick, OVRInput.Controller.Touch));
				}
				else if (SteamVRInput.TouchMode)
				{
					zero = CalculateAbsMax(zero, SteamVRInput.GetAnalog(HandType.Right));
				}
				else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
				{
					zero = CalculateAbsMax(zero, SteamVRInput.GetViveTouchpadAxis(HandType.Right));
				}
				return zero;
			case Analog.RotateObjectMouse:
				return new Vector2(Input.GetAxis("Mouse X"), Input.GetAxis("Mouse Y"));
			case Analog.ApproximateObject:
				return new Vector2(0f, Input.GetAxis("Mouse ScrollWheel"));
			default:
				return Vector2.zero;
			}
		}

		private static bool GetButtonGeneric(GetXInputButtonDelegate getXInputButtonMethod, GetKeyDelegate getKeyMethod, GetMouseButtonDelegate getMouseButtonMethod, GetOVRButtonDelegate getOVRButtonMethod, GetSteamTouchInputButtonDelegate getSteamTouchInputButtonMethod, GetSteamVRInputButtonDelegate getSteamVRInputButtonMethod, Button button)
		{
			if (NetplayMenu.IsFocusingInputField)
			{
				getKeyMethod = getKeyDelegateDummy;
			}
			switch (button)
			{
			case Button.SnapTurnLeft:
				if (!getKeyMethod(KeyCode.Q))
				{
					return getXInputButtonMethod(XInput.Button.LShoulder);
				}
				return true;
			case Button.SnapTurnRight:
				if (!getKeyMethod(KeyCode.E))
				{
					return getXInputButtonMethod(XInput.Button.RShoulder);
				}
				return true;
			case Button.WalkForward:
				return getKeyMethod(KeyCode.W);
			case Button.WalkBackward:
				return getKeyMethod(KeyCode.S);
			case Button.WalkLeft:
				return getKeyMethod(KeyCode.A);
			case Button.WalkRight:
				return getKeyMethod(KeyCode.D);
			case Button.RunKey:
				return getKeyMethod(KeyCode.LeftShift);
			case Button.RunButton:
				if (!getXInputButtonMethod(XInput.Button.LThumbstick) && !getOVRButtonMethod(OVRInput.RawButton.LThumbstick))
				{
					return getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LThumbstick);
				}
				return true;
			case Button.DisengageSystem:
				if ((!XInput.Get(XInput.Button.LThumbstick) || !XInput.Get(XInput.Button.RThumbstick)) && (!getKeyMethod(KeyCode.Space) || (!Input.GetKey(KeyCode.LeftControl) && !Input.GetKey(KeyCode.RightControl))) && (!OVRInput.Get(OVRInput.RawButton.LThumbstick) || !OVRInput.Get(OVRInput.RawButton.RThumbstick)) && (!SteamVRInput.Get(SteamVRInput.TouchButton.LThumbstick) || !SteamVRInput.Get(SteamVRInput.TouchButton.RThumbstick)) && (GameSystem.ControlledHasLightgunInput || !SteamVRInput.Get(SteamVRInput.Button.LGrip) || !SteamVRInput.Get(SteamVRInput.Button.RGrip)))
				{
					if (GameSystem.ControlledHasLightgunInput && SteamVRInput.Get(SteamVRInput.Button.LMenu))
					{
						return SteamVRInput.Get(SteamVRInput.Button.RMenu);
					}
					return false;
				}
				return true;
			case Button.DisengageSystemAlt:
				if ((!XInput.Get(XInput.Button.LThumbstick) || !XInput.Get(XInput.Button.RThumbstick) || !XInput.Get(XInput.Button.LIndexTrigger) || !XInput.Get(XInput.Button.RIndexTrigger)) && (!getKeyMethod(KeyCode.Space) || (!Input.GetKey(KeyCode.LeftControl) && !Input.GetKey(KeyCode.RightControl))) && (!OVRInput.Get(OVRInput.RawButton.LThumbstick, OVRInput.Controller.Touch) || !OVRInput.Get(OVRInput.RawButton.RThumbstick, OVRInput.Controller.Touch)) && (!SteamVRInput.Get(SteamVRInput.TouchButton.LThumbstick) || !SteamVRInput.Get(SteamVRInput.TouchButton.RThumbstick)) && (GameSystem.ControlledHasLightgunInput || !SteamVRInput.Get(SteamVRInput.Button.LGrip) || !SteamVRInput.Get(SteamVRInput.Button.RGrip)))
				{
					if (GameSystem.ControlledHasLightgunInput && SteamVRInput.Get(SteamVRInput.Button.LMenu))
					{
						return SteamVRInput.Get(SteamVRInput.Button.RMenu);
					}
					return false;
				}
				return true;
			case Button.EngageSystem:
				if (!getXInputButtonMethod(XInput.Button.A) && (!getKeyMethod(KeyCode.Space) || Input.GetKey(KeyCode.LeftControl) || Input.GetKey(KeyCode.RightControl)) && (!GetButton(Button.HandPointerLeft) || (!getOVRButtonMethod(OVRInput.RawButton.X) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.X) && (!getSteamVRInputButtonMethod(SteamVRInput.Button.LPadDown) || SteamVRInput.Get(SteamVRInput.Button.RMenu)))))
				{
					if (GetButton(Button.HandPointerRight))
					{
						if (!getOVRButtonMethod(OVRInput.RawButton.A) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.A))
						{
							if (getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown))
							{
								return !SteamVRInput.Get(SteamVRInput.Button.LMenu);
							}
							return false;
						}
						return true;
					}
					return false;
				}
				return true;
			case Button.RotateObjectModifierA:
				if (!getKeyMethod(KeyCode.LeftControl) && !getXInputButtonMethod(XInput.Button.LShoulder))
				{
					return getXInputButtonMethod(XInput.Button.RShoulder);
				}
				return true;
			case Button.RotateObjectModifierB:
				if (!getKeyMethod(KeyCode.LeftShift))
				{
					return getXInputButtonMethod(XInput.Button.LIndexTrigger);
				}
				return true;
			case Button.HeightModifier:
				if (!getKeyMethod(KeyCode.LeftAlt) && (!Application.isEditor || (!getKeyMethod(KeyCode.LeftControl) && !getKeyMethod(KeyCode.RightControl))))
				{
					return getXInputButtonMethod(XInput.Button.LThumbstick);
				}
				return true;
			case Button.HeightReset:
				if (!getKeyMethod(KeyCode.Q) || !getKeyMethod(KeyCode.E))
				{
					if (getXInputButtonMethod(XInput.Button.LShoulder) && getXInputButtonMethod(XInput.Button.RShoulder))
					{
						return !GetButton(Button.RotateObjectModifierB);
					}
					return false;
				}
				return true;
			case Button.HeightResetVR:
				if (GetButton(Button.UberModifier))
				{
					if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstick) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RThumbstick))
					{
						return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadRight);
					}
					return true;
				}
				return false;
			case Button.GrabObject:
				if (!getXInputButtonMethod(XInput.Button.X))
				{
					return getKeyMethod(KeyCode.X);
				}
				return true;
			case Button.ThrowObject:
				if (!getXInputButtonMethod(XInput.Button.RIndexTrigger))
				{
					return getKeyMethod(KeyCode.Z);
				}
				return true;
			case Button.ToggleTV:
				if (!getXInputButtonMethod(XInput.Button.B) && !getKeyMethod(KeyCode.C))
				{
					if (GetButton(Button.HandPointerLeft))
					{
						if (!getOVRButtonMethod(OVRInput.RawButton.Y) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.Y))
						{
							return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadRight);
						}
						return true;
					}
					return false;
				}
				return true;
			case Button.ChangeCable:
				if (!getKeyMethod(KeyCode.F) && !getXInputButtonMethod(XInput.Button.Y) && !getOVRButtonMethod(OVRInput.RawButton.B) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.B))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadLeft);
				}
				return true;
			case Button.LockCursor:
				return getMouseButtonMethod(1);
			case Button.ToggleLockCursor:
				return getKeyMethod(KeyCode.BackQuote);
			case Button.TeleportKey:
				return getKeyMethod(KeyCode.T);
			case Button.TeleportForward:
				return getXInputButtonMethod(XInput.Button.LThumbstickUp);
			case Button.TeleportBack:
				return getXInputButtonMethod(XInput.Button.LThumbstickDown);
			case Button.TeleportForwardLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.LThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadUp))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadUp);
				}
				return true;
			case Button.TeleportBackLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.LThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadDown))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadDown);
				}
				return true;
			case Button.TeleportForwardRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadUp))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadUp);
				}
				return true;
			case Button.TeleportBackRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadDown))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown);
				}
				return true;
			case Button.LUp:
				if (!getKeyMethod(KeyCode.UpArrow) && !getXInputButtonMethod(XInput.Button.DpadUp) && !getOVRButtonMethod(OVRInput.RawButton.LThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadUp))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadUp);
				}
				return true;
			case Button.LDown:
				if (!getKeyMethod(KeyCode.DownArrow) && !getXInputButtonMethod(XInput.Button.DpadDown) && !getOVRButtonMethod(OVRInput.RawButton.LThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadDown))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadDown);
				}
				return true;
			case Button.LLeft:
				if (!getKeyMethod(KeyCode.LeftArrow) && !getXInputButtonMethod(XInput.Button.DpadLeft) && !getOVRButtonMethod(OVRInput.RawButton.LThumbstickLeft) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadLeft))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadLeft);
				}
				return true;
			case Button.LRight:
				if (!getKeyMethod(KeyCode.RightArrow) && !getXInputButtonMethod(XInput.Button.DpadRight) && !getOVRButtonMethod(OVRInput.RawButton.LThumbstickRight) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadRight))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadRight);
				}
				return true;
			case Button.RUp:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadUp))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadUp);
				}
				return true;
			case Button.RDown:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadDown))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown);
				}
				return true;
			case Button.RLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickLeft) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadLeft))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadLeft);
				}
				return true;
			case Button.RRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickRight) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadRight))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadRight);
				}
				return true;
			case Button.ToggleMenu:
				if (!getKeyMethod(KeyCode.Tab) && !getXInputButtonMethod(XInput.Button.Start) && !getOVRButtonMethod(OVRInput.RawButton.Start, OVRInput.Controller.LTouch) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LStart) && (!getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.Y) || GetButton(Button.HandPointerLeft)))
				{
					if ((getSteamVRInputButtonMethod(SteamVRInput.Button.LMenu) || getSteamVRInputButtonMethod(SteamVRInput.Button.RMenu)) && !GetButton(Button.HandPointerLeft))
					{
						return !GetButton(Button.HandPointerRight);
					}
					return false;
				}
				return true;
			case Button.MenuOK:
				if (!getMouseButtonMethod(0) && !getKeyMethod(KeyCode.Space))
				{
					return getXInputButtonMethod(XInput.Button.A);
				}
				return true;
			case Button.MenuOKLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.LIndexTrigger) && !getOVRButtonMethod(OVRInput.RawButton.X) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.X) && !getSteamVRInputButtonMethod(SteamVRInput.Button.LTrigger))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LGrip);
				}
				return true;
			case Button.MenuOKRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RIndexTrigger) && !getOVRButtonMethod(OVRInput.RawButton.A) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.A) && !getSteamVRInputButtonMethod(SteamVRInput.Button.RTrigger))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RGrip);
				}
				return true;
			case Button.ActionLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.X) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.X))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LPadDown);
				}
				return true;
			case Button.ActionRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.A) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.A))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown);
				}
				return true;
			case Button.GrabObjectLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.LHandTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LGrip))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LTrigger);
				}
				return true;
			case Button.GrabObjectRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RHandTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RGrip))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RTrigger);
				}
				return true;
			case Button.DistantGrabLeft:
				if (GetButton(Button.HandPointerLeft))
				{
					return GetButtonGeneric(getXInputButtonMethod, getKeyMethod, getMouseButtonMethod, getOVRButtonMethod, getSteamTouchInputButtonMethod, getSteamVRInputButtonMethod, Button.GrabObjectLeft);
				}
				return false;
			case Button.DistantGrabRight:
				if (GetButton(Button.HandPointerRight))
				{
					return GetButtonGeneric(getXInputButtonMethod, getKeyMethod, getMouseButtonMethod, getOVRButtonMethod, getSteamTouchInputButtonMethod, getSteamVRInputButtonMethod, Button.GrabObjectRight);
				}
				return false;
			case Button.HandPointerLeft:
				if (!getOVRButtonMethod(OVRInput.RawButton.LIndexTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LTrigger))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.LGrip);
				}
				return true;
			case Button.HandPointerRight:
				if (!getOVRButtonMethod(OVRInput.RawButton.RIndexTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RTrigger))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RGrip);
				}
				return true;
			case Button.VolumeUp:
				if (!getXInputButtonMethod(XInput.Button.DpadUp) && !getKeyMethod(KeyCode.UpArrow) && (!GetButton(Button.HandPointerLeft) || (!getOVRButtonMethod(OVRInput.RawButton.LThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadUp) && (!getSteamVRInputButtonMethod(SteamVRInput.Button.LPadUp) || !SteamVRInput.Get(SteamVRInput.Button.RMenu)))))
				{
					if (GetButton(Button.HandPointerRight))
					{
						if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickUp) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadUp))
						{
							if (getSteamVRInputButtonMethod(SteamVRInput.Button.RPadUp))
							{
								return SteamVRInput.Get(SteamVRInput.Button.LMenu);
							}
							return false;
						}
						return true;
					}
					return false;
				}
				return true;
			case Button.VolumeDown:
				if (!getXInputButtonMethod(XInput.Button.DpadDown) && !getKeyMethod(KeyCode.DownArrow) && (!GetButton(Button.HandPointerLeft) || (!getOVRButtonMethod(OVRInput.RawButton.LThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LDpadDown) && (!getSteamVRInputButtonMethod(SteamVRInput.Button.LPadDown) || !SteamVRInput.Get(SteamVRInput.Button.RMenu)))))
				{
					if (GetButton(Button.HandPointerRight))
					{
						if (!getOVRButtonMethod(OVRInput.RawButton.RThumbstickDown) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RDpadDown))
						{
							if (getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown))
							{
								return SteamVRInput.Get(SteamVRInput.Button.LMenu);
							}
							return false;
						}
						return true;
					}
					return false;
				}
				return true;
			case Button.Resync:
				if (!getKeyMethod(KeyCode.F9) && (!getXInputButtonMethod(XInput.Button.Back) || !getXInputButtonMethod(XInput.Button.RIndexTrigger)) && (!getOVRButtonMethod(OVRInput.RawButton.X) || !getOVRButtonMethod(OVRInput.RawButton.RThumbstick)) && (!getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.X) || !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RThumbstick)))
				{
					if (getSteamVRInputButtonMethod(SteamVRInput.Button.LTrigger))
					{
						return getSteamVRInputButtonMethod(SteamVRInput.Button.RPadDown);
					}
					return false;
				}
				return true;
			case Button.UberModifier:
				if (!Input.GetKey(KeyCode.LeftControl) && !Input.GetKey(KeyCode.RightControl) && !getXInputButtonMethod(XInput.Button.LThumbstick) && !getXInputButtonMethod(XInput.Button.RThumbstick) && (!getOVRButtonMethod(OVRInput.RawButton.LIndexTrigger) || !getOVRButtonMethod(OVRInput.RawButton.RIndexTrigger)) && (!getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LTrigger) || !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RTrigger)))
				{
					if (getSteamVRInputButtonMethod(SteamVRInput.Button.LGrip))
					{
						return getSteamVRInputButtonMethod(SteamVRInput.Button.RGrip);
					}
					return false;
				}
				return true;
			case Button.AnyModifier:
				if (!Input.GetKey(KeyCode.LeftControl) && !Input.GetKey(KeyCode.RightControl) && !getXInputButtonMethod(XInput.Button.LThumbstick) && !getXInputButtonMethod(XInput.Button.RThumbstick) && !getOVRButtonMethod(OVRInput.RawButton.LIndexTrigger) && !getOVRButtonMethod(OVRInput.RawButton.RIndexTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.LTrigger) && !getSteamTouchInputButtonMethod(SteamVRInput.TouchButton.RTrigger) && !getSteamVRInputButtonMethod(SteamVRInput.Button.LGrip))
				{
					return getSteamVRInputButtonMethod(SteamVRInput.Button.RGrip);
				}
				return true;
			default:
				return false;
			}
		}

		private static Vector2 CalculateAbsMax(Vector2 a, Vector2 b)
		{
			float sqrMagnitude = a.sqrMagnitude;
			float sqrMagnitude2 = b.sqrMagnitude;
			if (sqrMagnitude >= sqrMagnitude2)
			{
				return a;
			}
			return b;
		}
	}
}
