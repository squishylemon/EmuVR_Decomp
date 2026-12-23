using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

public class ParentScroll : MonoBehaviour, IBeginDragHandler, IEventSystemHandler, IDragHandler, IEndDragHandler, IScrollHandler
{
	[SerializeField]
	private bool forceChild;

	private bool isContainer = true;

	private ScrollRect scroll;

	public void Start()
	{
		if (!isContainer && !forceChild)
		{
			return;
		}
		scroll = base.transform.GetComponentInParent<ScrollRect>();
		if (scroll == null || forceChild)
		{
			return;
		}
		foreach (Transform item in base.transform)
		{
			ParentScroll parentScroll = item.gameObject.AddComponent<ParentScroll>();
			parentScroll.scroll = scroll;
			parentScroll.isContainer = false;
		}
		Object.Destroy(this);
	}

	public void OnBeginDrag(PointerEventData eventData)
	{
		scroll.OnBeginDrag(eventData);
	}

	public void OnDrag(PointerEventData eventData)
	{
		scroll.OnDrag(eventData);
	}

	public void OnEndDrag(PointerEventData eventData)
	{
		scroll.OnEndDrag(eventData);
	}

	public void OnScroll(PointerEventData data)
	{
		scroll.OnScroll(data);
	}
}
