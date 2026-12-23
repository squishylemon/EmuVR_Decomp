using System.Collections.Generic;
using UnityEngine;

public class AnimChildPhysics : MonoBehaviour
{
	private Rigidbody rigidbody;

	private Vector3 localPosition;

	private Quaternion localRotation;

	private float disableCooldown;

	private static List<Collider> parentColliders = new List<Collider>();

	private static List<Collider> colliders = new List<Collider>();

	private void Start()
	{
		Selectable componentInParent = base.gameObject.GetComponentInParent<Selectable>();
		Animator animator = (((object)componentInParent != null) ? componentInParent.GetComponent<Animator>() : null);
		if (!animator)
		{
			Object.DestroyImmediate(this);
			return;
		}
		animator.updateMode = AnimatorUpdateMode.AnimatePhysics;
		localPosition = base.transform.localPosition;
		localRotation = base.transform.localRotation;
		base.gameObject.GetComponentsInChildren(colliders);
		animator.gameObject.GetComponentsInChildren(parentColliders);
		foreach (Collider parentCollider in parentColliders)
		{
			if (colliders.Contains(parentCollider))
			{
				continue;
			}
			foreach (Collider collider in colliders)
			{
				Physics.IgnoreCollision(parentCollider, collider);
			}
		}
	}

	private void Update()
	{
		if (localPosition != base.transform.localPosition || localRotation != base.transform.localRotation)
		{
			localPosition = base.transform.localPosition;
			localRotation = base.transform.localRotation;
			disableCooldown = 0f;
			if (!rigidbody)
			{
				rigidbody = base.gameObject.AddComponent<Rigidbody>();
				rigidbody.mass = 0.01f;
				rigidbody.isKinematic = true;
			}
		}
		else if ((bool)rigidbody)
		{
			disableCooldown += Time.deltaTime;
			if (disableCooldown > 0.2f)
			{
				disableCooldown = 0f;
				Object.Destroy(rigidbody);
			}
		}
	}
}
