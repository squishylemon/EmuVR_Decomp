using System.Collections.Generic;
using UnityEngine;

public class TrashItemButton : MonoBehaviour
{
	public RectTransform normal;

	public RectTransform hover;

	public static RectTransform trashButton;

	public static GameObject _trashingObject;

	private static Dictionary<GameObject, int> candidates = new Dictionary<GameObject, int>();

	private static Dictionary<GameObject, float> toDestroy = new Dictionary<GameObject, float>();

	private static Dictionary<Collider, int> toDestroyColliders = new Dictionary<Collider, int>();

	private static float scaleTime = 0f;

	public static GameObject TrashingObject
	{
		get
		{
			return _trashingObject;
		}
		set
		{
			if (_trashingObject != value)
			{
				if (_trashingObject != null)
				{
					SelectableManager.RemoveSocket(_trashingObject);
				}
				if (value != null)
				{
					SelectableManager.AddSocket(value);
				}
				_trashingObject = value;
			}
		}
	}

	private void Awake()
	{
		trashButton = normal;
	}

	private void Update()
	{
		if (TrashingObject != null == normal.gameObject.activeSelf)
		{
			hover.gameObject.SetActive(normal.gameObject.activeSelf);
			normal.gameObject.SetActive(!normal.gameObject.activeSelf);
			scaleTime = 0f;
		}
		if ((bool)TrashingObject)
		{
			scaleTime += Time.unscaledDeltaTime;
			float t = Mathf.Sin(scaleTime * 8f) * 0.5f + 0.5f;
			hover.localScale = Vector3.one * Mathf.Lerp(1f, 1.3f, t);
		}
	}

	public static void Trash()
	{
		if ((bool)TrashingObject)
		{
			if (candidates.ContainsKey(TrashingObject))
			{
				candidates.Remove(TrashingObject);
			}
			ObjectDestroyer.Destroy(TrashingObject, trashButton.transform.position);
			TrashingObject = null;
		}
	}

	private void OnDisable()
	{
		if ((bool)TrashingObject)
		{
			TrashingObject = null;
		}
		if (candidates.Count > 0)
		{
			candidates.Clear();
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		Rigidbody attachedRigidbody = other.attachedRigidbody;
		Selectable selectable = (((object)attachedRigidbody != null) ? attachedRigidbody.GetComponent<Selectable>() : null);
		if ((bool)selectable && (ObjectGrabber.carriedObject == selectable.gameObject || HandGrabber.IsGrabbed(selectable.gameObject)))
		{
			GameObject gameObject = selectable.gameObject;
			if (candidates.ContainsKey(gameObject))
			{
				candidates[gameObject]++;
			}
			else
			{
				candidates.Add(gameObject, 1);
			}
			TrashingObject = gameObject;
		}
	}

	private void OnTriggerExit(Collider other)
	{
		Rigidbody attachedRigidbody = other.attachedRigidbody;
		Selectable selectable = (((object)attachedRigidbody != null) ? attachedRigidbody.GetComponent<Selectable>() : null);
		if (!selectable || !candidates.ContainsKey(selectable.gameObject))
		{
			return;
		}
		GameObject key = selectable.gameObject;
		candidates[key]--;
		if (candidates[key] > 0)
		{
			return;
		}
		candidates.Remove(key);
		if (candidates.Count > 0)
		{
			using (Dictionary<GameObject, int>.Enumerator enumerator = candidates.GetEnumerator())
			{
				if (enumerator.MoveNext())
				{
					TrashingObject = enumerator.Current.Key;
				}
				return;
			}
		}
		TrashingObject = null;
	}
}
