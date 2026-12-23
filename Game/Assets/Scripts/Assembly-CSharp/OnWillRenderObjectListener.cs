using System;
using UnityEngine;

public class OnWillRenderObjectListener : MonoBehaviour
{
	private Action callback;

	public static void AddListener(GameObject gameObject, Action callback)
	{
		gameObject.AddComponent<OnWillRenderObjectListener>().callback = callback;
	}

	private void OnWillRenderObject()
	{
		Action action = callback;
		if (action != null)
		{
			action();
		}
	}
}
