using System.Collections.Generic;
using UnityEngine;

public class ToyWheels : MonoBehaviour
{
	private static PhysicsMaterial physicMaterial;

	[SerializeField]
	private List<SphereCollider> wheels;

	[SerializeField]
	private Transform customForwardDirection;

	private Rigidbody rigidbody;

	private float[] velocities;

	private void Awake()
	{
		if (physicMaterial == null)
		{
			physicMaterial = Resources.Load<PhysicsMaterial>("Physic Materials/Toy Wheels");
		}
		if ((rigidbody = GetComponent<Rigidbody>()) == null)
		{
			Object.Destroy(this);
			return;
		}
		if (rigidbody.linearDamping == 0f)
		{
			rigidbody.linearDamping = 0.5f;
		}
		if (customForwardDirection == null)
		{
			customForwardDirection = rigidbody.transform;
		}
		velocities = new float[wheels.Count];
		foreach (SphereCollider wheel in wheels)
		{
			if (!(wheel == null))
			{
				wheel.sharedMaterial = physicMaterial;
				float x = customForwardDirection.InverseTransformPoint(rigidbody.worldCenterOfMass).x;
				float x2 = customForwardDirection.InverseTransformPoint(wheel.transform.position).x;
				float num = ((!(x + x2 < 0f)) ? 1 : (-1));
				float num2 = wheel.radius * 0.25f;
				Vector3 vector = wheel.transform.InverseTransformDirection(customForwardDirection.right) * num2 * num;
				wheel.center -= vector;
			}
		}
	}

	private void Update()
	{
		if (rigidbody == null)
		{
			Object.Destroy(this);
		}
		for (int i = 0; i < wheels.Count; i++)
		{
			if (wheels[i] == null)
			{
				continue;
			}
			Vector3 vector = wheels[i].transform.TransformPoint(wheels[i].center);
			if (!rigidbody.IsSleeping() && Physics.Raycast(vector, -customForwardDirection.up, wheels[i].transform.lossyScale.z * wheels[i].radius * 1.2f, -1, QueryTriggerInteraction.Ignore))
			{
				Vector3 pointVelocity = rigidbody.GetPointVelocity(vector);
				Vector3 vector2 = customForwardDirection.InverseTransformDirection(pointVelocity);
				Vector3 force = customForwardDirection.TransformDirection(new Vector3((0f - vector2.x) * 0.05f, 0f, 0f));
				velocities[i] = vector2.z * 15f;
				if (pointVelocity.sqrMagnitude > 0.001f)
				{
					rigidbody.AddForceAtPosition(force, vector, ForceMode.VelocityChange);
				}
			}
			else
			{
				velocities[i] *= 0.99f;
			}
			if (Mathf.Abs(velocities[i]) > 0.1f)
			{
				wheels[i].transform.RotateAround(vector, customForwardDirection.right, velocities[i]);
			}
		}
	}
}
