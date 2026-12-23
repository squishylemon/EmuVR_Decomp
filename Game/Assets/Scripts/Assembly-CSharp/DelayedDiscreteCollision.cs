using UnityEngine;

public class DelayedDiscreteCollision : MonoBehaviour
{
	private const float TIME = 2f;

	private float startTime = -1f;

	private Rigidbody rigidbody;

	public static void Add(Rigidbody rigidbody)
	{
		if (!rigidbody.isKinematic)
		{
			(rigidbody.gameObject.GetComponent<DelayedDiscreteCollision>() ?? rigidbody.gameObject.AddComponent<DelayedDiscreteCollision>()).Init(rigidbody);
		}
	}

	private void Init(Rigidbody rigidbody)
	{
		this.rigidbody = rigidbody;
		startTime = Time.unscaledTime;
		rigidbody.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
	}

	private void Update()
	{
		if (Time.unscaledTime - startTime > 2f)
		{
			rigidbody.collisionDetectionMode = CollisionDetectionMode.Discrete;
			Object.Destroy(this);
		}
	}
}
