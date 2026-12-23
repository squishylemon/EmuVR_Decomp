using System.Collections;
using Mirror;
using UnityEngine;

public class DoorKnob : MonoBehaviour, ISelectableMessage
{
	private IEnumerator Start()
	{
		while (!SessionPlayer.IsReady)
		{
			yield return null;
		}
		if (NetworkServer.active)
		{
			Object.Destroy(base.gameObject);
		}
	}

	private void Update()
	{
		if (ObjectGrabber.carriedObject == base.gameObject || HandGrabber.IsGrabbed(base.gameObject))
		{
			Exit();
		}
	}

	public void Action1()
	{
		Exit();
	}

	private void Exit()
	{
		NetworkManager.Instance.StopClient();
		Object.Destroy(base.gameObject);
	}
}
