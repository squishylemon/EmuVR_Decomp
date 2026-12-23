using UnityEngine;

public class WindowVisibility : MonoBehaviour
{
	private static Renderer renderer;

	public static bool IsVisible
	{
		get
		{
			if (renderer != null)
			{
				return renderer.isVisible;
			}
			return false;
		}
	}

	private void Awake()
	{
		renderer = GetComponent<Renderer>();
	}
}
