using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;

public class DragEventHandler : MonoBehaviour, IEndDragHandler, IEventSystemHandler
{
	public UnityEvent onDragEnded = new UnityEvent();

	public void OnEndDrag(PointerEventData eventData)
	{
		onDragEnded.Invoke();
	}
}
