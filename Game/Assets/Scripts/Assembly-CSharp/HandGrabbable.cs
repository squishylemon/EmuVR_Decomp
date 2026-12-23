using System;
using System.Collections;
using System.Collections.Generic;
using Mirror;
using UnityEngine;

public class HandGrabbable : MonoBehaviour
{
	[SerializeField]
	protected bool allowOffhandGrab = true;

	[SerializeField]
	protected bool snapPosition;

	[SerializeField]
	protected bool snapOrientation;

	[SerializeField]
	protected Transform snapOffset;

	[SerializeField]
	protected Collider[] grabPoints;

	protected List<Collider> ignoredColliders = new List<Collider>();

	protected List<Collider> ignoredOtherHandObjectColliders = new List<Collider>();

	protected Selectable selectable;

	protected Rigidbody rigidBody;

	protected Collider grabbedCollider;

	protected HandGrabber grabbedBy;

	protected List<HandGrabber> hoveredBy = new List<HandGrabber>();

	protected static List<Collider> colliders = new List<Collider>();

	public bool AllowOffhandGrab
	{
		get
		{
			return allowOffhandGrab;
		}
	}

	public bool IsGrabbed
	{
		get
		{
			return grabbedBy != null;
		}
	}

	public bool IsHovered
	{
		get
		{
			return hoveredBy.Count > 0;
		}
	}

	public bool SnapPosition
	{
		get
		{
			return snapPosition;
		}
	}

	public bool SnapOrientation
	{
		get
		{
			return snapOrientation;
		}
	}

	public Transform SnapOffset
	{
		get
		{
			return snapOffset;
		}
	}

	public HandGrabber GrabbedBy
	{
		get
		{
			return grabbedBy;
		}
	}

	public Transform GrabbedTransform
	{
		get
		{
			return grabbedCollider.transform;
		}
	}

	public Rigidbody GrabbedRigidbody
	{
		get
		{
			return grabbedCollider.attachedRigidbody;
		}
	}

	public Collider[] GrabPoints
	{
		get
		{
			return grabPoints;
		}
	}

	public Selectable Selectable
	{
		get
		{
			return selectable;
		}
		set
		{
			selectable = value;
		}
	}

	public event EventHandler OnGrabbed;

	public event EventHandler OnReleased;

	public virtual void GrabBegin(HandGrabber hand, Collider grabPoint)
	{
		grabbedBy = hand;
		grabbedCollider = grabPoint;
		rigidBody.useGravity = false;
		rigidBody.collisionDetectionMode = CollisionDetectionMode.ContinuousSpeculative;
		if (!Settings.AltHandPhysics)
		{
			rigidBody.isKinematic = true;
		}
		IgnoreHandCollision(true);
		Socket.OnGrabbedMessage(rigidBody.gameObject, GrabbedBy.HandType);
		EventHandler eventHandler = OnGrabbed;
		if (eventHandler != null)
		{
			eventHandler(this, null);
		}
		FingerGesture[] componentsInChildren = GetComponentsInChildren<FingerGesture>();
		foreach (FingerGesture fingerGesture in componentsInChildren)
		{
			if (fingerGesture.highlightObject != null)
			{
				SelectableManager.RemoveSocket(fingerGesture.highlightObject);
			}
		}
	}

	public virtual void GrabEnd(Vector3 linearVelocity, Vector3 angularVelocity)
	{
		if (NetworkServer.active)
		{
			if (!Settings.AltHandPhysics)
			{
				rigidBody.isKinematic = false;
			}
			if (!rigidBody.GetComponent<Selectable>().zeroGravity)
			{
				rigidBody.useGravity = true;
			}
			DelayedDiscreteCollision.Add(rigidBody);
		}
		rigidBody.linearVelocity = linearVelocity;
		rigidBody.angularVelocity = angularVelocity;
		IgnoreHandCollision(false);
		if (!grabbedBy.IsOffhanding)
		{
			Socket.OnReleasedMessage(rigidBody.gameObject, GrabbedBy.HandType);
			EventHandler eventHandler = OnReleased;
			if (eventHandler != null)
			{
				eventHandler(this, null);
			}
		}
		grabbedBy = null;
		grabbedCollider = null;
	}

	public virtual void HoverBegin(HandGrabber hand)
	{
		if (!hoveredBy.Contains(hand))
		{
			hoveredBy.Add(hand);
			if (base.gameObject.GetComponentInChildren<Renderer>() != null)
			{
				SelectableManager.AddHovered(base.gameObject);
			}
		}
	}

	public virtual void HoverEnd(HandGrabber hand)
	{
		if (hoveredBy.Contains(hand))
		{
			hoveredBy.Remove(hand);
		}
		if (!IsHovered)
		{
			SelectableManager.RemoveHovered(base.gameObject);
		}
	}

	public void IgnoreHandCollision(bool ignore)
	{
		if (Settings.AltHandPhysics)
		{
			return;
		}
		if (ignore)
		{
			IgnoreHandCollision(false);
			Collider[] componentsInChildren = rigidBody.GetComponentsInChildren<Collider>(true);
			foreach (Collider collider in componentsInChildren)
			{
				if (collider.isTrigger)
				{
					continue;
				}
				Collider[] handColliders = HandController.HandColliders;
				foreach (Collider collider2 in handColliders)
				{
					Physics.IgnoreCollision(collider, collider2);
				}
				if (GrabbedBy.OtherHandGrabber.GrabbedObject != null)
				{
					handColliders = GrabbedBy.OtherHandGrabber.GrabbedObject.GetComponentsInChildren<Collider>();
					foreach (Collider collider3 in handColliders)
					{
						if (!collider3.isTrigger)
						{
							Physics.IgnoreCollision(collider, collider3);
							ignoredOtherHandObjectColliders.Add(collider3);
						}
					}
				}
				ignoredColliders.Add(collider);
			}
			return;
		}
		foreach (Collider ignoredCollider in ignoredColliders)
		{
			if (!(ignoredCollider != null))
			{
				continue;
			}
			Collider[] componentsInChildren = HandController.HandColliders;
			foreach (Collider collider4 in componentsInChildren)
			{
				Physics.IgnoreCollision(ignoredCollider, collider4, false);
			}
			foreach (Collider ignoredOtherHandObjectCollider in ignoredOtherHandObjectColliders)
			{
				if (ignoredOtherHandObjectCollider != null)
				{
					Physics.IgnoreCollision(ignoredCollider, ignoredOtherHandObjectCollider, false);
				}
			}
		}
		ignoredColliders.Clear();
		ignoredOtherHandObjectColliders.Clear();
	}

	private void Awake()
	{
		rigidBody = GetComponent<Rigidbody>();
		if (grabPoints != null && grabPoints.Length != 0)
		{
			return;
		}
		Collider collider = null;
		GetComponentsInChildren(colliders);
		foreach (Collider collider2 in colliders)
		{
			if ((((object)collider2 != null) ? collider2.attachedRigidbody : null) != null && collider2.attachedRigidbody.GetComponent<FingerGesture>() == null && collider2.attachedRigidbody.GetComponent<Socket>() == null)
			{
				collider = collider2;
				break;
			}
		}
		if ((bool)collider)
		{
			grabPoints = new Collider[1] { collider };
		}
		else
		{
			UnityEngine.Object.Destroy(this);
		}
	}

	protected virtual void Start()
	{
		rigidBody.maxAngularVelocity = float.MaxValue;
	}

	public IEnumerator StartTeleportModeCollision()
	{
		CollisionDetectionMode collisionDetectionMode = rigidBody.collisionDetectionMode;
		rigidBody.collisionDetectionMode = CollisionDetectionMode.Discrete;
		for (int i = 0; i < 3; i++)
		{
			yield return new WaitForEndOfFrame();
		}
		rigidBody.collisionDetectionMode = collisionDetectionMode;
	}

	private void OnDestroy()
	{
		if (grabbedBy != null)
		{
			grabbedBy.ForceGrabEnd(this);
		}
		if (PlayerVRSetup.VREnabled)
		{
			HandGrabber.ClearGrabCandidate(this);
		}
	}
}
