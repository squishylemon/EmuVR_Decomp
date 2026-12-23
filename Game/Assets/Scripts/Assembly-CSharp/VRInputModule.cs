using System;
using System.Collections.Generic;
using EmuVR.InputManager;
using UnityEngine;
using UnityEngine.EventSystems;

public class VRInputModule : PointerInputModule
{
	[Obsolete("Mode is no longer needed on input module as it handles both mouse and keyboard simultaneously.", false)]
	public enum InputMode
	{
		Mouse = 0,
		Buttons = 1
	}

	public static GameObject Selected;

	private Transform m_rayTransform;

	public OVRInput.Button joyPadClickButton = OVRInput.Button.One;

	public KeyCode gazeClickKey = KeyCode.Space;

	[Header("Physics")]
	public bool performSphereCastForGazepointer;

	public bool matchNormalOnPhysicsColliders;

	[Header("Gamepad Stick Scroll")]
	public bool useRightStickScroll = true;

	public float rightStickDeadZone = 0.15f;

	[Header("Touchpad Swipe Scroll")]
	public bool useSwipeScroll = true;

	public float swipeDragThreshold = 2f;

	public float swipeDragScale = 1f;

	public bool InvertSwipeXAxis;

	[NonSerialized]
	public VRRaycaster activeGraphicRaycaster;

	[Header("Dragging")]
	[Tooltip("Minimum pointer movement in degrees to start dragging")]
	public float angleDragThreshold = 1f;

	private float m_NextAction;

	private Vector2 m_LastMousePosition;

	private Vector2 m_MousePosition;

	[Header("Standalone Input Module")]
	[SerializeField]
	private string m_HorizontalAxis = "Horizontal";

	[SerializeField]
	private string m_VerticalAxis = "Vertical";

	[SerializeField]
	private float m_InputActionsPerSecond = 10f;

	[SerializeField]
	private bool m_AllowActivationOnMobileDevice;

	protected Dictionary<int, OVRPointerEventData> m_VRRayPointerData = new Dictionary<int, OVRPointerEventData>();

	private readonly MouseState m_MouseState = new MouseState();

	private Transform RayTransform
	{
		get
		{
			if (m_rayTransform == null)
			{
				m_rayTransform = PlayerVRSetup.PlayerCamera.transform;
			}
			return m_rayTransform;
		}
		set
		{
			if (m_rayTransform != value)
			{
				m_rayTransform = value;
			}
		}
	}

	[Obsolete("Mode is no longer needed on input module as it handles both mouse and keyboard simultaneously.", false)]
	public InputMode inputMode
	{
		get
		{
			return InputMode.Mouse;
		}
	}

	public bool allowActivationOnMobileDevice
	{
		get
		{
			return m_AllowActivationOnMobileDevice;
		}
		set
		{
			m_AllowActivationOnMobileDevice = value;
		}
	}

	public float inputActionsPerSecond
	{
		get
		{
			return m_InputActionsPerSecond;
		}
		set
		{
			m_InputActionsPerSecond = value;
		}
	}

	public string horizontalAxis
	{
		get
		{
			return m_HorizontalAxis;
		}
		set
		{
			m_HorizontalAxis = value;
		}
	}

	public string verticalAxis
	{
		get
		{
			return m_VerticalAxis;
		}
		set
		{
			m_VerticalAxis = value;
		}
	}

	protected VRInputModule()
	{
	}

	public override void UpdateModule()
	{
		m_LastMousePosition = m_MousePosition;
		m_MousePosition = Input.mousePosition;
	}

	public override bool IsModuleSupported()
	{
		if (!m_AllowActivationOnMobileDevice)
		{
			return Input.mousePresent;
		}
		return true;
	}

	public override bool ShouldActivateModule()
	{
		if (!base.ShouldActivateModule())
		{
			return false;
		}
		return !Mathf.Approximately(Input.GetAxisRaw(m_HorizontalAxis), 0f) | !Mathf.Approximately(Input.GetAxisRaw(m_VerticalAxis), 0f) | ((m_MousePosition - m_LastMousePosition).sqrMagnitude > 0f) | Input.GetMouseButtonDown(0);
	}

	public override void ActivateModule()
	{
		base.ActivateModule();
		m_MousePosition = Input.mousePosition;
		m_LastMousePosition = Input.mousePosition;
		GameObject gameObject = base.eventSystem.currentSelectedGameObject;
		if (gameObject == null)
		{
			gameObject = base.eventSystem.firstSelectedGameObject;
		}
		base.eventSystem.SetSelectedGameObject(gameObject, GetBaseEventData());
	}

	public override void DeactivateModule()
	{
		base.DeactivateModule();
		ClearSelection();
	}

	private bool AllowMoveEventProcessing(float time)
	{
		return Input.GetButtonDown(m_HorizontalAxis) | Input.GetButtonDown(m_VerticalAxis) | (time > m_NextAction);
	}

	private Vector2 GetRawMoveVector()
	{
		Vector2 zero = Vector2.zero;
		zero.x = Input.GetAxisRaw(m_HorizontalAxis);
		zero.y = Input.GetAxisRaw(m_VerticalAxis);
		if (Input.GetButtonDown(m_HorizontalAxis))
		{
			if (zero.x < 0f)
			{
				zero.x = -1f;
			}
			if (zero.x > 0f)
			{
				zero.x = 1f;
			}
		}
		if (Input.GetButtonDown(m_VerticalAxis))
		{
			if (zero.y < 0f)
			{
				zero.y = -1f;
			}
			if (zero.y > 0f)
			{
				zero.y = 1f;
			}
		}
		return zero;
	}

	private bool SendUpdateEventToSelectedObject()
	{
		if (base.eventSystem.currentSelectedGameObject == null)
		{
			return false;
		}
		BaseEventData baseEventData = GetBaseEventData();
		ExecuteEvents.Execute(base.eventSystem.currentSelectedGameObject, baseEventData, ExecuteEvents.updateSelectedHandler);
		return baseEventData.used;
	}

	private void ProcessMousePress(MouseButtonEventData data)
	{
		PointerEventData buttonData = data.buttonData;
		GameObject gameObject = buttonData.pointerCurrentRaycast.gameObject;
		if (data.PressedThisFrame())
		{
			buttonData.eligibleForClick = true;
			buttonData.delta = Vector2.zero;
			buttonData.dragging = false;
			buttonData.useDragThreshold = true;
			buttonData.pressPosition = buttonData.position;
			if (buttonData.IsVRPointer())
			{
				buttonData.SetSwipeStart(Input.mousePosition);
			}
			buttonData.pointerPressRaycast = buttonData.pointerCurrentRaycast;
			DeselectIfSelectionChanged(gameObject, buttonData);
			GameObject gameObject2 = ExecuteEvents.ExecuteHierarchy(gameObject, buttonData, ExecuteEvents.pointerDownHandler);
			if (gameObject2 == null)
			{
				gameObject2 = ExecuteEvents.GetEventHandler<IPointerClickHandler>(gameObject);
			}
			float unscaledTime = Time.unscaledTime;
			if (gameObject2 == buttonData.lastPress)
			{
				if (unscaledTime - buttonData.clickTime < 0.3f)
				{
					int clickCount = buttonData.clickCount + 1;
					buttonData.clickCount = clickCount;
				}
				else
				{
					buttonData.clickCount = 1;
				}
				buttonData.clickTime = unscaledTime;
			}
			else
			{
				buttonData.clickCount = 1;
			}
			buttonData.pointerPress = gameObject2;
			buttonData.rawPointerPress = gameObject;
			buttonData.clickTime = unscaledTime;
			buttonData.pointerDrag = ExecuteEvents.GetEventHandler<IDragHandler>(gameObject);
			if (buttonData.pointerDrag != null)
			{
				ExecuteEvents.Execute(buttonData.pointerDrag, buttonData, ExecuteEvents.initializePotentialDrag);
			}
		}
		if (data.ReleasedThisFrame())
		{
			ExecuteEvents.Execute(buttonData.pointerPress, buttonData, ExecuteEvents.pointerUpHandler);
			GameObject eventHandler = ExecuteEvents.GetEventHandler<IPointerClickHandler>(gameObject);
			if (buttonData.pointerPress == eventHandler && buttonData.eligibleForClick)
			{
				ExecuteEvents.Execute(buttonData.pointerPress, buttonData, ExecuteEvents.pointerClickHandler);
			}
			else if (buttonData.pointerDrag != null)
			{
				ExecuteEvents.ExecuteHierarchy(gameObject, buttonData, ExecuteEvents.dropHandler);
			}
			buttonData.eligibleForClick = false;
			buttonData.pointerPress = null;
			buttonData.rawPointerPress = null;
			if (buttonData.pointerDrag != null && buttonData.dragging)
			{
				ExecuteEvents.Execute(buttonData.pointerDrag, buttonData, ExecuteEvents.endDragHandler);
			}
			buttonData.dragging = false;
			buttonData.pointerDrag = null;
			if (gameObject != buttonData.pointerEnter)
			{
				HandlePointerExitAndEnter(buttonData, null);
				HandlePointerExitAndEnter(buttonData, gameObject);
			}
		}
	}

	protected override void ProcessMove(PointerEventData pointerEvent)
	{
		Selected = pointerEvent.pointerCurrentRaycast.gameObject;
		HandlePointerExitAndEnter(pointerEvent, Selected);
	}

	private void ProcessMouseEvent(MouseState mouseData)
	{
		bool pressed = mouseData.AnyPressesThisFrame();
		bool released = mouseData.AnyReleasesThisFrame();
		MouseButtonEventData eventData = mouseData.GetButtonState(PointerEventData.InputButton.Left).eventData;
		if (UseMouse(pressed, released, eventData.buttonData))
		{
			ProcessMousePress(eventData);
			ProcessMove(eventData.buttonData);
			ProcessDrag(eventData.buttonData);
			ProcessMousePress(mouseData.GetButtonState(PointerEventData.InputButton.Right).eventData);
			ProcessDrag(mouseData.GetButtonState(PointerEventData.InputButton.Right).eventData.buttonData);
			ProcessMousePress(mouseData.GetButtonState(PointerEventData.InputButton.Middle).eventData);
			ProcessDrag(mouseData.GetButtonState(PointerEventData.InputButton.Middle).eventData.buttonData);
			if (!Mathf.Approximately(eventData.buttonData.scrollDelta.sqrMagnitude, 0f))
			{
				ExecuteEvents.ExecuteHierarchy(ExecuteEvents.GetEventHandler<IScrollHandler>(eventData.buttonData.pointerCurrentRaycast.gameObject), eventData.buttonData, ExecuteEvents.scrollHandler);
			}
		}
	}

	public override void Process()
	{
	}

	public void LateUpdate()
	{
		ProcessMouseEvent(GetCanvasPointerData());
		ProcessMouseEvent(GetGazePointerData());
	}

	private static bool UseMouse(bool pressed, bool released, PointerEventData pointerData)
	{
		if ((pressed | released) || IsPointerMoving(pointerData) || pointerData.IsScrolling())
		{
			return true;
		}
		return false;
	}

	protected void CopyFromTo(OVRPointerEventData from, OVRPointerEventData to)
	{
		to.position = from.position;
		to.delta = from.delta;
		to.scrollDelta = from.scrollDelta;
		to.pointerCurrentRaycast = from.pointerCurrentRaycast;
		to.pointerEnter = from.pointerEnter;
		to.worldSpaceRay = from.worldSpaceRay;
	}

	protected new void CopyFromTo(PointerEventData from, PointerEventData to)
	{
		to.position = from.position;
		to.delta = from.delta;
		to.scrollDelta = from.scrollDelta;
		to.pointerCurrentRaycast = from.pointerCurrentRaycast;
		to.pointerEnter = from.pointerEnter;
	}

	protected bool GetPointerData(int id, out OVRPointerEventData data, bool create)
	{
		if (!m_VRRayPointerData.TryGetValue(id, out data) & create)
		{
			data = new OVRPointerEventData(base.eventSystem)
			{
				pointerId = id
			};
			m_VRRayPointerData.Add(id, data);
			return true;
		}
		return false;
	}

	protected new void ClearSelection()
	{
		BaseEventData baseEventData = GetBaseEventData();
		foreach (PointerEventData value in m_PointerData.Values)
		{
			HandlePointerExitAndEnter(value, null);
		}
		foreach (OVRPointerEventData value2 in m_VRRayPointerData.Values)
		{
			HandlePointerExitAndEnter(value2, null);
		}
		m_PointerData.Clear();
		base.eventSystem.SetSelectedGameObject(null, baseEventData);
	}

	private static Vector3 GetRectTransformNormal(RectTransform rectTransform)
	{
		Vector3[] array = new Vector3[4];
		rectTransform.GetWorldCorners(array);
		Vector3 lhs = array[3] - array[0];
		Vector3 rhs = array[1] - array[0];
		rectTransform.GetWorldCorners(array);
		return Vector3.Cross(lhs, rhs).normalized;
	}

	protected virtual MouseState GetGazePointerData()
	{
		OVRPointerEventData data;
		GetPointerData(-1, out data, true);
		data.Reset();
		data.worldSpaceRay = new Ray(RayTransform.position, RayTransform.forward);
		data.scrollDelta = GetExtraScrollDelta();
		if (ActiveInputManager.IsHandActive && (HandPointer.LastTriggeredHand.handGrabber.IsHoveringObject || (bool)HandPointer.LastTriggeredHand.handGrabber.GrabbedObject))
		{
			data.worldSpaceRay.origin = new Vector3(0f, 0f, -1000f);
			data.worldSpaceRay.direction = Vector3.down;
		}
		data.button = PointerEventData.InputButton.Left;
		data.useDragThreshold = true;
		base.eventSystem.RaycastAll(data, m_RaycastResultCache);
		RaycastResult raycastResult = (data.pointerCurrentRaycast = BaseInputModule.FindFirstRaycast(m_RaycastResultCache));
		m_RaycastResultCache.Clear();
		VRRaycaster vRRaycaster = raycastResult.module as VRRaycaster;
		if ((bool)vRRaycaster)
		{
			data.position = vRRaycaster.GetScreenPosition(raycastResult);
		}
		OVRPointerEventData data2;
		GetPointerData(-2, out data2, true);
		CopyFromTo(data, data2);
		data2.button = PointerEventData.InputButton.Right;
		OVRPointerEventData data3;
		GetPointerData(-3, out data3, true);
		CopyFromTo(data, data3);
		data3.button = PointerEventData.InputButton.Middle;
		m_MouseState.SetButtonState(PointerEventData.InputButton.Left, GetGazeButtonState(), data);
		m_MouseState.SetButtonState(PointerEventData.InputButton.Right, PointerEventData.FramePressState.NotChanged, data2);
		m_MouseState.SetButtonState(PointerEventData.InputButton.Middle, PointerEventData.FramePressState.NotChanged, data3);
		return m_MouseState;
	}

	protected MouseState GetCanvasPointerData()
	{
		PointerEventData data;
		GetPointerData(-1, out data, true);
		data.Reset();
		data.position = Vector2.zero;
		data.scrollDelta = Input.mouseScrollDelta;
		data.button = PointerEventData.InputButton.Left;
		if ((bool)activeGraphicRaycaster)
		{
			RaycastResult raycastResult = (data.pointerCurrentRaycast = BaseInputModule.FindFirstRaycast(m_RaycastResultCache));
			m_RaycastResultCache.Clear();
			VRRaycaster vRRaycaster = raycastResult.module as VRRaycaster;
			if ((bool)vRRaycaster)
			{
				Vector2 screenPosition = vRRaycaster.GetScreenPosition(raycastResult);
				data.delta = screenPosition - data.position;
				data.position = screenPosition;
			}
		}
		PointerEventData data2;
		GetPointerData(-2, out data2, true);
		CopyFromTo(data, data2);
		data2.button = PointerEventData.InputButton.Right;
		PointerEventData data3;
		GetPointerData(-3, out data3, true);
		CopyFromTo(data, data3);
		data3.button = PointerEventData.InputButton.Middle;
		m_MouseState.SetButtonState(PointerEventData.InputButton.Left, StateForMouseButton(0), data);
		m_MouseState.SetButtonState(PointerEventData.InputButton.Right, StateForMouseButton(1), data2);
		m_MouseState.SetButtonState(PointerEventData.InputButton.Middle, StateForMouseButton(2), data3);
		return m_MouseState;
	}

	private bool ShouldStartDrag(PointerEventData pointerEvent)
	{
		if (!pointerEvent.useDragThreshold)
		{
			return true;
		}
		if (!pointerEvent.IsVRPointer())
		{
			return (pointerEvent.pressPosition - pointerEvent.position).sqrMagnitude >= (float)(base.eventSystem.pixelDragThreshold * base.eventSystem.pixelDragThreshold);
		}
		Vector3 position = pointerEvent.pressEventCamera.transform.position;
		Vector3 normalized = (pointerEvent.pointerPressRaycast.worldPosition - position).normalized;
		Vector3 normalized2 = (pointerEvent.pointerCurrentRaycast.worldPosition - position).normalized;
		return Vector3.Dot(normalized, normalized2) < Mathf.Cos((float)Math.PI / 180f * angleDragThreshold);
	}

	private static bool IsPointerMoving(PointerEventData pointerEvent)
	{
		if (pointerEvent.IsVRPointer())
		{
			return true;
		}
		return pointerEvent.IsPointerMoving();
	}

	protected Vector2 SwipeAdjustedPosition(Vector2 originalPosition, PointerEventData pointerEvent)
	{
		return originalPosition;
	}

	protected override void ProcessDrag(PointerEventData pointerEvent)
	{
		Vector2 position = pointerEvent.position;
		bool flag = IsPointerMoving(pointerEvent);
		if (flag && pointerEvent.pointerDrag != null && !pointerEvent.dragging && ShouldStartDrag(pointerEvent))
		{
			if (pointerEvent.IsVRPointer())
			{
				pointerEvent.position = SwipeAdjustedPosition(position, pointerEvent);
			}
			ExecuteEvents.Execute(pointerEvent.pointerDrag, pointerEvent, ExecuteEvents.beginDragHandler);
			pointerEvent.dragging = true;
		}
		if ((pointerEvent.dragging & flag) && pointerEvent.pointerDrag != null)
		{
			if (pointerEvent.IsVRPointer())
			{
				pointerEvent.position = SwipeAdjustedPosition(position, pointerEvent);
			}
			if (pointerEvent.pointerPress != pointerEvent.pointerDrag)
			{
				ExecuteEvents.Execute(pointerEvent.pointerPress, pointerEvent, ExecuteEvents.pointerUpHandler);
				pointerEvent.eligibleForClick = false;
				pointerEvent.pointerPress = null;
				pointerEvent.rawPointerPress = null;
			}
			ExecuteEvents.Execute(pointerEvent.pointerDrag, pointerEvent, ExecuteEvents.dragHandler);
		}
	}

	protected virtual PointerEventData.FramePressState GetGazeButtonState()
	{
		bool flag = InputManager.GetButtonDown(Button.MenuOK) || (PlayerVRSetup.VREnabled && HandPointer.LastTriggeredHand.GetMenuOKDown());
		bool flag2 = InputManager.GetButtonUp(Button.MenuOK) || (PlayerVRSetup.VREnabled && (InputManager.GetButtonUp(Button.MenuOKLeft) || InputManager.GetButtonUp(Button.MenuOKRight)));
		if ((flag && (bool)Selected && PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR && !SteamVRInput.TouchMode && (bool)Selected.GetComponentInParent<InventoryItem>() && InputManager.GetButtonDown(Button.MenuOKLeft) && InputManager.GetButtonDown(Button.GrabObjectLeft)) || (InputManager.GetButtonDown(Button.MenuOKRight) && InputManager.GetButtonDown(Button.GrabObjectRight)))
		{
			flag2 = true;
		}
		if (flag & flag2)
		{
			return PointerEventData.FramePressState.PressedAndReleased;
		}
		if (flag)
		{
			return PointerEventData.FramePressState.Pressed;
		}
		if (flag2)
		{
			return PointerEventData.FramePressState.Released;
		}
		return PointerEventData.FramePressState.NotChanged;
	}

	protected Vector2 GetExtraScrollDelta()
	{
		float num = 0.3f;
		float num2 = 0f;
		if ((bool)activeGraphicRaycaster && activeGraphicRaycaster.hitCount > 0)
		{
			if (Input.mousePosition.x >= 0f && Input.mousePosition.x <= (float)Screen.width && Input.mousePosition.y >= 0f && Input.mousePosition.y <= (float)Screen.height)
			{
				num2 += Input.GetAxis("Mouse ScrollWheel") * 10f;
			}
			if (PlayerVRSetup.VREnabled)
			{
				num2 += XInput.Get(XInput.Axis.RThumbstick).y;
			}
			else if (XInput.Get(XInput.Button.DpadUp))
			{
				num2 += num;
			}
			else if (XInput.Get(XInput.Button.DpadDown))
			{
				num2 += 0f - num;
			}
			else if (Input.GetKey(KeyCode.UpArrow))
			{
				num2 += num;
			}
			else if (Input.GetKey(KeyCode.DownArrow))
			{
				num2 -= num;
			}
			else if (Input.GetKey(KeyCode.PageUp))
			{
				num2 += num * 3f;
			}
			else if (Input.GetKey(KeyCode.PageDown))
			{
				num2 -= num * 3f;
			}
		}
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			if (HandPointer.handPointers[0].raycasting)
			{
				num2 += OVRInput.Get(OVRInput.RawAxis2D.LThumbstick).y;
			}
			if (HandPointer.handPointers[1].raycasting)
			{
				num2 += OVRInput.Get(OVRInput.RawAxis2D.RThumbstick).y;
			}
		}
		else if (SteamVRInput.TouchMode)
		{
			if (HandPointer.handPointers[0].raycasting)
			{
				num2 += SteamVRInput.GetAnalog(HandType.Left).y;
			}
			if (HandPointer.handPointers[1].raycasting)
			{
				num2 += SteamVRInput.GetAnalog(HandType.Right).y;
			}
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			if (HandPointer.handPointers[0].raycasting)
			{
				num2 += SteamVRInput.GetViveTouchpadAxis(HandType.Left).y * 0.5f;
			}
			if (HandPointer.handPointers[1].raycasting)
			{
				num2 += SteamVRInput.GetViveTouchpadAxis(HandType.Right).y * 0.5f;
			}
		}
		return new Vector2(0f, num2);
	}

	private void Update()
	{
		if (ActiveInputManager.IsHandActive)
		{
			RayTransform = HandPointer.LastTriggeredHand.lineRendererUI.transform;
		}
		else
		{
			RayTransform = PlayerVRSetup.PlayerCamera.transform;
		}
	}
}
