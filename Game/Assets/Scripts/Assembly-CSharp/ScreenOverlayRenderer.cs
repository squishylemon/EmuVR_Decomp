using UnityEngine;
using UnityEngine.UI;

public class ScreenOverlayRenderer : MonoBehaviour
{
	public static ScreenOverlayRenderer Instance;

	[SerializeField]
	private Camera camera;

	[SerializeField]
	private GameObject container;

	[SerializeField]
	private Text volumeTextLeft;

	[SerializeField]
	private Text volumeTextRight;

	[SerializeField]
	private Text volumeBarLeft;

	private RenderTexture tempRT;

	public static void Init()
	{
		if (!Instance)
		{
			Instance = Object.FindObjectOfType<ScreenOverlayRenderer>() ?? Object.Instantiate(Resources.Load<GameObject>("Prefabs/ScreenOverlayRenderer")).GetComponent<ScreenOverlayRenderer>();
			Object.DontDestroyOnLoad(Instance.gameObject);
			Instance.tempRT = new RenderTexture(256, 256, 0, RenderTextureFormat.ARGB32);
			Instance.tempRT.filterMode = FilterMode.Point;
		}
	}

	public static void Render(ScreenOverlayController overlayController)
	{
		if (!GameManager.isHeadless)
		{
			Init();
			Instance.RenderInternal(overlayController);
		}
	}

	public void RenderInternal(ScreenOverlayController overlayController)
	{
		int num = (int)(overlayController.volume * 50f);
		volumeTextLeft.text = (num / 10).ToString();
		volumeTextRight.text = (num % 10).ToString();
		volumeBarLeft.text = new string('|', Mathf.RoundToInt(overlayController.volume * 0.5f * 28f));
		container.SetActive(true);
		camera.targetTexture = tempRT;
		camera.Render();
		camera.targetTexture = null;
		container.SetActive(false);
		Graphics.Blit(tempRT, overlayController.renderTexture);
	}
}
