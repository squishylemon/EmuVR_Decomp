using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class LightgunController : MonoBehaviour
{
	private enum ActionTrigger
	{
		Grip = 0,
		PointUp = 1,
		PointDown = 2
	}

	private enum Button
	{
		Null = -1,
		AuxA = 2,
		AuxB = 1,
		AuxC = 3,
		Select = 7,
		Start = 6,
		DpadUp = 14,
		DpadDown = 13,
		DpadLeft = 12,
		DpadRight = 11,
		Spin = 91,
		Reload = 92
	}

	private class VirtualButton
	{
		public ActionTrigger trigger;

		public Button button;

		public bool invert;

		public bool isDown;

		public bool isUp;

		public bool isPressed;
	}

	private static Vector2 RELOAD_UV = new Vector2(-2f, -2f);

	private static Vector2 SCALE_CENTER = new Vector2(0.5f, 0.5f);

	private static List<Button> gripModifierButtons = new List<Button>
	{
		Button.Select,
		Button.Start,
		Button.DpadLeft,
		Button.DpadRight,
		Button.DpadUp,
		Button.DpadDown
	};

	public static float ForceShowHandsTime = -1f;

	public static HandType LastActiveGun = (HandType)(-1);

	[SerializeField]
	private HandController handController;

	[SerializeField]
	private Transform[] handMeshes;

	[SerializeField]
	private Transform crosshair;

	[SerializeField]
	private Transform sightGrip;

	[SerializeField]
	private Transform grip;

	[SerializeField]
	private Transform spinPivot;

	[SerializeField]
	private HingeJoint spinHinge;

	[SerializeField]
	private Rigidbody spinFixedJoint;

	private Lightgun lightgun;

	private Transform aim;

	private int lightgunId;

	private int lastLightgunId;

	private HandType handType;

	private LightgunTarget attachedTarget;

	private bool lastTriggerPressed;

	private bool isReloading;

	private float lastAimTime;

	private GameSystem lastControlledSystem;

	private LightgunTarget lastShotTarget;

	private Transform lastShotTransform;

	private Rigidbody spinHingeRigidbody;

	private Rigidbody spinConnectedBody;

	private float lastSpinTime;

	private float spinDirection;

	private Transform recoilPivot;

	private float recoilRotation = -1f;

	private VirtualButton[] virtualButtons = new VirtualButton[3];

	private bool shouldReleaseGripModifiers;

	private static int cheatTrigger = 0;

	private static bool rapidFireMode = false;

	private static bool rapidFireTriggerWasDown = false;

	private static float lastRapidFireTriggerTime = -1f;

	private static float rapidFireTogglePressedTime = -1f;

	private static int lastUpdateRapidFireToggleFrame = -1;

	private bool IsLeftHand
	{
		get
		{
			return handType == HandType.Left;
		}
	}

	private bool IsHandActive
	{
		get
		{
			if (ActiveInputManager.IsHandActive)
			{
				if (Settings.GunOneHanded)
				{
					return LastActiveGun == handType;
				}
				return true;
			}
			return false;
		}
	}

	public Transform LightgunGrip
	{
		get
		{
			Lightgun obj = lightgun;
			if ((object)obj == null)
			{
				return null;
			}
			return obj.grip;
		}
	}

	public int LightgunMode
	{
		get
		{
			Lightgun obj = lightgun;
			if ((object)obj == null || !obj.gameObject.activeSelf)
			{
				return 0;
			}
			return lightgunId;
		}
	}

	private void Awake()
	{
		if ((bool)handController)
		{
			handType = handController.HandType;
			spinHingeRigidbody = spinHinge.GetComponent<Rigidbody>();
			spinHingeRigidbody.maxAngularVelocity = float.PositiveInfinity;
			spinConnectedBody = spinFixedJoint.GetComponent<Rigidbody>();
			recoilPivot = base.transform.parent;
		}
		else
		{
			Object.Destroy(spinHinge.gameObject);
			Object.Destroy(spinFixedJoint.gameObject);
		}
		if ((bool)crosshair)
		{
			crosshair.SetParent(null);
		}
		aim = base.transform;
	}

	private IEnumerator Start()
	{
		if (PlayerVRSetup.VREnabled && (bool)handController)
		{
			yield return new WaitForSeconds(0.2f);
			Transform parent = handController.transform.parent;
			spinHinge.transform.SetParent(parent, true);
			spinFixedJoint.transform.SetParent(parent, true);
			spinHinge.GetComponent<Collider>().isTrigger = false;
			RefreshVirtualButtons();
		}
	}

	private void OnEnable()
	{
		if (PlayerVRSetup.VREnabled && (bool)handController)
		{
			spinHinge.gameObject.SetActive(true);
			spinFixedJoint.gameObject.SetActive(true);
		}
	}

	private void OnDisable()
	{
		if (PlayerVRSetup.VREnabled && (bool)handController)
		{
			spinHinge.gameObject.SetActive(false);
			spinFixedJoint.gameObject.SetActive(false);
			recoilPivot.localRotation = Quaternion.identity;
		}
	}

	private void Update()
	{
		if (lastControlledSystem != GameSystem.ControlledSystem)
		{
			if ((lastControlledSystem == null || Settings.GunOneHanded) && GameSystem.ControlledHasLightgunInput)
			{
				attachedTarget = GameSystem.ControlledSystem.LightgunTarget;
				lastTriggerPressed = true;
				isReloading = false;
				RefreshVirtualButtons();
			}
			if (GameSystem.ControlledSystem == null)
			{
				attachedTarget = null;
				LastActiveGun = (HandType)(-1);
				ShowGun(false);
			}
			if (lastControlledSystem == null && (bool)attachedTarget)
			{
				lightgunId = GameSystem.ControlledSystem.Game.lightgun;
			}
			lastControlledSystem = GameSystem.ControlledSystem;
		}
		if (GameSystem.ControlledHasLightgunInput)
		{
			ShowGun((handController != null) ? IsHandActive : (!ActiveInputManager.IsHandActive));
			float num = 0f;
			if (ActiveInputManager.IsHandActive)
			{
				if ((bool)handController)
				{
					bool flag = false;
					if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
					{
						num = OVRInput.Get(IsLeftHand ? OVRInput.RawAxis1D.LIndexTrigger : OVRInput.RawAxis1D.RIndexTrigger, OVRInput.Controller.Touch);
						flag = OVRInput.Get(IsLeftHand ? OVRInput.RawButton.LHandTrigger : OVRInput.RawButton.RHandTrigger, OVRInput.Controller.Touch);
					}
					else if (SteamVRInput.TouchMode)
					{
						num = SteamVRInput.GetAxis(SteamVRInput.TouchAxis.Trigger, handType);
						flag = SteamVRInput.Get(IsLeftHand ? SteamVRInput.TouchButton.LGrip : SteamVRInput.TouchButton.RGrip);
					}
					else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
					{
						num = SteamVRInput.GetTriggerValue(handType);
						flag = SteamVRInput.Get(IsLeftHand ? SteamVRInput.Button.LGrip : SteamVRInput.Button.RGrip);
					}
					float num2 = Vector3.Dot(aim.TransformDirection(Vector3.forward), Vector3.up);
					for (int i = 0; i < 3; i++)
					{
						if (virtualButtons[i].button == Button.Null)
						{
							continue;
						}
						if (!IsHandActive)
						{
							virtualButtons[i].isDown = false;
							virtualButtons[i].isUp = false;
							virtualButtons[i].isPressed = false;
							continue;
						}
						bool flag2;
						switch (i)
						{
						case 0:
							flag2 = flag;
							break;
						case 1:
							flag2 = num2 >= 0.65f;
							break;
						default:
							flag2 = num2 <= -0.4f;
							break;
						}
						flag2 ^= virtualButtons[i].invert;
						virtualButtons[i].isDown = false;
						virtualButtons[i].isUp = false;
						if (virtualButtons[i].isPressed != flag2)
						{
							virtualButtons[i].isPressed = flag2;
							if (flag2)
							{
								virtualButtons[i].isDown = true;
							}
							else
							{
								virtualButtons[i].isUp = true;
							}
						}
					}
					if (recoilRotation > 0f)
					{
						recoilRotation -= Time.deltaTime * 100f;
						if (recoilRotation <= 0f)
						{
							recoilRotation = -1f;
							recoilPivot.localRotation = Quaternion.identity;
						}
						else
						{
							recoilPivot.localRotation = Quaternion.Euler(0f, recoilRotation * (float)((handType == HandType.Left) ? 1 : (-1)), 0f);
						}
					}
					Spin(IsHandActive && GetVirtualButton(Button.Spin, 2));
				}
			}
			else if (handController == null && (XInput.Get(XInput.Button.A) || XInput.Get(XInput.Button.RIndexTrigger) || Input.GetKey(KeyCode.Space) || Input.GetMouseButton(0)))
			{
				num = 1f;
			}
			bool flag3 = num > 0.3f;
			bool flag4 = false;
			bool flag5 = false;
			if (lastTriggerPressed != flag3)
			{
				lastTriggerPressed = flag3;
				if (flag3)
				{
					flag4 = true;
				}
				else
				{
					flag5 = true;
				}
			}
			if (rapidFireMode)
			{
				if (flag4 || Time.realtimeSinceStartup - lastRapidFireTriggerTime > 0.1333f)
				{
					lastRapidFireTriggerTime = Time.realtimeSinceStartup;
				}
				if (flag4)
				{
					rapidFireTriggerWasDown = true;
				}
				if (flag3)
				{
					bool flag6 = (double)(Time.realtimeSinceStartup - lastRapidFireTriggerTime) > 0.0666;
					if (rapidFireTriggerWasDown != flag6)
					{
						rapidFireTriggerWasDown = flag6;
						if (flag6)
						{
							flag4 = true;
						}
						else
						{
							flag5 = true;
						}
					}
					if (!flag6)
					{
						num = 0f;
					}
				}
			}
			Lightgun obj = lightgun;
			if ((bool)(((object)obj != null) ? obj.trigger : null))
			{
				lightgun.trigger.localPosition = Vector3.Lerp(lightgun.triggerStart, lightgun.triggerEnd, num);
			}
			if (((LastActiveGun == (HandType)(-1)) & flag3) | flag4)
			{
				LastActiveGun = handType;
			}
			if (!isReloading && LastActiveGun == handType)
			{
				Vector2 vector = RELOAD_UV;
				if (flag4 && Settings.GunVibration && handController != null && ActiveInputManager.IsHandActive)
				{
					VibrationManager.Vibrate(handType, 0.5f, 40);
				}
				RaycastHit hitInfo;
				if (Physics.Raycast(aim.position, aim.TransformDirection(Vector3.forward), out hitInfo, 30f, LayerDatabase.Instance.LightGunTarget, QueryTriggerInteraction.Collide))
				{
					if (flag4)
					{
						LightgunTarget lightgunTarget = attachedTarget;
						object obj2;
						if ((object)lightgunTarget == null)
						{
							obj2 = null;
						}
						else
						{
							Game game = lightgunTarget.retroarch.game;
							obj2 = ((game != null) ? game.core : null);
						}
						FanController component;
						if ((string)obj2 == "fceumm_libretro" && hitInfo.transform.parent != null && hitInfo.transform.parent.GetComponent<FanController>(out component) && component.LightEnabled)
						{
							cheatTrigger = 1;
						}
					}
					if (flag4)
					{
						lastShotTransform = hitInfo.transform.parent;
						Transform parent = hitInfo.transform.parent;
						lastShotTarget = (((object)parent != null) ? parent.GetComponent<LightgunTarget>() : null);
					}
					if (lastShotTransform == hitInfo.transform.parent)
					{
						LightgunTarget lightgunTarget2 = lastShotTarget;
						if ((object)lightgunTarget2 != null)
						{
							Retroarch retroarch = lightgunTarget2.retroarch;
							if ((((object)retroarch != null) ? new bool?(retroarch.isRunning) : ((bool?)null)) == true && lastShotTarget.retroarch.HasLightgunGame)
							{
								if (attachedTarget != lastShotTarget)
								{
									attachedTarget = lastShotTarget;
									GameSystem.ControlledSystem = attachedTarget.screenController.connectedGameSystem;
								}
								vector = new Vector2(hitInfo.textureCoord.x, 1f - hitInfo.textureCoord.y);
								vector -= SCALE_CENTER;
								vector *= attachedTarget.screenController.screenStretch;
								vector += SCALE_CENTER;
								bool flag7 = attachedTarget.retroarch.game.core == "mednafen_psx_libretro" || attachedTarget.retroarch.game.core == "mednafen_psx_hw_libretro";
								bool flag8 = attachedTarget.retroarch.game.core == "duckstation_libretro" || attachedTarget.retroarch.game.core == "swanstation_libretro";
								if (flag7 | flag8)
								{
									Vector2 vector2 = new Vector2(0.36f, 0.5f);
									vector -= vector2;
									vector *= new Vector2(0.95f, flag7 ? 1f : 0.88f);
									vector += vector2;
								}
								if (flag4)
								{
									recoilRotation = Settings.GunRecoil;
								}
							}
						}
					}
				}
				LightgunTarget lightgunTarget3 = attachedTarget;
				if ((object)lightgunTarget3 != null)
				{
					Retroarch retroarch2 = lightgunTarget3.retroarch;
					if ((((object)retroarch2 != null) ? new bool?(retroarch2.isRunning) : ((bool?)null)) == true)
					{
						if (flag4)
						{
							attachedTarget.retroarch.SendCommand(string.Format("VRCMD GUN {0} {1}", vector.x, vector.y), false);
						}
						else if (vector != RELOAD_UV && Time.realtimeSinceStartup - lastAimTime > ((NetworkManager.Listening || NetworkManager.IsClientOnly) ? 0.03f : 0.015f))
						{
							Vector2Int vector2Int = Vector2Int.RoundToInt(vector * 10000f);
							if (attachedTarget.lastAim != vector2Int)
							{
								attachedTarget.lastAim = vector2Int;
								lastAimTime = Time.realtimeSinceStartup;
								vector.x = Mathf.Clamp(vector.x, 0.01f, 0.99f);
								vector.y = Mathf.Clamp(vector.y, 0.01f, 0.99f);
								attachedTarget.retroarch.SendCommand("VRCMD GUN AIM " + vector.x.ToString("f4") + " " + vector.y.ToString("f4"), false);
							}
						}
					}
				}
			}
			LightgunTarget lightgunTarget4 = attachedTarget;
			if ((object)lightgunTarget4 != null)
			{
				Retroarch retroarch3 = lightgunTarget4.retroarch;
				if ((((object)retroarch3 != null) ? new bool?(retroarch3.isRunning) : ((bool?)null)) == true)
				{
					if (flag5)
					{
						attachedTarget.retroarch.SendCommand("GUN UP");
					}
					if (handController == null)
					{
						if (XInput.GetDown(XInput.Button.LIndexTrigger) || Input.GetKeyDown(KeyCode.LeftShift) || Input.GetMouseButtonDown(1))
						{
							isReloading = true;
							attachedTarget.retroarch.SendCommand(string.Format("GUN {0} {1}", RELOAD_UV.x, RELOAD_UV.y));
						}
						else if (XInput.GetUp(XInput.Button.LIndexTrigger) || Input.GetKeyUp(KeyCode.LeftShift) || Input.GetMouseButtonUp(1))
						{
							isReloading = false;
							attachedTarget.lastAim = Vector2Int.one;
							attachedTarget.retroarch.SendCommand("GUN UP");
						}
					}
					else
					{
						Button button = Button.Null;
						Button button2 = Button.Null;
						bool flag9 = false;
						bool flag10 = false;
						bool flag11 = false;
						if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
						{
							flag9 = OVRInput.Get(IsLeftHand ? OVRInput.RawButton.LHandTrigger : OVRInput.RawButton.RHandTrigger, OVRInput.Controller.Touch);
							flag10 = OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LHandTrigger : OVRInput.RawButton.RHandTrigger, OVRInput.Controller.Touch);
							flag11 = OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LHandTrigger : OVRInput.RawButton.RHandTrigger, OVRInput.Controller.Touch);
						}
						else if (SteamVRInput.TouchMode)
						{
							flag9 = SteamVRInput.Get(IsLeftHand ? SteamVRInput.TouchButton.LGrip : SteamVRInput.TouchButton.RGrip);
							flag10 = SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LGrip : SteamVRInput.TouchButton.RGrip);
							flag11 = SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LGrip : SteamVRInput.TouchButton.RGrip);
						}
						else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
						{
							flag9 = SteamVRInput.Get(IsLeftHand ? SteamVRInput.Button.LGrip : SteamVRInput.Button.RGrip);
							flag10 = SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LGrip : SteamVRInput.Button.RGrip);
							flag11 = SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LGrip : SteamVRInput.Button.RGrip);
						}
						if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
						{
							if (OVRInput.GetDown((!IsLeftHand) ? OVRInput.RawButton.A : OVRInput.RawButton.X, OVRInput.Controller.Touch))
							{
								button = Button.AuxA;
							}
							else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.Y : OVRInput.RawButton.B, OVRInput.Controller.Touch))
							{
								button = Button.AuxB;
							}
							else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickUp : OVRInput.RawButton.RThumbstickUp, OVRInput.Controller.Touch))
							{
								button = Button.AuxC;
							}
							else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickLeft : OVRInput.RawButton.RThumbstickLeft, OVRInput.Controller.Touch))
							{
								button = Button.Select;
							}
							else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickRight : OVRInput.RawButton.RThumbstickRight, OVRInput.Controller.Touch))
							{
								button = Button.Start;
							}
							else if (OVRInput.GetUp((!IsLeftHand) ? OVRInput.RawButton.A : OVRInput.RawButton.X, OVRInput.Controller.Touch))
							{
								button2 = Button.AuxA;
							}
							else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.Y : OVRInput.RawButton.B, OVRInput.Controller.Touch))
							{
								button2 = Button.AuxB;
							}
							else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickUp : OVRInput.RawButton.RThumbstickUp, OVRInput.Controller.Touch))
							{
								button2 = Button.AuxC;
							}
							else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickLeft : OVRInput.RawButton.RThumbstickLeft, OVRInput.Controller.Touch))
							{
								button2 = Button.Select;
							}
							else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickRight : OVRInput.RawButton.RThumbstickRight, OVRInput.Controller.Touch))
							{
								button2 = Button.Start;
							}
							if (flag9)
							{
								if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickLeft : OVRInput.RawButton.RThumbstickLeft, OVRInput.Controller.Touch))
								{
									button = Button.DpadLeft;
								}
								else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickRight : OVRInput.RawButton.RThumbstickRight, OVRInput.Controller.Touch))
								{
									button = Button.DpadRight;
								}
								else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickUp : OVRInput.RawButton.RThumbstickUp, OVRInput.Controller.Touch))
								{
									button = Button.DpadUp;
								}
								else if (OVRInput.GetDown(IsLeftHand ? OVRInput.RawButton.LThumbstickDown : OVRInput.RawButton.RThumbstickDown, OVRInput.Controller.Touch))
								{
									button = Button.DpadDown;
								}
								else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickLeft : OVRInput.RawButton.RThumbstickLeft, OVRInput.Controller.Touch))
								{
									button2 = Button.DpadLeft;
								}
								else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickRight : OVRInput.RawButton.RThumbstickRight, OVRInput.Controller.Touch))
								{
									button2 = Button.DpadRight;
								}
								else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickUp : OVRInput.RawButton.RThumbstickUp, OVRInput.Controller.Touch))
								{
									button2 = Button.DpadUp;
								}
								else if (OVRInput.GetUp(IsLeftHand ? OVRInput.RawButton.LThumbstickDown : OVRInput.RawButton.RThumbstickDown, OVRInput.Controller.Touch))
								{
									button2 = Button.DpadDown;
								}
							}
						}
						else if (SteamVRInput.TouchMode)
						{
							if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.X : SteamVRInput.TouchButton.A))
							{
								button = Button.AuxA;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.Y : SteamVRInput.TouchButton.B))
							{
								button = Button.AuxB;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadUp : SteamVRInput.TouchButton.RDpadUp))
							{
								button = Button.AuxC;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadLeft : SteamVRInput.TouchButton.RDpadLeft))
							{
								button = Button.Select;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadRight : SteamVRInput.TouchButton.RDpadRight))
							{
								button = Button.Start;
							}
							if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.X : SteamVRInput.TouchButton.A))
							{
								button2 = Button.AuxA;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.Y : SteamVRInput.TouchButton.B))
							{
								button2 = Button.AuxB;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadUp : SteamVRInput.TouchButton.RDpadUp))
							{
								button2 = Button.AuxC;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadLeft : SteamVRInput.TouchButton.RDpadLeft))
							{
								button2 = Button.Select;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadRight : SteamVRInput.TouchButton.RDpadRight))
							{
								button2 = Button.Start;
							}
							if (flag9)
							{
								if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadLeft : SteamVRInput.TouchButton.RDpadLeft))
								{
									button = Button.DpadLeft;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadRight : SteamVRInput.TouchButton.RDpadRight))
								{
									button = Button.DpadRight;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadUp : SteamVRInput.TouchButton.RDpadUp))
								{
									button = Button.DpadUp;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.TouchButton.LDpadDown : SteamVRInput.TouchButton.RDpadDown))
								{
									button = Button.DpadDown;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadLeft : SteamVRInput.TouchButton.RDpadLeft))
								{
									button2 = Button.DpadLeft;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadRight : SteamVRInput.TouchButton.RDpadRight))
								{
									button2 = Button.DpadRight;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadUp : SteamVRInput.TouchButton.RDpadUp))
								{
									button2 = Button.DpadUp;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.TouchButton.LDpadDown : SteamVRInput.TouchButton.RDpadDown))
								{
									button2 = Button.DpadDown;
								}
							}
						}
						else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
						{
							if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadDown : SteamVRInput.Button.RPadDown))
							{
								button = Button.AuxA;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadUp : SteamVRInput.Button.RPadUp))
							{
								button = Button.AuxB;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LMenu : SteamVRInput.Button.RMenu))
							{
								button = Button.AuxC;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadLeft : SteamVRInput.Button.RPadLeft))
							{
								button = Button.Select;
							}
							else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadRight : SteamVRInput.Button.RPadRight))
							{
								button = Button.Start;
							}
							if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadDown : SteamVRInput.Button.RPadDown))
							{
								button2 = Button.AuxA;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadUp : SteamVRInput.Button.RPadUp))
							{
								button2 = Button.AuxB;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LMenu : SteamVRInput.Button.RMenu))
							{
								button2 = Button.AuxC;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadLeft : SteamVRInput.Button.RPadLeft))
							{
								button2 = Button.Select;
							}
							else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadRight : SteamVRInput.Button.RPadRight))
							{
								button2 = Button.Start;
							}
							if (flag9)
							{
								if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadLeft : SteamVRInput.Button.RPadLeft))
								{
									button = Button.DpadLeft;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadRight : SteamVRInput.Button.RPadRight))
								{
									button = Button.DpadRight;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadUp : SteamVRInput.Button.RPadUp))
								{
									button = Button.DpadUp;
								}
								else if (SteamVRInput.GetDown(IsLeftHand ? SteamVRInput.Button.LPadDown : SteamVRInput.Button.RPadDown))
								{
									button = Button.DpadDown;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadLeft : SteamVRInput.Button.RPadLeft))
								{
									button2 = Button.DpadLeft;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadRight : SteamVRInput.Button.RPadRight))
								{
									button2 = Button.DpadRight;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadUp : SteamVRInput.Button.RPadUp))
								{
									button2 = Button.DpadUp;
								}
								else if (SteamVRInput.GetUp(IsLeftHand ? SteamVRInput.Button.LPadDown : SteamVRInput.Button.RPadDown))
								{
									button2 = Button.DpadDown;
								}
							}
						}
						if (GetVirtualButton(Button.AuxA, 0))
						{
							button = Button.AuxA;
						}
						else if (GetVirtualButton(Button.AuxB, 0))
						{
							button = Button.AuxB;
						}
						else if (GetVirtualButton(Button.AuxC, 0))
						{
							button = Button.AuxC;
						}
						else if (GetVirtualButton(Button.Select, 0))
						{
							button = Button.Select;
						}
						else if (GetVirtualButton(Button.Start, 0))
						{
							button = Button.Start;
						}
						if (GetVirtualButton(Button.AuxA, 1))
						{
							button2 = Button.AuxA;
						}
						else if (GetVirtualButton(Button.AuxB, 1))
						{
							button2 = Button.AuxB;
						}
						else if (GetVirtualButton(Button.AuxC, 1))
						{
							button2 = Button.AuxC;
						}
						else if (GetVirtualButton(Button.Select, 1))
						{
							button2 = Button.Select;
						}
						else if (GetVirtualButton(Button.Start, 1))
						{
							button2 = Button.Start;
						}
						if (shouldReleaseGripModifiers)
						{
							if (flag10)
							{
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 7);
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 6);
								shouldReleaseGripModifiers = false;
							}
							else if (flag11)
							{
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 12);
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 11);
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 14);
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 13);
								shouldReleaseGripModifiers = false;
							}
						}
						if (gripModifierButtons.Contains(button))
						{
							shouldReleaseGripModifiers = true;
						}
						if (button > (Button)0 && button < (Button)90)
						{
							attachedTarget.retroarch.SendCommand("BINPUT DOWN " + (int)button);
						}
						if (button2 > (Button)0 && button2 < (Button)90)
						{
							attachedTarget.retroarch.SendCommand("BINPUT UP " + (int)button2);
						}
						if (GetVirtualButton(Button.Reload, 0))
						{
							isReloading = true;
							attachedTarget.retroarch.SendCommand(string.Format("GUN {0} {1}", RELOAD_UV.x, RELOAD_UV.y));
						}
						else if (GetVirtualButton(Button.Reload, 1))
						{
							isReloading = false;
							attachedTarget.lastAim = Vector2Int.one;
							attachedTarget.retroarch.SendCommand("GUN UP");
						}
					}
					if (cheatTrigger != 0)
					{
						Game game2 = attachedTarget.retroarch.game;
						if (((game2 != null) ? game2.core : null) == "fceumm_libretro")
						{
							if (cheatTrigger == 1)
							{
								attachedTarget.retroarch.SendCommand("BINPUT DOWN " + 14);
								cheatTrigger = -1;
								Analytics.zapperCheater = true;
							}
							else if (cheatTrigger == -1)
							{
								attachedTarget.retroarch.SendCommand("BINPUT UP " + 14);
								cheatTrigger = 0;
							}
						}
					}
				}
			}
			if (lastUpdateRapidFireToggleFrame == Time.frameCount)
			{
				return;
			}
			lastUpdateRapidFireToggleFrame = Time.frameCount;
			if ((Input.GetKey(KeyCode.Q) && Input.GetKey(KeyCode.W)) || (XInput.Get(XInput.Button.LShoulder) && XInput.Get(XInput.Button.LShoulder)) || (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus && OVRInput.Get(OVRInput.RawButton.LThumbstickUp, OVRInput.Controller.Touch) && OVRInput.Get(OVRInput.RawButton.RThumbstickUp, OVRInput.Controller.Touch)) || (SteamVRInput.TouchMode && SteamVRInput.GetDown(SteamVRInput.TouchButton.LDpadUp) && SteamVRInput.GetDown(SteamVRInput.TouchButton.RDpadUp)) || (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR && SteamVRInput.GetDown(SteamVRInput.Button.LMenu) && SteamVRInput.GetDown(SteamVRInput.Button.RMenu)))
			{
				if (rapidFireTogglePressedTime < 0f)
				{
					rapidFireTogglePressedTime = 0f;
				}
				rapidFireTogglePressedTime += Time.deltaTime;
				if (rapidFireTogglePressedTime > 1f && rapidFireTogglePressedTime < 10f)
				{
					rapidFireTogglePressedTime = 10f;
					rapidFireMode = !rapidFireMode;
					if (ActiveInputManager.IsHandActive)
					{
						VibrationManager.Vibrate(HandType.Left, 0.6f, 60);
						VibrationManager.Vibrate(HandType.Right, 0.6f, 60);
					}
				}
			}
			else
			{
				rapidFireTogglePressedTime = -1f;
			}
		}
		else
		{
			if (!(handController != null))
			{
				return;
			}
			if (ForceShowHandsTime > 0f && Time.realtimeSinceStartup - ForceShowHandsTime <= 3f && MainMenu.Instance.container.activeSelf)
			{
				if (lightgunId == 0)
				{
					lightgunId = 1;
				}
				ShowGun(ActiveInputManager.IsHandActive);
				ResetPosition();
			}
			else
			{
				ForceShowHandsTime = -1f;
			}
			if (ForceShowHandsTime < 0f)
			{
				Lightgun obj3 = lightgun;
				if ((object)obj3 != null && obj3.gameObject.activeSelf)
				{
					ShowGun(false);
				}
			}
		}
	}

	private void FixedUpdate()
	{
		if (!handController)
		{
			return;
		}
		Lightgun obj = lightgun;
		if ((object)obj == null || !obj.gameObject.activeSelf)
		{
			return;
		}
		spinFixedJoint.MovePosition(spinPivot.transform.position);
		spinFixedJoint.MoveRotation(spinPivot.transform.rotation);
		if (spinHinge.useLimits || !(Time.unscaledTime < lastSpinTime + 0.75f))
		{
			return;
		}
		if (Time.unscaledTime < lastSpinTime + 0.25f)
		{
			float f = Mathf.Clamp(spinFixedJoint.transform.InverseTransformVector(spinFixedJoint.angularVelocity).x, -100f, 100f);
			if (Mathf.Sign(f) == Mathf.Sign(spinDirection))
			{
				if (Mathf.Abs(f) > Mathf.Abs(spinDirection))
				{
					spinDirection = f;
				}
			}
			else if (Mathf.Abs(spinDirection) < 15f && Mathf.Abs(f) >= 15f)
			{
				spinDirection = f;
			}
		}
		spinHingeRigidbody.AddRelativeTorque(spinDirection, 0f, 0f, ForceMode.VelocityChange);
	}

	private void LateUpdate()
	{
		if (handController == null && crosshair != null && GameSystem.ControlledHasLightgunInput && !ActiveInputManager.IsHandActive)
		{
			bool flag = false;
			RaycastHit hitInfo;
			if (Physics.Raycast(aim.position, aim.TransformDirection(Vector3.forward), out hitInfo, 30f, LayerDatabase.Instance.LightGunTarget, QueryTriggerInteraction.Collide))
			{
				Transform parent = hitInfo.transform.parent;
				LightgunTarget lightgunTarget = (((object)parent != null) ? parent.GetComponent<LightgunTarget>() : null);
				if ((object)lightgunTarget != null)
				{
					Retroarch retroarch = lightgunTarget.retroarch;
					if ((object)retroarch != null)
					{
						bool isRunning = retroarch.isRunning;
						if (true && lightgunTarget.retroarch.HasLightgunGame)
						{
							flag = true;
						}
					}
				}
			}
			if (flag)
			{
				if (!crosshair.gameObject.activeSelf)
				{
					crosshair.gameObject.SetActive(true);
				}
				crosshair.transform.position = hitInfo.point + hitInfo.normal * 0.0005f;
				crosshair.transform.LookAt(hitInfo.point - hitInfo.normal);
				crosshair.localScale = hitInfo.distance * 0.055f * Vector3.one;
			}
			else if (crosshair.gameObject.activeSelf)
			{
				crosshair.gameObject.SetActive(false);
			}
		}
		else if (crosshair != null && crosshair.gameObject.activeSelf)
		{
			crosshair.gameObject.SetActive(false);
		}
	}

	private void Spin(bool spin)
	{
		if (spin && spinHinge.useLimits)
		{
			spinHinge.connectedBody = null;
			spinHinge.gameObject.SetActive(false);
			spinHinge.transform.position = spinFixedJoint.position;
			spinHinge.transform.rotation = spinFixedJoint.rotation;
			spinHinge.connectedBody = spinConnectedBody;
			spinHinge.transform.RotateAround(spinPivot.position, -spinPivot.right, Settings.GunAlignment);
			spinHinge.gameObject.SetActive(true);
			spinHinge.useLimits = false;
			ResetPosition();
			lightgun.transform.SetParent(spinHinge.transform, true);
			spinDirection = Mathf.Clamp(spinHingeRigidbody.transform.InverseTransformVector(spinHingeRigidbody.angularVelocity).x * 1f, -100f, 100f);
			spinHingeRigidbody.AddRelativeTorque(spinDirection, 0f, 0f, ForceMode.VelocityChange);
			lastSpinTime = Time.unscaledTime;
		}
		if (!spin && !spinHinge.useLimits)
		{
			ResetPosition();
			spinHinge.transform.position = spinHinge.connectedBody.transform.position;
			spinHinge.transform.rotation = spinHinge.connectedBody.transform.rotation;
			spinHinge.useLimits = true;
		}
	}

	private void ShowGun(bool show)
	{
		Lightgun obj = lightgun;
		if ((object)obj == null || obj.gameObject.activeSelf != show)
		{
			Transform[] array = handMeshes;
			for (int i = 0; i < array.Length; i++)
			{
				array[i].gameObject.SetActive(!show);
			}
			if (show)
			{
				SetupGun();
			}
			Lightgun obj2 = lightgun;
			if ((object)obj2 != null)
			{
				obj2.gameObject.SetActive(show);
			}
			if ((bool)recoilPivot)
			{
				recoilPivot.localRotation = Quaternion.identity;
			}
		}
	}

	private void SetupGun()
	{
		if (lightgunId == lastLightgunId)
		{
			return;
		}
		lastLightgunId = lightgunId;
		Lightgun obj = lightgun;
		Object.Destroy(((object)obj != null) ? obj.gameObject : null);
		lightgun = Lightgun.Load(lightgunId, base.transform);
		lightgun.gameObject.SetActive(false);
		aim = lightgun.aim;
		ResetPosition();
		if ((bool)handController)
		{
			spinPivot.position = lightgun.pivot.position;
			spinPivot.rotation = lightgun.pivot.rotation;
			return;
		}
		if ((bool)sightGrip)
		{
			lightgun.transform.rotation = sightGrip.rotation * Quaternion.Inverse(lightgun.sight.localRotation);
			lightgun.transform.position += sightGrip.position - lightgun.sight.position;
		}
		if (PlayerVRSetup.VREnabled)
		{
			lightgun.transform.localPosition += new Vector3(0f, -0.045f, 0.06f);
		}
		Material material = lightgun.GetComponent<Renderer>().material;
		material.SetColor("_Color", new Color(1f, 1f, 1f, 0.3f));
		material.SetFloat("_GlossMapScale", 0.5f);
		material.SetInt("_SrcBlend", 5);
		material.SetInt("_DstBlend", 10);
		material.SetInt("_ZWrite", 0);
		material.EnableKeyword("_ALPHABLEND_ON");
		material.renderQueue = 3000;
	}

	private void ResetPosition()
	{
		if (lightgun.transform.parent != base.transform)
		{
			lightgun.transform.parent = base.transform;
		}
		lightgun.SnapGrip(grip);
		lightgun.transform.RotateAround(lightgun.pivot.transform.position, -lightgun.pivot.transform.right, Settings.GunAlignment);
	}

	private void RefreshVirtualButtons()
	{
		for (int i = 0; i < 3; i++)
		{
			if (virtualButtons[i] == null)
			{
				virtualButtons[i] = new VirtualButton();
			}
			virtualButtons[i].trigger = (ActionTrigger)i;
			virtualButtons[i].button = Button.Null;
			virtualButtons[i].invert = false;
			virtualButtons[i].isDown = false;
			virtualButtons[i].isUp = false;
			virtualButtons[i].isPressed = false;
		}
		int num = 0;
		virtualButtons[num].invert = Settings.GunGripTrigger == 1;
		switch (Settings.GunGripAction)
		{
		case 0:
			virtualButtons[num].button = Button.Spin;
			break;
		case 1:
			virtualButtons[num].button = Button.AuxA;
			break;
		case 2:
			virtualButtons[num].button = Button.AuxB;
			break;
		case 3:
			virtualButtons[num].button = Button.AuxC;
			break;
		case 4:
			virtualButtons[num].button = Button.Reload;
			break;
		}
		num = 1;
		switch (Settings.GunPointUp)
		{
		case 1:
			virtualButtons[num].button = Button.AuxA;
			break;
		case 2:
			virtualButtons[num].button = Button.AuxB;
			break;
		case 3:
			virtualButtons[num].button = Button.AuxC;
			break;
		case 4:
			virtualButtons[num].button = Button.AuxA;
			virtualButtons[num].invert = true;
			break;
		case 5:
			virtualButtons[num].button = Button.AuxB;
			virtualButtons[num].invert = true;
			break;
		case 6:
			virtualButtons[num].button = Button.AuxC;
			virtualButtons[num].invert = true;
			break;
		case 7:
			virtualButtons[num].button = Button.Reload;
			break;
		}
		num = 2;
		switch (Settings.GunPointDown)
		{
		case 1:
			virtualButtons[num].button = Button.AuxA;
			break;
		case 2:
			virtualButtons[num].button = Button.AuxB;
			break;
		case 3:
			virtualButtons[num].button = Button.AuxC;
			break;
		case 4:
			virtualButtons[num].button = Button.AuxA;
			virtualButtons[num].invert = true;
			break;
		case 5:
			virtualButtons[num].button = Button.AuxB;
			virtualButtons[num].invert = true;
			break;
		case 6:
			virtualButtons[num].button = Button.AuxC;
			virtualButtons[num].invert = true;
			break;
		case 7:
			virtualButtons[num].button = Button.Reload;
			break;
		}
	}

	private bool GetVirtualButton(Button button, int mode)
	{
		bool result = false;
		VirtualButton virtualButton = null;
		for (int i = 0; i < 3; i++)
		{
			if (virtualButtons[i].button == button)
			{
				virtualButton = virtualButtons[i];
				break;
			}
		}
		if (virtualButton != null)
		{
			switch (mode)
			{
			case 0:
				result = virtualButton.isDown;
				break;
			case 1:
				result = virtualButton.isUp;
				break;
			case 2:
				result = virtualButton.isPressed;
				break;
			}
		}
		return result;
	}
}
