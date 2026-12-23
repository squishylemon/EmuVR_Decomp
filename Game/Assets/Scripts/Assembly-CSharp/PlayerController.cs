using EmuVR.InputManager;
using UnityEngine;

public class PlayerController : MonoBehaviour
{
	private static bool isCursorLocked = false;

	private static bool isCursorTempLocked = false;

	private static bool autoLocked = false;

	private static bool lockButton = false;

	private static bool isQuitting = false;

	private static bool isRunningKey = false;

	private static bool isRunningButton = false;

	[SerializeField]
	private Rigidbody ghost;

	[SerializeField]
	private Transform body;

	[SerializeField]
	private float sensitivity = 3f;

	[SerializeField]
	private float maxSpeed = 1f;

	[SerializeField]
	private float acceleration = 6f;

	[SerializeField]
	private LayerMask heightColliderMask;

	[SerializeField]
	private LayerMask heightColliderMaskVR;

	private Vector2 analogSensitivityMultiplier = new Vector2(0.8f, 0.6f);

	private Vector2 mouseRotation = Vector2.zero;

	private Vector3 direction = Vector3.zero;

	private Vector3 velocity = Vector3.zero;

	private Vector2 rotation = Vector2.zero;

	private Vector3 teleportOffset = Vector3.zero;

	private Vector3 newScale = Vector3.zero;

	private Vector3 prevPosition = Vector3.zero;

	private Rigidbody rigidbody;

	private Transform head;

	private Transform rotationTransform;

	private SphereCollider headCollider;

	private float heightMin = 0.4f;

	private float heightMax = 2f;

	private float heightMinVR = -0.5f;

	private float heightMaxVR = 0.8f;

	private float heightDirection;

	private float heightResetLastTime;

	private float heightResetPressingTime;

	private int snapTurnHand;

	private int snapTurnButton;

	private int snapTurnKey;

	private Vector3 heightContainerPosition = Vector3.zero;

	private float gravityTimer;

	private LongPressControl longPressControl;

	private bool snapHeight;

	private float heightVelocity;

	private float heightJerk = 1f;

	public static Rigidbody Rigidbody;

	public static Transform preTransform;

	public static Vector3 TeleportTarget;

	public static float ScaleTarget;

	private static float initialHeight = -999f;

	private static bool IsCursorLocked
	{
		get
		{
			if (!isCursorLocked)
			{
				return isCursorTempLocked;
			}
			return true;
		}
	}

	public static bool AttachCablePressed { get; private set; }

	public static bool ToggleTVPressed { get; private set; }

	private void Start()
	{
		rigidbody = GetComponent<Rigidbody>();
		Rigidbody = rigidbody;
		head = PlayerVRSetup.PlayerCamera.transform;
		Transform obj = PlayerVRSetup.PlayerCamera.transform.Find("Head/Collider");
		headCollider = (((object)obj != null) ? obj.GetComponent<SphereCollider>() : null);
		longPressControl = new LongPressControl(this);
		if (PlayerVRSetup.VREnabled)
		{
			rotationTransform = PlayerVRSetup.PlayerRig;
			preTransform = new GameObject().transform;
			preTransform.gameObject.hideFlags = HideFlags.HideAndDontSave;
			preTransform.parent = rotationTransform.parent;
			preTransform.localPosition = rotationTransform.localPosition;
			preTransform.localRotation = rotationTransform.localRotation;
			preTransform.localScale = rotationTransform.localScale;
			heightMin = heightMinVR;
			heightMax = heightMaxVR;
			heightColliderMask = heightColliderMaskVR;
		}
		else
		{
			rotationTransform = PlayerVRSetup.PlayerCamera.transform;
		}
		SetLockedCursor(Settings.StartMouseLocked || isCursorLocked);
		if (GameManager.isHeadless && !Application.isEditor)
		{
			PlayerVRSetup.HeightContainer.localPosition = new Vector3(0f, -100f, 0f);
		}
		if (initialHeight == -999f)
		{
			initialHeight = PlayerVRSetup.HeightContainer.localPosition.y;
		}
		heightContainerPosition = PlayerVRSetup.HeightContainer.localPosition;
	}

	private void Update()
	{
		if (InputManager.GetButtonDown(Button.ToggleLockCursor) && !GameSystem.ControlledHasMouseInput)
		{
			SetLockedCursor(!isCursorLocked);
		}
		if (!GameSystem.ControlledHasMouseInput)
		{
			bool button = InputManager.GetButton(Button.LockCursor);
			if (lockButton != button)
			{
				lockButton = button;
				SetLockedCursor(lockButton, true);
			}
		}
		if ((Settings.TeleportMode && !HandPointer.LeftIsPointing && InputManager.GetButtonDown(Button.LLeft) && !InputManager.GetButton(Button.TeleportForwardLeft) && !InputManager.GetButton(Button.TeleportBackLeft)) || (!HandPointer.RightIsPointing && InputManager.GetButtonDown(Button.RLeft) && !InputManager.GetButton(Button.TeleportForwardRight) && !InputManager.GetButton(Button.TeleportBackRight)))
		{
			snapTurnHand = -1;
		}
		else if ((Settings.TeleportMode && !HandPointer.LeftIsPointing && InputManager.GetButtonDown(Button.LRight) && !InputManager.GetButton(Button.TeleportForwardLeft) && !InputManager.GetButton(Button.TeleportBackLeft)) || (!HandPointer.RightIsPointing && InputManager.GetButtonDown(Button.RRight) && !InputManager.GetButton(Button.TeleportForwardRight) && !InputManager.GetButton(Button.TeleportBackRight)))
		{
			snapTurnHand = 1;
		}
		else
		{
			snapTurnHand = 0;
		}
		if (XInput.GetDown(XInput.Button.LShoulder))
		{
			snapTurnButton = -1;
		}
		else if (XInput.GetDown(XInput.Button.RShoulder))
		{
			snapTurnButton = 1;
		}
		else
		{
			snapTurnButton = 0;
		}
		if (Input.GetKeyDown(KeyCode.Q))
		{
			snapTurnKey = -1;
		}
		else if (Input.GetKeyDown(KeyCode.E))
		{
			snapTurnKey = 1;
		}
		else
		{
			snapTurnKey = 0;
		}
		bool flag = Mathf.Abs(direction.x) < 0.01f && Mathf.Abs(direction.z) < 0.01f;
		bool flag2 = InputManager.GetButton(Button.RunKey) && !GameSystem.ControlledSystem;
		if (Settings.RunKeyMode == 0)
		{
			isRunningKey = flag2;
		}
		else if (Settings.RunKeyMode == 1)
		{
			isRunningKey = !flag2;
		}
		else if (Settings.RunKeyMode == 3)
		{
			isRunningKey = flag2 || (isRunningKey && !flag);
		}
		else if (Settings.RunKeyMode == 4)
		{
			isRunningKey = !flag2 && (isRunningKey | flag);
		}
		else if (InputManager.GetButtonDown(Button.RunKey) && !GameSystem.ControlledSystem)
		{
			isRunningKey = !isRunningKey;
		}
		bool flag3 = InputManager.GetButton(Button.RunButton) && !GameSystem.ControlledSystem;
		if (Settings.RunButtonMode == 0)
		{
			isRunningButton = flag3;
		}
		else if (Settings.RunButtonMode == 1)
		{
			isRunningButton = !flag3;
		}
		else if (Settings.RunButtonMode == 3)
		{
			isRunningButton = flag3 || (isRunningButton && !flag);
		}
		else if (Settings.RunButtonMode == 4)
		{
			isRunningButton = !flag3 && (isRunningButton | flag);
		}
		else if (InputManager.GetButtonDown(Button.RunButton) && !GameSystem.ControlledSystem)
		{
			isRunningButton = !isRunningButton;
		}
		mouseRotation = InputManager.GetAnalog(Analog.RotateCameraMouse);
		Vector3 position = base.transform.position;
		for (int i = 0; i < 3; i++)
		{
			if (Mathf.Abs(position[i] - prevPosition[i]) < 0.0001f)
			{
				position[i] = prevPosition[i];
			}
		}
		base.transform.position = position;
		prevPosition = base.transform.position;
		AttachCablePressed = false;
		if ((bool)SelectableManager.SelectedObject)
		{
			if (longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.Begin))
			{
				FlexNetworkTransform flex;
				if (FlexNetworkTransform.FindFlex(SelectableManager.SelectedObject.transform, out flex) && flex.enabled)
				{
					longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.StartTimer, 0.5f);
				}
				else
				{
					AttachCablePressed = true;
				}
			}
			FlexNetworkTransform flex2;
			if (longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.Triggered) && FlexNetworkTransform.FindFlex(SelectableManager.SelectedObject.transform, out flex2) && flex2.enabled)
			{
				flex2.CmdFreeze(!flex2.frozen);
				VibrationManager.VibrateActiveHand(0.8f, 90);
			}
			if (longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.Canceled))
			{
				AttachCablePressed = true;
			}
		}
		else if (InputManager.GetButtonDown(Button.ChangeCable))
		{
			AttachCablePressed = true;
		}
		ToggleTVPressed = false;
		object obj = SelectableManager.SelectedObject;
		if (obj == null)
		{
			obj = ObjectGrabber.carriedObject;
			if (obj == null)
			{
				HandGrabber obj2 = HandGrabber.HandGrabbers[0];
				if ((object)obj2 == null)
				{
					obj = null;
				}
				else
				{
					HandGrabbable grabbedObject = obj2.GrabbedObject;
					obj = (((object)grabbedObject != null) ? grabbedObject.gameObject : null);
				}
			}
		}
		GameObject gameObject = (GameObject)obj;
		if (GameSystem.ControlledSystem == null && gameObject != null)
		{
			longPressControl.GetLongPress(Button.ToggleTV, LongPressMode.BeginAndStartTimer, 0.5f);
			if ((longPressControl.GetLongPress(Button.ToggleTV, LongPressMode.Triggered) || Input.GetKeyDown(KeyCode.Delete)) && gameObject.GetComponent<Selectable>().CanGrab)
			{
				ObjectDestroyer.Destroy(gameObject.gameObject);
			}
			if (longPressControl.GetLongPress(Button.ToggleTV, LongPressMode.Canceled))
			{
				ToggleTVPressed = true;
			}
		}
		else if (InputManager.GetButtonDown(Button.ToggleTV))
		{
			ToggleTVPressed = true;
		}
		if (!ObjectGrabber.carriedObject)
		{
			HandGrabber obj3 = HandGrabber.HandGrabbers[0];
			if (!(((object)obj3 != null) ? obj3.GrabbedObject : null))
			{
				HandGrabber obj4 = HandGrabber.HandGrabbers[1];
				if (!(((object)obj4 != null) ? obj4.GrabbedObject : null))
				{
					return;
				}
			}
		}
		if ((PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus && OVRInput.Get(OVRInput.RawButton.LIndexTrigger) && OVRInput.Get(OVRInput.RawButton.RIndexTrigger) && OVRInput.Get(OVRInput.RawButton.LHandTrigger) && OVRInput.Get(OVRInput.RawButton.RHandTrigger) && OVRInput.Get(OVRInput.RawButton.LThumbstick) && OVRInput.Get(OVRInput.RawButton.RThumbstick)) || (SteamVRInput.TouchMode && SteamVRInput.Get(SteamVRInput.TouchButton.LTrigger) && SteamVRInput.Get(SteamVRInput.TouchButton.RTrigger) && SteamVRInput.Get(SteamVRInput.TouchButton.LGrip) && SteamVRInput.Get(SteamVRInput.TouchButton.RGrip) && SteamVRInput.Get(SteamVRInput.TouchButton.LThumbstick) && SteamVRInput.Get(SteamVRInput.TouchButton.RThumbstick)) || (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR && !SteamVRInput.TouchMode && SteamVRInput.Get(SteamVRInput.Button.LGrip) && SteamVRInput.Get(SteamVRInput.Button.RGrip) && SteamVRInput.Get(SteamVRInput.Button.LTrigger) && SteamVRInput.Get(SteamVRInput.Button.RTrigger) && SteamVRInput.Get(SteamVRInput.Button.LMenu) && SteamVRInput.Get(SteamVRInput.Button.RMenu)) || (XInput.Get(XInput.Button.LThumbstick) && XInput.Get(XInput.Button.RThumbstick) && XInput.Get(XInput.Button.LShoulder) && XInput.Get(XInput.Button.RShoulder) && XInput.Get(XInput.Button.LIndexTrigger)) || (Input.GetKey(KeyCode.LeftShift) && Input.GetKey(KeyCode.LeftControl) && Input.GetKey(KeyCode.RightShift) && Input.GetKey(KeyCode.RightControl)))
		{
			if (gravityTimer > -1f)
			{
				gravityTimer += Time.deltaTime;
			}
			if (!(gravityTimer > 1f))
			{
				return;
			}
			gravityTimer = -1f;
			if (ObjectGrabber.carriedObject != null)
			{
				NetworkPlayer.ToggleGravity(0, ObjectGrabber.carriedObject);
			}
			HandGrabber[] handGrabbers = HandGrabber.HandGrabbers;
			foreach (HandGrabber handGrabber in handGrabbers)
			{
				if (handGrabber != null && handGrabber.GrabbedObject != null)
				{
					NetworkPlayer.ToggleGravity((int)handGrabber.HandType, handGrabber.GrabbedObject.gameObject);
					VibrationManager.Vibrate(handGrabber.HandType, 0.8f, 90);
				}
			}
		}
		else if (gravityTimer != 0f)
		{
			gravityTimer = 0f;
		}
	}

	private void FixedUpdate()
	{
		if (GameManager.isHeadless && !Application.isEditor)
		{
			return;
		}
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			SetPositions();
		}
		snapHeight = false;
		rotation = Vector2.zero;
		heightDirection = 0f;
		if (!GameSystem.ControlledSystem)
		{
			SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
			if (localPlayer != null && localPlayer.isReadyLobby)
			{
				if (PlayerVRSetup.VREnabled && !Settings.SmoothRotation && !InputManager.GetButton(Button.RotateObjectModifierB))
				{
					rotation.x += snapTurnHand * Settings.SnapRotationValue;
					if (!InputManager.GetButton(Button.UberModifier))
					{
						rotation.x += snapTurnButton * Settings.SnapRotationValue;
					}
					if (!InputManager.GetButton(Button.HeightModifier))
					{
						rotation.x += snapTurnKey * Settings.SnapRotationValue;
					}
				}
				if (InputManager.GetButtonUp(Button.RotateObjectModifierB))
				{
					heightResetLastTime = Time.realtimeSinceStartup - 0.25f;
					heightVelocity = 0f;
				}
				if (Time.realtimeSinceStartup - heightResetLastTime > 1f)
				{
					if (PlayerVRSetup.VREnabled)
					{
						if (Settings.TeleportMode)
						{
							if (((InputManager.GetButtonDown(Button.RDown) || XInput.GetDown(XInput.Button.RThumbstickDown)) && InputManager.GetButton(Button.UberModifier)) || (snapTurnButton < 0 && !InputManager.GetButton(Button.RotateObjectModifierB)) || (snapTurnKey < 0 && InputManager.GetButton(Button.HeightModifier)))
							{
								heightDirection = -0.1f;
								snapHeight = true;
							}
							else if (((InputManager.GetButtonDown(Button.RUp) || XInput.GetDown(XInput.Button.RThumbstickUp)) && InputManager.GetButton(Button.UberModifier)) || (snapTurnButton > 0 && !InputManager.GetButton(Button.RotateObjectModifierB)) || (snapTurnKey > 0 && InputManager.GetButton(Button.HeightModifier)))
							{
								heightDirection = 0.1f;
								snapHeight = true;
							}
						}
						else
						{
							if (InputManager.GetButton(Button.UberModifier))
							{
								heightDirection = InputManager.GetAnalog(Analog.RotateCameraVR).y * Time.deltaTime;
							}
							if (!InputManager.GetButton(Button.RotateObjectModifierB) && InputManager.GetButton(Button.HeightModifier))
							{
								if (InputManager.GetButton(Button.SnapTurnLeft))
								{
									heightDirection = 0f - Time.deltaTime;
								}
								else if (InputManager.GetButton(Button.SnapTurnRight))
								{
									heightDirection = Time.deltaTime;
								}
							}
						}
					}
					else if (!InputManager.GetButton(Button.RotateObjectModifierB))
					{
						if (InputManager.GetButton(Button.SnapTurnLeft))
						{
							heightDirection = 0f - Time.deltaTime;
						}
						else if (InputManager.GetButton(Button.SnapTurnRight))
						{
							heightDirection = Time.deltaTime;
						}
					}
					if (InputManager.GetButton(Button.HeightReset) || InputManager.GetButton(Button.HeightResetVR))
					{
						if (heightResetPressingTime >= 0f)
						{
							if (InputManager.GetButton(Button.HeightResetVR))
							{
								heightResetPressingTime = 1f;
							}
							else
							{
								heightResetPressingTime += Time.deltaTime;
							}
						}
					}
					else if (heightResetPressingTime < 0f)
					{
						heightResetPressingTime = 0f;
					}
					if (heightResetPressingTime > 0.3f)
					{
						heightResetPressingTime = -1f;
						heightVelocity = 0f;
						heightDirection = (initialHeight - heightContainerPosition.y) * PlayerVRSetup.PlayerScale;
						heightResetLastTime = Time.realtimeSinceStartup;
						snapHeight = true;
					}
				}
			}
		}
		snapTurnHand = 0;
		snapTurnButton = 0;
		snapTurnKey = 0;
		if ((!InputManager.GetButton(Button.RotateObjectModifierB) || !ObjectGrabber.carriedObject) && (!PlayerVRSetup.VREnabled || Settings.SmoothRotation || Application.isEditor))
		{
			if (IsCursorLocked && !GameSystem.ControlledHasMouseInput && !PlayerVRSetup.VREnabled && !InputManager.GetButton(Button.RotateObjectModifierA))
			{
				rotation += mouseRotation * sensitivity;
			}
			if (!InputManager.GetButton(Button.UberModifier))
			{
				if (!PlayerVRSetup.VREnabled && (!GameSystem.ControlledSystem || GameSystem.ControlledHasLightgunInput))
				{
					rotation += Vector2.Scale(InputManager.GetAnalog(Analog.RotateCameraController) * sensitivity, analogSensitivityMultiplier);
				}
				else if (PlayerVRSetup.VREnabled && Settings.SmoothRotation && !InputManager.GetButton(Button.RotateObjectModifierB) && !HandPointer.RightIsPointing)
				{
					if (!GameSystem.ControlledSystem)
					{
						rotation += Vector2.Scale(new Vector2(InputManager.GetAnalog(Analog.RotateCameraVR).x, 0f) * sensitivity * Settings.SmoothRotationSpeed / 3f, analogSensitivityMultiplier);
					}
					if (IsCursorLocked && (!GameSystem.ControlledSystem || !GameSystem.ControlledHasMouseInput) && !InputManager.GetButton(Button.RotateObjectModifierA))
					{
						rotation.x += mouseRotation.x * sensitivity;
					}
					if (!GameSystem.ControlledSystem && !InputManager.GetButton(Button.HeightModifier))
					{
						rotation.x += Time.deltaTime * (float)snapTurnKey * 10f * sensitivity * Settings.SmoothRotationSpeed;
					}
				}
			}
		}
		if (Settings.InvertCameraY)
		{
			rotation.y *= -1f;
		}
		direction = Vector3.zero;
		if (!GameSystem.ControlledSystem)
		{
			SessionPlayer localPlayer2 = SessionPlayer.LocalPlayer;
			if (localPlayer2 != null && localPlayer2.isReadyLobby)
			{
				if (InputManager.GetButton(Button.WalkForward))
				{
					direction.z = 1f;
				}
				if (InputManager.GetButton(Button.WalkBackward))
				{
					direction.z = -1f;
				}
				if (InputManager.GetButton(Button.WalkLeft))
				{
					direction.x = -1f;
				}
				else if (InputManager.GetButton(Button.WalkRight))
				{
					direction.x = 1f;
				}
				Vector2 vector = Vector2.zero;
				if (!Settings.TeleportMode && !HandPointer.LeftIsPointing && (!InputManager.GetButton(Button.UberModifier) || InputManager.GetButton(Button.RunKey) || InputManager.GetButton(Button.RunButton)))
				{
					vector = InputManager.GetAnalog(Analog.Walk);
				}
				if (isRunningKey)
				{
					direction *= 4f;
				}
				if (isRunningButton)
				{
					vector *= 4f;
				}
				direction.z = Mathf.Clamp(direction.z + vector.y, -4f, 4f);
				direction.x = Mathf.Clamp(direction.x + vector.x, -4f, 4f);
			}
		}
		if (Settings.InstantaneousAcceleration)
		{
			velocity = direction;
		}
		else
		{
			velocity = Quaternion.Euler(0f, 0f - head.rotation.eulerAngles.y, 0f) * rigidbody.linearVelocity;
			for (int i = 0; i < 3; i++)
			{
				velocity[i] = Mathf.Lerp(velocity[i], direction[i] * maxSpeed, acceleration * Time.deltaTime);
				if (Mathf.Abs(velocity[i]) < 0.0001f)
				{
					velocity[i] = 0f;
				}
			}
		}
		if (velocity != Vector3.zero && (Input.GetKey(KeyCode.LeftAlt) || Input.GetMouseButton(2)))
		{
			velocity *= (Settings.InstantaneousAcceleration ? 0.01f : 0.1f);
		}
		CheckHeight();
		newScale = Vector3.zero;
		if (ScaleTarget != 0f)
		{
			newScale = Vector3.one * ScaleTarget;
			ScaleTarget = 0f;
			TeleportTarget = head.position;
			ScreenFader.ForceFade();
			heightVelocity = 0f;
			heightResetLastTime = Time.realtimeSinceStartup;
		}
		teleportOffset = Vector3.zero;
		if (TeleportTarget != Vector3.zero)
		{
			if (newScale != Vector3.zero)
			{
				Vector3 localScale = base.transform.localScale;
				base.transform.localScale = newScale;
				teleportOffset = TeleportTarget - head.position;
				base.transform.localScale = localScale;
			}
			else
			{
				teleportOffset = TeleportTarget - head.position;
			}
			teleportOffset.y = 0f;
			TeleportTarget = Vector3.zero;
		}
		rigidbody.linearVelocity = Quaternion.Euler(0f, head.rotation.eulerAngles.y, 0f) * velocity;
		if (PlayerVRSetup.VREnabled)
		{
			preTransform.position = rotationTransform.position + rigidbody.linearVelocity * Time.deltaTime + teleportOffset;
			preTransform.rotation = rotationTransform.rotation;
			preTransform.RotateAround(head.position, Vector3.up, rotation.x);
			preTransform.RotateAround(head.position, head.right, 0f - rotation.y);
			if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
			{
				preTransform.position += Vector3.up * (heightContainerPosition.y - initialHeight) * PlayerVRSetup.PlayerScale;
			}
			else
			{
				preTransform.position += Vector3.up * (heightContainerPosition.y - PlayerVRSetup.HeightContainer.localPosition.y) * PlayerVRSetup.PlayerScale;
			}
		}
		if (PlayerVRSetup.VRMode != PlayerVRSetup.VRSDK.Oculus)
		{
			SetPositions();
		}
		Vector3 vector2 = new Vector3(head.position.x, 0.1f, head.position.z);
		Vector3 vector3 = vector2 - ghost.position;
		ghost.rotation = Quaternion.identity;
		ghost.linearVelocity = vector3 * 100f;
		if (PlayerVRSetup.VREnabled && vector3.sqrMagnitude > 0.075f)
		{
			ghost.linearVelocity = Vector3.zero;
			ghost.position = vector2;
		}
		body.position = new Vector3(ghost.transform.position.x, 0.1f, ghost.transform.position.z);
		body.rotation = Quaternion.identity;
		if (!Application.isEditor && PlayerVRSetup.VREnabled && IsCursorLocked && WindowManager.IsActive())
		{
			WindowManager.RecenterCursor();
		}
		mouseRotation = Vector2.zero;
	}

	private void SetPositions()
	{
		if (newScale != Vector3.zero)
		{
			base.transform.localScale = newScale;
			if (!PlayerVRSetup.VREnabled)
			{
				PlayerVRSetup.PlayerCamera.fieldOfView = ((newScale.y * 1.25f > 0.7f) ? 60f : Utils.Remap(newScale.y * 1.25f, 0.8f, 0.2f, 60f, 70f));
			}
			if (Time.timeSinceLevelLoad > 2f)
			{
				MainMenu.UpdateHeight();
			}
		}
		rotationTransform.RotateAround(head.position, Vector3.up, rotation.x);
		rotationTransform.RotateAround(head.position, head.right, 0f - rotation.y);
		if (!PlayerVRSetup.VREnabled && Vector3.Dot(rotationTransform.up, Vector3.up) < 0.02f)
		{
			rotationTransform.RotateAround(head.position, head.right, rotation.y);
		}
		if (teleportOffset != Vector3.zero)
		{
			rigidbody.position += teleportOffset;
		}
		Vector3 localPosition = PlayerVRSetup.HeightContainer.localPosition;
		localPosition.y = heightContainerPosition.y;
		PlayerVRSetup.HeightContainer.localPosition = localPosition;
	}

	private void CheckHeight()
	{
		Vector3 up = Vector3.up;
		if (snapHeight)
		{
			heightVelocity = 0f;
			up *= heightDirection;
		}
		else
		{
			if (Settings.InstantaneousAcceleration)
			{
				heightVelocity = Mathf.Clamp(heightDirection, -1f, 1f) * maxSpeed;
				heightJerk = 1f;
			}
			else
			{
				heightVelocity = Mathf.Lerp(heightVelocity, Mathf.Clamp(heightDirection, -1f, 1f) * maxSpeed, acceleration * Time.deltaTime);
				if (Mathf.Abs(heightVelocity) < 0.0001f)
				{
					heightVelocity = 0f;
				}
				heightJerk = ((heightDirection != 0f) ? Mathf.Min(heightJerk * (1f + 1.1999999f / (1f / Time.deltaTime)), 5f) : 1f);
			}
			if (heightVelocity != 0f && (Input.GetKey(KeyCode.LeftAlt) || Input.GetMouseButton(2)))
			{
				heightVelocity *= (Settings.InstantaneousAcceleration ? 0.01f : 0.1f);
				heightJerk = 1f;
			}
			up *= heightVelocity * heightJerk;
		}
		Vector3 position = headCollider.transform.position;
		Vector3 vector = position + up;
		float num = headCollider.radius * headCollider.transform.lossyScale.y;
		float num2 = num;
		if (ScaleTarget != 0f)
		{
			Vector3 localScale = base.transform.localScale;
			base.transform.localScale = Vector3.one * ScaleTarget;
			num2 = headCollider.radius * headCollider.transform.lossyScale.y;
			vector = headCollider.transform.position;
			base.transform.localScale = localScale;
		}
		if (PlayerVRSetup.VREnabled)
		{
			num2 *= 1.01f;
		}
		bool flag = false;
		if (ScaleTarget != 0f || snapHeight)
		{
			int num3 = Mathf.CeilToInt(Mathf.Abs(position.y - vector.y) / Mathf.Min(num, num2));
			for (int i = 0; i <= num3; i++)
			{
				float t = (float)i / (float)num3;
				if (Physics.CheckSphere(Vector3.Lerp(position, vector, t), Mathf.Lerp(num, num2, t), heightColliderMask))
				{
					flag = true;
					break;
				}
			}
		}
		if (flag || Physics.CheckSphere(vector, num2, heightColliderMask))
		{
			heightVelocity = 0f;
			heightJerk = 1f;
			if (flag && ScaleTarget != 0f)
			{
				ScaleTarget = 0f;
				SettingsMenu.ShouldAbortScale = true;
			}
		}
		else if (up != Vector3.zero)
		{
			vector = PlayerVRSetup.HeightContainer.position + up;
			heightContainerPosition.y = PlayerVRSetup.HeightContainer.parent.InverseTransformPoint(vector).y;
		}
		if (heightContainerPosition.y < heightMin && LevelManager.TempCustomLevel.hasFloorLimit)
		{
			heightContainerPosition.y = heightMin;
		}
		snapHeight = false;
	}

	public static void ResetHeightAndScale()
	{
		PlayerController component = Rigidbody.GetComponent<PlayerController>();
		component.heightVelocity = 0f;
		component.heightContainerPosition.y = initialHeight;
		component.transform.localScale = Vector3.one * 0.8f;
		PlayerVRSetup.PlayerScale = 0.8f;
		if (!PlayerVRSetup.VREnabled)
		{
			PlayerVRSetup.PlayerCamera.fieldOfView = 60f;
		}
	}

	public static void SetLockedCursor(bool locked, bool temp = false, bool autoLocking = false)
	{
		if (isQuitting)
		{
			return;
		}
		if (autoLocking)
		{
			if (locked)
			{
				autoLocked = !isCursorLocked;
			}
			else
			{
				locked = !autoLocked;
				autoLocked = false;
			}
		}
		else
		{
			autoLocked = false;
		}
		if (temp)
		{
			isCursorTempLocked = locked;
		}
		else
		{
			isCursorLocked = locked;
		}
		if (IsCursorLocked)
		{
			WindowManager.SendMouseUp();
		}
		Cursor.visible = !IsCursorLocked;
		Cursor.lockState = (IsCursorLocked ? CursorLockMode.Locked : CursorLockMode.None);
	}

	private void OnDestroy()
	{
		LevelSerializer.SavePlayerPosition();
	}

	private void OnApplicationQuit()
	{
		isQuitting = true;
		Cursor.visible = true;
		Cursor.lockState = CursorLockMode.None;
	}
}
