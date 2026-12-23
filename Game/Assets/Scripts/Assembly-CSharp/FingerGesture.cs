using System;
using Obi;
using UnityEngine;

public class FingerGesture : MonoBehaviour
{
	public enum Direction
	{
		left = 0,
		right = 1,
		up = 2,
		down = 3,
		forward = 4,
		back = 5
	}

	private const float TRIGGER_COOLDOWN = 0.3f;

	public bool twoWayMode;

	public float triggerDistance = 0.03f;

	public Direction direction = Direction.forward;

	public GestureActionType actionType;

	public GameObject highlightObject;

	public string messageString;

	public float messageFloat;

	private Collider finger;

	private Vector3 startFingerPosition = Vector3.zero;

	private bool canTrigger = true;

	private float lastTriggerTime = -0.3f;

	private float lastDistance;

	private float forwardOnlyDistance;

	private float forwardTotalDistance;

	private float backOnlyDistance;

	private float backTotalDistance;

	private bool messageIsAlive = true;

	private Vector3[] directions = new Vector3[6]
	{
		Vector3.left,
		Vector3.right,
		Vector3.up,
		Vector3.down,
		Vector3.back,
		Vector3.forward
	};

	public Vector3 DirectionVector
	{
		get
		{
			return Vector3.Reflect(directions[(int)direction], Vector3.forward);
		}
	}

	private void Start()
	{
		Rigidbody component = GetComponent<Rigidbody>();
		if (component != null)
		{
			UnityEngine.Object.DestroyImmediate(GetComponent<ObiRigidbody>());
			UnityEngine.Object.DestroyImmediate(GetComponent<ObiCollider>());
			UnityEngine.Object.DestroyImmediate(component);
		}
		component = base.gameObject.AddComponent<Rigidbody>();
		component.isKinematic = true;
		Collider component2 = GetComponent<Collider>();
		if (component2 != null)
		{
			component2.isTrigger = true;
			Transform transform;
			if ((bool)GetComponent<Renderer>())
			{
				transform = new GameObject("finger_gesture_collider").transform;
				transform.parent = base.transform;
				transform.localPosition = Vector3.zero;
				transform.localRotation = Quaternion.identity;
				transform.localScale = Vector3.one;
				Utils.CopyComponent(component2, transform.gameObject);
				UnityEngine.Object.Destroy(component2);
			}
			else
			{
				transform = base.transform;
			}
			transform.gameObject.layer = LayerDatabase.Instance.FingerListener;
		}
		if (component2 == null || component == null)
		{
			throw new Exception("FingerGesture needs a kinematic Rigidbody and a trigger Collider!");
		}
		if (highlightObject == null && (bool)GetComponentInChildren<Renderer>())
		{
			highlightObject = base.gameObject;
		}
	}

	private void Update()
	{
		if ((bool)finger && !finger.enabled)
		{
			OnTriggerExit(null);
		}
		if (!canTrigger || !finger || !(Time.time - lastTriggerTime > 0.3f))
		{
			return;
		}
		Vector3 vector = startFingerPosition - base.transform.InverseTransformPoint(finger.transform.position);
		float z = (Quaternion.LookRotation(directions[(int)direction]) * vector).z;
		float num = z - lastDistance;
		lastDistance = z;
		forwardTotalDistance += num;
		backTotalDistance += num;
		if (num > 0f)
		{
			forwardOnlyDistance += num;
		}
		else if (num < 0f)
		{
			backOnlyDistance += num;
		}
		if (backOnlyDistance <= (0f - triggerDistance) / 3f)
		{
			forwardTotalDistance = 0f;
			backOnlyDistance = 0f;
		}
		else if (forwardOnlyDistance >= triggerDistance / 3f)
		{
			backTotalDistance = 0f;
			forwardOnlyDistance = 0f;
		}
		if (forwardTotalDistance >= triggerDistance)
		{
			if (SendMessage(true))
			{
				canTrigger = false;
				lastTriggerTime = Time.time;
			}
		}
		else if (twoWayMode && backTotalDistance <= 0f - triggerDistance && SendMessage(false))
		{
			canTrigger = false;
			lastTriggerTime = Time.time;
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (!(finger != null) && other.gameObject.layer == LayerDatabase.Instance.Finger)
		{
			canTrigger = true;
			finger = other;
			startFingerPosition = base.transform.InverseTransformPoint(finger.transform.position);
			lastDistance = 0f;
			forwardOnlyDistance = 0f;
			forwardTotalDistance = 0f;
			backOnlyDistance = 0f;
			backTotalDistance = 0f;
			if (highlightObject != null)
			{
				SelectableManager.AddSocket(highlightObject);
			}
		}
	}

	private void OnTriggerExit(Collider other)
	{
		finger = null;
		canTrigger = false;
		if (highlightObject != null)
		{
			SelectableManager.RemoveSocket(highlightObject);
		}
	}

	private bool SendMessage(bool forward)
	{
		FingerGestureMessage fingerGestureMessage = new FingerGestureMessage
		{
			fingerGesture = this,
			actionType = actionType,
			forward = forward,
			stringValue = messageString,
			floatValue = messageFloat,
			success = true
		};
		messageIsAlive = true;
		SendMessageUpwards("OnGestureMessage", fingerGestureMessage, SendMessageOptions.DontRequireReceiver);
		return fingerGestureMessage.success;
	}

	public bool CheckMessage()
	{
		bool result = messageIsAlive;
		messageIsAlive = false;
		return result;
	}
}
