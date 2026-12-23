using System.Collections.Generic;
using UnityEngine;

[RequireComponent(typeof(RectTransform))]
public class UIScaleToFit : MonoBehaviour
{
	private Canvas canvas;

	private RectTransform parentRect;

	private RectTransform rect;

	private Vector2 prevParentSize;

	[SerializeField]
	private List<RectTransform> pixelPerfectMarginObjects = new List<RectTransform>();

	private Dictionary<RectTransform, Vector4> originalMargins = new Dictionary<RectTransform, Vector4>();

	private void Awake()
	{
		canvas = base.gameObject.GetComponentInParent<Canvas>();
		Transform parent = base.transform.parent;
		parentRect = (((object)parent != null) ? parent.GetComponent<RectTransform>() : null);
		rect = base.gameObject.GetComponent<RectTransform>();
		foreach (RectTransform pixelPerfectMarginObject in pixelPerfectMarginObjects)
		{
			originalMargins.Add(pixelPerfectMarginObject, new Vector4(pixelPerfectMarginObject.offsetMin.x, pixelPerfectMarginObject.offsetMin.y, pixelPerfectMarginObject.offsetMax.x, pixelPerfectMarginObject.offsetMax.y));
		}
		if (parentRect == null || rect == null)
		{
			Object.Destroy(this);
		}
	}

	private void Update()
	{
		Vector2 size = parentRect.rect.size;
		Vector2 size2 = rect.rect.size;
		if (size == prevParentSize)
		{
			return;
		}
		prevParentSize = size;
		float num;
		float num2;
		if (size2.x / size2.y > size.x / size.y)
		{
			num = size.x / size2.x;
			num2 = num;
		}
		else
		{
			num2 = size.y / size2.y;
			num = num2;
		}
		rect.localScale = new Vector3(num, num2, 1f);
		if (canvas.renderMode == RenderMode.WorldSpace)
		{
			return;
		}
		foreach (RectTransform pixelPerfectMarginObject in pixelPerfectMarginObjects)
		{
			Vector4 vector = originalMargins[pixelPerfectMarginObject];
			pixelPerfectMarginObject.offsetMin = new Vector2(vector.x / num * 2f, vector.y / num2 * 2f);
			pixelPerfectMarginObject.offsetMax = new Vector2(vector.z / num * 2f, vector.w / num2 * 2f);
		}
	}
}
