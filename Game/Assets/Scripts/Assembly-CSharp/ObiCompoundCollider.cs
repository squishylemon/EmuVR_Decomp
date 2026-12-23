using Obi;
using UnityEngine;

public class ObiCompoundCollider : MonoBehaviour
{
	public ObiCollisionMaterial material;

	public int phase;

	public float thickness;

	public bool useDistanceFields;

	private void Awake()
	{
		bool? flag = null;
		Collider[] componentsInChildren = GetComponentsInChildren<Collider>();
		foreach (Collider collider in componentsInChildren)
		{
			MeshCollider meshCollider;
			if ((object)(meshCollider = collider as MeshCollider) != null)
			{
				if (!meshCollider.sharedMesh)
				{
					continue;
				}
				if (!flag.HasValue)
				{
					flag = base.gameObject.GetComponentInParent<Rigidbody>() != null;
				}
				if (!meshCollider.convex && flag.Value)
				{
					continue;
				}
			}
			AddCollider(collider, this);
		}
		Object.Destroy(this);
	}

	public static void AddCollider(Collider collider, ObiCompoundCollider obiCompoundCollider)
	{
		AddCollider(collider, obiCompoundCollider.material, obiCompoundCollider.phase, obiCompoundCollider.thickness, obiCompoundCollider.useDistanceFields);
	}

	public static void AddCollider(Collider collider, ObiCollisionMaterial material = null, int phase = 0, float thickness = 0f, bool useDistanceFields = false)
	{
		if (collider.isTrigger || !LayerDatabase.Instance.CableCollision.Contains(collider.gameObject.layer))
		{
			return;
		}
		ObiCollider component = collider.GetComponent<ObiCollider>();
		if (GameManager.isHeadless)
		{
			if ((bool)component)
			{
				component.enabled = false;
			}
		}
		else if (component == null || component.SourceCollider != collider)
		{
			component = collider.gameObject.AddComponent<ObiCollider>();
			component.SetSourceCollider(collider);
			component.CollisionMaterial = material;
			component.Phase = phase;
			component.Thickness = thickness;
			component.UseDistanceFields = useDistanceFields;
		}
	}
}
