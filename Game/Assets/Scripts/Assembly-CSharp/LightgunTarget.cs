using System;
using UnityEngine;

public class LightgunTarget : MonoBehaviour
{
	[NonSerialized]
	public ScreenController screenController;

	[NonSerialized]
	public Vector2Int lastAim = Vector2Int.zero;

	public Retroarch retroarch
	{
		get
		{
			if (screenController != null && screenController.retroarch != null)
			{
				return screenController.retroarch;
			}
			return null;
		}
	}

	private void Start()
	{
		Transform obj = new GameObject("screen_collider").transform;
		obj.parent = base.transform;
		obj.localPosition = Vector3.zero;
		obj.localRotation = Quaternion.identity;
		obj.localScale = Vector3.one;
		obj.gameObject.layer = LayerDatabase.Instance.Bezel;
		Rigidbody rigidbody = obj.gameObject.AddComponent<Rigidbody>();
		rigidbody.isKinematic = true;
		rigidbody.mass = 0.0001f;
		rigidbody.useGravity = false;
		MeshCollider meshCollider = obj.gameObject.AddComponent<MeshCollider>();
		meshCollider.convex = false;
		meshCollider.sharedMesh = GetComponent<MeshFilter>().sharedMesh;
	}
}
