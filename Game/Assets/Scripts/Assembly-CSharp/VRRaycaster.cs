using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

[RequireComponent(typeof(Canvas))]
public class VRRaycaster : GraphicRaycaster, IPointerEnterHandler, IEventSystemHandler
{
	private struct RaycastHit
	{
		public Graphic graphic;

		public Vector3 worldPos;

		public bool fromMouse;
	}

	private static readonly List<RaycastHit> s_SortedGraphics = new List<RaycastHit>();

	private static Vector3[] corners = new Vector3[4];

	public int sortOrder;

	[NonSerialized]
	public int hitCount;

	private List<RaycastHit> m_RaycastResults = new List<RaycastHit>();

	private Canvas _canvas;

	private GameObject m_Pointer;

	private Canvas canvas
	{
		get
		{
			if (_canvas == null)
			{
				_canvas = GetComponent<Canvas>();
			}
			return _canvas;
		}
	}

	private GameObject Pointer
	{
		get
		{
			if (m_Pointer == null)
			{
				m_Pointer = PlayerVRSetup.PlayerCamera.gameObject;
			}
			return m_Pointer;
		}
	}

	public override Camera eventCamera
	{
		get
		{
			if (canvas.worldCamera == null)
			{
				canvas.worldCamera = PlayerVRSetup.PlayerCamera;
			}
			return canvas.worldCamera;
		}
	}

	public override int sortOrderPriority
	{
		get
		{
			return sortOrder;
		}
	}

	public LayerMask BlockingMask
	{
		get
		{
			return m_BlockingMask;
		}
		set
		{
			m_BlockingMask = value;
		}
	}

	protected override void OnEnable()
	{
		Camera worldCamera = canvas.worldCamera;
		base.OnEnable();
	}

	private void Raycast(PointerEventData eventData, List<RaycastResult> resultAppendList, Ray ray, bool checkForBlocking)
	{
		if (canvas == null || ObjectGrabber.carriedObject != null || GameSystem.ControlledSystem != null)
		{
			return;
		}
		float num = float.MaxValue;
		if (checkForBlocking && base.blockingObjects != BlockingObjects.None)
		{
			float maxDistance = 30f;
			UnityEngine.RaycastHit hitInfo;
			if ((base.blockingObjects == BlockingObjects.ThreeD || base.blockingObjects == BlockingObjects.All) && Physics.Raycast(ray, out hitInfo, maxDistance, m_BlockingMask) && hitInfo.distance < num)
			{
				num = hitInfo.distance;
			}
		}
		m_RaycastResults.Clear();
		GraphicRaycast(canvas, ray, m_RaycastResults);
		for (int i = 0; i < m_RaycastResults.Count; i++)
		{
			GameObject gameObject = m_RaycastResults[i].graphic.gameObject;
			bool flag = true;
			if (base.ignoreReversedGraphics)
			{
				Vector3 direction = ray.direction;
				Vector3 rhs = gameObject.transform.rotation * Vector3.forward;
				flag = Vector3.Dot(direction, rhs) > 0f;
			}
			if (eventCamera.transform.InverseTransformPoint(m_RaycastResults[i].worldPos).z <= 0f)
			{
				flag = false;
			}
			if (flag)
			{
				float num2 = Vector3.Distance(ray.origin, m_RaycastResults[i].worldPos);
				if (!(num2 >= num))
				{
					RaycastResult item = new RaycastResult
					{
						gameObject = gameObject,
						module = this,
						distance = num2,
						index = resultAppendList.Count,
						depth = m_RaycastResults[i].graphic.depth,
						worldPosition = m_RaycastResults[i].worldPos
					};
					resultAppendList.Add(item);
				}
			}
		}
	}

	public override void Raycast(PointerEventData eventData, List<RaycastResult> resultAppendList)
	{
		if (eventData.IsVRPointer())
		{
			Raycast(eventData, resultAppendList, eventData.GetRay(), true);
			hitCount = resultAppendList.Count;
		}
	}

	private void GraphicRaycast(Canvas canvas, Ray ray, List<RaycastHit> results)
	{
		IList<Graphic> graphicsForCanvas = GraphicRegistry.GetGraphicsForCanvas(canvas);
		s_SortedGraphics.Clear();
		RaycastHit item = default(RaycastHit);
		for (int i = 0; i < graphicsForCanvas.Count; i++)
		{
			Graphic graphic = graphicsForCanvas[i];
			Vector3 worldPos;
			if (graphic.depth != -1 && !(Pointer == graphic.gameObject) && graphic.gameObject.layer != 2 && RayIntersectsRectTransform(graphic.rectTransform, ray, out worldPos))
			{
				Vector2 sp = eventCamera.WorldToScreenPoint(worldPos);
				if (graphic.Raycast(sp, eventCamera))
				{
					item.graphic = graphic;
					item.worldPos = worldPos;
					item.fromMouse = false;
					s_SortedGraphics.Add(item);
				}
			}
		}
		s_SortedGraphics.Sort((RaycastHit g1, RaycastHit g2) => g2.graphic.depth.CompareTo(g1.graphic.depth));
		for (int num = 0; num < s_SortedGraphics.Count; num++)
		{
			results.Add(s_SortedGraphics[num]);
		}
	}

	public Vector2 GetScreenPosition(RaycastResult raycastResult)
	{
		return eventCamera.WorldToScreenPoint(raycastResult.worldPosition);
	}

	private static bool RayIntersectsRectTransform(RectTransform rectTransform, Ray ray, out Vector3 worldPos)
	{
		rectTransform.GetWorldCorners(corners);
		float enter;
		if (!new Plane(corners[0], corners[1], corners[2]).Raycast(ray, out enter))
		{
			worldPos = Vector3.zero;
			return false;
		}
		Vector3 point = ray.GetPoint(enter);
		Vector3 vector = corners[3] - corners[0];
		Vector3 vector2 = corners[1] - corners[0];
		float num = Vector3.Dot(point - corners[0], vector);
		float num2 = Vector3.Dot(point - corners[0], vector2);
		if (num < vector.sqrMagnitude && num2 < vector2.sqrMagnitude && num >= 0f && num2 >= 0f)
		{
			worldPos = corners[0] + num2 * vector2 / vector2.sqrMagnitude + num * vector / vector.sqrMagnitude;
			return true;
		}
		worldPos = Vector3.zero;
		return false;
	}

	public bool IsFocussed()
	{
		VRInputModule vRInputModule = EventSystem.current.currentInputModule as VRInputModule;
		if ((bool)vRInputModule)
		{
			return vRInputModule.activeGraphicRaycaster == this;
		}
		return false;
	}

	public void OnPointerEnter(PointerEventData e)
	{
		if (e.IsVRPointer())
		{
			(EventSystem.current.currentInputModule as VRInputModule).activeGraphicRaycaster = this;
		}
	}
}
