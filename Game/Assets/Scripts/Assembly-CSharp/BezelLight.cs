using System.Collections;
using UnityEngine;

public class BezelLight : MonoBehaviour
{
	public Light light;

	private Vector3 previousScale = Vector3.one * -1f;

	private WaitForSeconds wait = new WaitForSeconds(0.5f);

	private IEnumerator Start()
	{
		while (true)
		{
			Vector3 lossyScale = base.transform.lossyScale;
			if (((bool)light && Mathf.Abs(previousScale.y - lossyScale.y) > 0.001f) || Mathf.Abs(previousScale.x - lossyScale.x) > 0.001f)
			{
				previousScale = lossyScale;
				light.range = Mathf.Max(lossyScale.x, lossyScale.y) * 0.73f;
			}
			yield return wait;
		}
	}

	public void Align(GameObject bezel, Transform lightSource)
	{
		MeshRenderer component = bezel.GetComponent<MeshRenderer>();
		Vector3 position = bezel.transform.position;
		Quaternion rotation = bezel.transform.rotation;
		bezel.transform.position = Vector3.zero;
		bezel.transform.rotation = Quaternion.Inverse(lightSource.rotation) * bezel.transform.rotation;
		base.transform.parent = null;
		base.transform.localScale = Vector3.one * Mathf.Max(component.bounds.size.x, component.bounds.size.y);
		base.transform.parent = bezel.transform;
		base.transform.position = component.bounds.center + new Vector3(0f, 0f, component.bounds.extents.z);
		base.transform.rotation = Quaternion.Euler(0f, 180f, 0f);
		bezel.transform.position = position;
		bezel.transform.rotation = rotation;
	}
}
