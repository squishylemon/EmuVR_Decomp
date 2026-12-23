using System;
using System.Collections.Generic;
using UnityEngine;

public class NearCollisionsDisabler : MonoBehaviour
{
	private List<Collider> ownColliders = new List<Collider>();

	private List<Collider> otherColliders = new List<Collider>();

	[NonSerialized]
	public float initTime = -1f;

	private void Update()
	{
		if (initTime > -1f && Time.time - initTime > 0.1f)
		{
			EnableColliders();
			UnityEngine.Object.Destroy(this);
		}
	}

	public static void Add(GameObject target, Vector3 center, float radius)
	{
		Rigidbody rigidbody = (((object)target != null) ? target.GetComponent<Rigidbody>() : null);
		if (rigidbody != null && center != Vector3.zero && radius > 0f)
		{
			rigidbody.gameObject.AddComponent<NearCollisionsDisabler>().DisableColliders(rigidbody, center, radius);
		}
	}

	public static void Remove(GameObject target)
	{
		Rigidbody component = target.GetComponent<Rigidbody>();
		if ((bool)component)
		{
			NearCollisionsDisabler[] components = component.GetComponents<NearCollisionsDisabler>();
			for (int i = 0; i < components.Length; i++)
			{
				components[i].initTime = 0f;
			}
		}
	}

	private void DisableColliders(Rigidbody rigidbody, Vector3 center, float radius)
	{
		initTime = Time.time;
		Collider[] componentsInChildren = rigidbody.GetComponentsInChildren<Collider>();
		foreach (Collider item in componentsInChildren)
		{
			ownColliders.Add(item);
		}
		RaycastHit[] array = Physics.SphereCastAll(center, radius, Vector3.one, 0f, -1, QueryTriggerInteraction.Ignore);
		for (int i = 0; i < array.Length; i++)
		{
			RaycastHit raycastHit = array[i];
			if (!ownColliders.Contains(raycastHit.collider) && raycastHit.rigidbody != null && (!raycastHit.rigidbody.isKinematic || (NetworkManager.IsClientOnly && (bool)raycastHit.rigidbody.GetComponent<Selectable>())))
			{
				otherColliders.Add(raycastHit.collider);
			}
		}
		foreach (Collider ownCollider in ownColliders)
		{
			foreach (Collider otherCollider in otherColliders)
			{
				Physics.IgnoreCollision(ownCollider, otherCollider);
			}
		}
	}

	private void EnableColliders()
	{
		foreach (Collider ownCollider in ownColliders)
		{
			foreach (Collider otherCollider in otherColliders)
			{
				if (ownCollider != null && otherCollider != null)
				{
					Physics.IgnoreCollision(ownCollider, otherCollider, false);
				}
			}
		}
	}
}
