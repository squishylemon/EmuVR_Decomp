using System.Collections.Generic;
using UnityEngine;

public class DetachingCollisionDisabler : MonoBehaviour
{
	private static List<Collider> tempColliders = new List<Collider>();

	private GameObject parent;

	private List<Collider> childColliders = new List<Collider>();

	private List<Collider> childTriggers = new List<Collider>();

	private List<Collider> parentColliders = new List<Collider>();

	private float lastTouchingTime = -1f;

	public static void Add(GameObject child, GameObject parent)
	{
		if (!((((object)child != null) ? child.GetComponent<Selectable>() : null) == null) && !((((object)parent != null) ? parent.GetComponent<Selectable>() : null) == null))
		{
			DetachingCollisionDisabler component = child.GetComponent<DetachingCollisionDisabler>();
			if ((object)component != null)
			{
				component.RestoreCollision();
			}
			child.AddComponent<DetachingCollisionDisabler>().DisableCollision(parent);
		}
	}

	private void DisableCollision(GameObject parent)
	{
		this.parent = parent;
		lastTouchingTime = Time.realtimeSinceStartup;
		base.gameObject.GetComponentsInChildren(true, tempColliders);
		foreach (Collider tempCollider in tempColliders)
		{
			if (!tempCollider.isTrigger)
			{
				childColliders.Add(tempCollider);
				Collider collider = Utils.CopyComponent(tempCollider, tempCollider.gameObject, true);
				collider.isTrigger = true;
				childTriggers.Add(collider);
			}
		}
		parent.GetComponentsInChildren(true, tempColliders);
		foreach (Collider tempCollider2 in tempColliders)
		{
			if (!tempCollider2.isTrigger)
			{
				parentColliders.Add(tempCollider2);
			}
		}
		foreach (Collider childCollider in childColliders)
		{
			foreach (Collider parentCollider in parentColliders)
			{
				Physics.IgnoreCollision(childCollider, parentCollider);
			}
		}
	}

	private void OnTriggerStay(Collider otherCollider)
	{
		if (otherCollider.attachedRigidbody != null && otherCollider.attachedRigidbody.gameObject == parent)
		{
			lastTouchingTime = Time.realtimeSinceStartup;
		}
	}

	private void Update()
	{
		if (lastTouchingTime > 0f && Time.unscaledTime - lastTouchingTime > 0.05f)
		{
			RestoreCollision();
		}
	}

	public void RestoreCollision()
	{
		lastTouchingTime = -1f;
		foreach (Collider childCollider in childColliders)
		{
			foreach (Collider parentCollider in parentColliders)
			{
				if (childCollider != null && parentCollider != null)
				{
					Physics.IgnoreCollision(childCollider, parentCollider, false);
				}
			}
		}
		foreach (Collider childTrigger in childTriggers)
		{
			Object.Destroy(childTrigger);
		}
		Object.Destroy(this);
	}

	public void OnReleased_Message(HandType handType)
	{
		RestoreCollision();
	}
}
