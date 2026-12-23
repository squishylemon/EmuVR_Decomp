using System;
using UnityEngine;

public class Lightgun : MonoBehaviour
{
	[NonSerialized]
	public int id;

	public Transform trigger;

	public Transform grip;

	public Transform pivot;

	public Transform aim;

	public Transform sight;

	public Vector3 triggerStart;

	public Vector3 triggerEnd;

	public static Lightgun Load(int id, Transform parent = null)
	{
		if (id < 1 || id > InventoryDatabase.Instance.Guns.Count - 1)
		{
			id = 1;
		}
		Lightgun component = UnityEngine.Object.Instantiate(InventoryDatabase.Instance.Guns[id], parent).GetComponent<Lightgun>();
		component.id = id;
		return component;
	}

	public void SnapGrip(Transform target)
	{
		base.transform.localScale = Vector3.one;
		base.transform.rotation = target.rotation * Quaternion.Inverse(grip.localRotation);
		base.transform.position += target.position - grip.position;
	}
}
