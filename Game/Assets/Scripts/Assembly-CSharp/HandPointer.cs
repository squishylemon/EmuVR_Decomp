using System;
using EmuVR.InputManager;
using UnityEngine;

public class HandPointer : MonoBehaviour
{
	public static HandPointer[] handPointers = new HandPointer[2];

	public static HandPointer LastTriggeredHand;

	public static HandPointer LastPointingHand;

	public static GameObject PointerSelected;

	public static GameObject PointingHand;

	public LineRenderer lineRenderer;

	public LineRenderer lineRendererUI;

	[SerializeField]
	private LineRenderer cursor;

	[SerializeField]
	[SingleLayer]
	private int raycastMask;

	[SerializeField]
	private LayerMask collisionMask;

	[NonSerialized]
	public HandType handType;

	[NonSerialized]
	public bool raycasting;

	[NonSerialized]
	public HandGrabber handGrabber;

	private RaycastHit hitInfo;

	private HandPointer otherHandPointer;

	private bool pointerTrigger;

	private float pointerPressedTime;

	private float grabPressedTime;

	public bool IsPointing
	{
		get
		{
			if (!raycasting)
			{
				return pointerTrigger;
			}
			return true;
		}
	}

	public static bool LeftIsPointing
	{
		get
		{
			if (handPointers[0] != null)
			{
				return handPointers[0].IsPointing;
			}
			return false;
		}
	}

	public static bool RightIsPointing
	{
		get
		{
			if (handPointers[1] != null)
			{
				return handPointers[1].IsPointing;
			}
			return false;
		}
	}

	private void Awake()
	{
		handType = GetComponentInParent<HandController>().HandType;
		handPointers[(int)handType] = this;
		handGrabber = GetComponentInParent<HandGrabber>();
		lineRendererUI.enabled = false;
		cursor.enabled = false;
		if (handType == HandType.Right)
		{
			LastTriggeredHand = this;
			LastPointingHand = this;
		}
	}

	private void Start()
	{
		otherHandPointer = handPointers[(handType == HandType.Left) ? 1u : 0u];
	}

	private void Update()
	{
		bool flag = false;
		if (ActiveInputManager.IsHandActive && handGrabber.GrabbedObject == null && !handGrabber.IsHoveringObject)
		{
			flag = Physics.Raycast(lineRendererUI.transform.position, lineRendererUI.transform.TransformDirection(Vector3.forward), out hitInfo, 10f, collisionMask) && hitInfo.collider.gameObject.layer == raycastMask;
		}
		if (flag)
		{
			float num = hitInfo.distance / base.transform.lossyScale.z;
			lineRendererUI.transform.localScale = new Vector3(1f, 1f, num - 0.025f);
			cursor.transform.localPosition = new Vector3(0f, 0f, num + lineRendererUI.transform.localPosition.z);
			if ((raycasting != flag || GetMenuOKDown() || GetGrabObjectDown()) && (!otherHandPointer.raycasting || !otherHandPointer.GetMenuOK()))
			{
				LastTriggeredHand = this;
				if (!lineRendererUI.enabled)
				{
					lineRendererUI.enabled = true;
				}
			}
			if (LastTriggeredHand != this && lineRendererUI.enabled)
			{
				lineRendererUI.enabled = false;
			}
			if (!cursor.enabled)
			{
				cursor.enabled = true;
			}
			raycasting = flag;
		}
		else if (raycasting != flag && (!GetMenuOK() || GetGrabObject()))
		{
			if (otherHandPointer.raycasting)
			{
				LastTriggeredHand = otherHandPointer;
				if (!otherHandPointer.lineRendererUI.enabled)
				{
					otherHandPointer.lineRendererUI.enabled = true;
				}
			}
			if (lineRendererUI.enabled)
			{
				lineRendererUI.enabled = false;
			}
			if (cursor.enabled)
			{
				cursor.enabled = false;
			}
			raycasting = flag;
		}
		if (GetGrabObject())
		{
			grabPressedTime += Time.deltaTime;
		}
		else
		{
			grabPressedTime = 0f;
		}
		bool flag2 = GetPointerModifier() && grabPressedTime < 0.03f && handGrabber.GrabbedObject == null && !handGrabber.IsHoveringObject && GameSystem.ControlledSystem == null;
		if (flag2)
		{
			pointerPressedTime += Time.deltaTime;
		}
		else
		{
			pointerPressedTime = 0f;
		}
		if (pointerPressedTime < 0.08f)
		{
			flag2 = false;
		}
		if (pointerTrigger != flag2)
		{
			if (otherHandPointer.GetPointerModifier())
			{
				flag2 = false;
			}
			if (pointerTrigger != flag2)
			{
				if (!flag2 && PointerSelected != null)
				{
					PointerSelected = null;
					SelectableManager.SelectedObject = null;
				}
				if (flag2)
				{
					LastPointingHand = this;
				}
				pointerTrigger = flag2;
			}
		}
		if (pointerTrigger && handGrabber.GrabbedObject == null && !handGrabber.IsHoveringObject && Physics.Raycast(lineRenderer.transform.position, lineRenderer.transform.TransformDirection(Vector3.forward), out hitInfo, 20f, collisionMask))
		{
			float num2 = hitInfo.distance / base.transform.lossyScale.z;
			lineRenderer.transform.localScale = new Vector3(1f, 1f, num2 - 0.025f);
			pointerTrigger = !raycasting;
			GameObject gameObject = null;
			Selectable componentInParent;
			if (!raycasting && (bool)hitInfo.collider.attachedRigidbody && (object)(componentInParent = hitInfo.transform.GetComponentInParent<Selectable>()) != null && componentInParent.grabbableDistance * 3f > hitInfo.distance)
			{
				gameObject = componentInParent.gameObject;
			}
			if (SelectableManager.SelectedObject != gameObject)
			{
				PointerSelected = gameObject;
				SelectableManager.SelectedObject = gameObject;
			}
		}
		if (lineRenderer.enabled != pointerTrigger)
		{
			lineRenderer.enabled = pointerTrigger;
			if (pointerTrigger)
			{
				PointingHand = base.gameObject;
			}
			else if (PointingHand == base.gameObject)
			{
				PointingHand = null;
			}
		}
	}

	public bool GetPointerModifier()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButton(Button.HandPointerLeft);
		}
		return InputManager.GetButton(Button.HandPointerRight);
	}

	public bool GetMenuOKDown()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButtonDown(Button.MenuOKLeft);
		}
		return InputManager.GetButtonDown(Button.MenuOKRight);
	}

	public bool GetMenuOK()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButton(Button.MenuOKLeft);
		}
		return InputManager.GetButton(Button.MenuOKRight);
	}

	public bool GetMenuOKUp()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButtonUp(Button.MenuOKLeft);
		}
		return InputManager.GetButtonUp(Button.MenuOKRight);
	}

	public bool GetGrabObjectDown()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButtonDown(Button.GrabObjectLeft);
		}
		return InputManager.GetButtonDown(Button.GrabObjectRight);
	}

	public bool GetGrabObject()
	{
		if (handType == HandType.Left)
		{
			return InputManager.GetButton(Button.GrabObjectLeft);
		}
		return InputManager.GetButton(Button.GrabObjectRight);
	}

	public static bool GetPointingHandGrabDown()
	{
		if (LastTriggeredHand != null && LastTriggeredHand.raycasting)
		{
			return LastTriggeredHand.GetGrabObjectDown();
		}
		return false;
	}
}
