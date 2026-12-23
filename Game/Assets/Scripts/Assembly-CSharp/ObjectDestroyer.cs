using System;
using System.Collections.Generic;
using Obi;
using UnityEngine;

public class ObjectDestroyer : MonoBehaviour
{
	private static int lastSoundIndex;

	private Rigidbody rigidbody;

	private Vector3 shrinkTarget;

	private float time;

	private int colliderFlickerIndex;

	private List<Collider> collidersToDestroy = new List<Collider>();

	private void Start()
	{
		rigidbody = GetComponent<Rigidbody>();
		if (ObjectGrabber.carriedObject == base.gameObject)
		{
			ObjectGrabber.carriedObject = null;
		}
		Socket.OnGrabbedMessage(base.gameObject);
		if (shrinkTarget == Vector3.zero)
		{
			shrinkTarget = Utils.GetRendererBounds(base.gameObject).center;
		}
		rigidbody.collisionDetectionMode = CollisionDetectionMode.Discrete;
		rigidbody.isKinematic = true;
		ObiCollider[] componentsInChildren = GetComponentsInChildren<ObiCollider>();
		for (int i = 0; i < componentsInChildren.Length; i++)
		{
			UnityEngine.Object.DestroyImmediate(componentsInChildren[i]);
		}
		Collider[] componentsInChildren2 = GetComponentsInChildren<Collider>();
		foreach (Collider collider in componentsInChildren2)
		{
			if (!collider.isTrigger)
			{
				collidersToDestroy.Add(collider);
			}
		}
		NetworkPlayer.Instance.RpcPlayAudioClip("trash_" + (lastSoundIndex + 1), shrinkTarget, 0.666f);
		lastSoundIndex = (lastSoundIndex + 1) % 4;
	}

	private void Update()
	{
		time += Time.deltaTime;
		if (time < 0.4f)
		{
			base.transform.localScale = Vector3.Lerp(base.transform.localScale, Vector3.zero, time);
			base.transform.position = Vector3.Lerp(base.transform.position, shrinkTarget, time);
		}
		else
		{
			UnityEngine.Object.Destroy(base.gameObject);
		}
		for (int num = collidersToDestroy.Count - 1; num >= 0; num--)
		{
			Collider collider = collidersToDestroy[num];
			if (colliderFlickerIndex < 2)
			{
				MeshCollider meshCollider;
				if ((object)(meshCollider = collider as MeshCollider) != null)
				{
					meshCollider.convex = true;
				}
				collider.isTrigger = colliderFlickerIndex % 2 == 0;
			}
			else
			{
				collidersToDestroy.Remove(collider);
				UnityEngine.Object.DestroyImmediate(collider);
			}
		}
		colliderFlickerIndex++;
	}

	public static void Destroy(GameObject target, Vector3 shrinkTarget = default(Vector3))
	{
		if (NetworkManager.IsClientOnly)
		{
			ValueTuple<GameObject, int> valueTuple = NetworkPlayer.PackNetworkObject(target);
			GameObject item = valueTuple.Item1;
			int item2 = valueTuple.Item2;
			NetworkSpawner.Instance.CmdShrinkDestroy(item, item2, shrinkTarget);
		}
		else
		{
			target.AddComponent<ObjectDestroyer>().shrinkTarget = shrinkTarget;
		}
	}
}
