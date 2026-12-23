using System.Collections.Generic;
using Mirror;
using UnityEngine;

public class TrashCan : MonoBehaviour
{
	private List<GameObject> intersectingObjects = new List<GameObject>();

	private List<GameObject> trashableObjects = new List<GameObject>();

	private List<GameObject> canceledObjects = new List<GameObject>();

	private List<GameObject> notSelectableObjects = new List<GameObject>();

	private Dictionary<GameObject, float> intersectionTimes = new Dictionary<GameObject, float>();

	private void Update()
	{
		if (!NetworkServer.active)
		{
			return;
		}
		trashableObjects.Clear();
		foreach (GameObject intersectingObject in intersectingObjects)
		{
			if (notSelectableObjects.Contains(intersectingObject) || !(ObjectGrabber.carriedObject != intersectingObject) || HandGrabber.IsGrabbed(intersectingObject) || NetworkPlayer.IsGrabbed(intersectingObject))
			{
				continue;
			}
			Selectable component;
			if (intersectingObject.GetComponent<Selectable>(out component))
			{
				if (component.CanGrab)
				{
					trashableObjects.Add(intersectingObject);
					intersectionTimes[intersectingObject] = (intersectionTimes.ContainsKey(intersectingObject) ? intersectionTimes[intersectingObject] : 0f) + Time.deltaTime;
				}
			}
			else
			{
				notSelectableObjects.Add(intersectingObject);
			}
		}
		canceledObjects.Clear();
		foreach (KeyValuePair<GameObject, float> intersectionTime in intersectionTimes)
		{
			if (!trashableObjects.Contains(intersectionTime.Key))
			{
				canceledObjects.Add(intersectionTime.Key);
			}
		}
		foreach (GameObject canceledObject in canceledObjects)
		{
			intersectionTimes.Remove(canceledObject);
		}
		foreach (KeyValuePair<GameObject, float> intersectionTime2 in intersectionTimes)
		{
			if (intersectionTime2.Value > 0.1f)
			{
				ObjectDestroyer.Destroy(intersectionTime2.Key, base.transform.position);
			}
		}
		intersectingObjects.Clear();
	}

	private void OnTriggerStay(Collider other)
	{
		if (NetworkServer.active)
		{
			Rigidbody attachedRigidbody = other.attachedRigidbody;
			if ((object)attachedRigidbody != null && !attachedRigidbody.isKinematic && !intersectingObjects.Contains(other.attachedRigidbody.gameObject))
			{
				intersectingObjects.Add(other.attachedRigidbody.gameObject);
			}
		}
	}
}
