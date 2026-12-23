using System;
using UnityEngine;

public class InventoryGrabScaler : MonoBehaviour
{
	private const float DURATION = 0.2f;

	private float progress = -1f;

	private Vector3 scaleBegin;

	[NonSerialized]
	public Vector3 scaleEnd;

	public Vector3 FromScale
	{
		set
		{
			scaleBegin = value;
			scaleEnd = base.transform.localScale;
			base.transform.localScale = value;
			progress = 0f;
		}
	}

	private void Update()
	{
		if (!(progress >= 0f))
		{
			return;
		}
		progress += Mathf.Clamp01(Time.unscaledDeltaTime / 0.2f);
		base.transform.localScale = Vector3.Lerp(scaleBegin, scaleEnd, progress);
		if (progress >= 1f)
		{
			progress = -1f;
			CableSocket[] componentsInChildren = GetComponentsInChildren<CableSocket>();
			for (int i = 0; i < componentsInChildren.Length; i++)
			{
				componentsInChildren[i].RecreatePlug();
			}
			UnityEngine.Object.Destroy(this);
		}
	}
}
