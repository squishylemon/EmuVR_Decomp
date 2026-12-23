using UnityEngine;

public class GameManager : MonoBehaviour
{
	public static string EMUVR_VERSION = "1.0.13";

	public static bool isHeadless
	{
		get
		{
			return Application.isBatchMode;
		}
	}

	private void Awake()
	{
		if (NetworkManager.Instance == null)
		{
			Object.Instantiate(Resources.Load<GameObject>("Prefabs/NetworkManager"));
		}
		if (!PlayerVRSetup.VREnabled)
		{
			HandGrabber[] array = Object.FindObjectsOfType<HandGrabber>();
			for (int i = 0; i < array.Length; i++)
			{
				Object.DestroyImmediate(array[i].gameObject);
			}
		}
	}

	private void Start()
	{
		VoiceManager.Init();
	}

	private void Update()
	{
		if (!GameSystem.ControlledSystem && !NetplayMenu.IsFocusingInputField && Input.GetKeyDown(KeyCode.H))
		{
			Settings.HideHUD = !Settings.HideHUD;
		}
		if (Input.GetKeyDown(KeyCode.S) && (Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift)) && (Input.GetKey(KeyCode.LeftControl) || (Input.GetKey(KeyCode.RightControl) && (Input.GetKey(KeyCode.LeftAlt) || Input.GetKey(KeyCode.RightAlt)) && !GameSystem.ControlledSystem && SessionPlayer.IsReady)))
		{
			RoomSnapshot.Save();
		}
		if (Input.GetKeyDown(KeyCode.Escape) && Input.GetKey(KeyCode.LeftShift))
		{
			Application.Quit();
		}
	}

	public static void SecretFound(Vector3? position = null)
	{
		AudioSource.PlayClipAtPoint(Resources.Load<AudioClip>("secret_found"), position.HasValue ? position.Value : PlayerVRSetup.PlayerCamera.transform.position);
	}

	private void OnApplicationQuit()
	{
		Analytics.Send();
	}
}
