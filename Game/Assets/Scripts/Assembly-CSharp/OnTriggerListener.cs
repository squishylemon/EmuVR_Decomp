using UnityEngine;

public class OnTriggerListener : MonoBehaviour
{
	public delegate void OnTriggerEnterDelegate(Collider other);

	public delegate void OnTriggerExitDelegate(Collider other);

	public OnTriggerEnterDelegate onTriggerEnterDelegate;

	public OnTriggerExitDelegate onTriggerExitDelegate;

	private void OnTriggerEnter(Collider other)
	{
		OnTriggerEnterDelegate obj = onTriggerEnterDelegate;
		if (obj != null)
		{
			obj(other);
		}
	}

	private void OnTriggerExit(Collider other)
	{
		OnTriggerExitDelegate obj = onTriggerExitDelegate;
		if (obj != null)
		{
			obj(other);
		}
	}
}
