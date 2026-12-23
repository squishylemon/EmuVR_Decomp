using System.Collections;
using EmuVR.InputManager;
using Mirror;
using Tayx.Graphy;
using Tayx.Graphy.Utils;
using UnityEngine;
using UnityEngine.SceneManagement;

public class MainMenu : MonoBehaviour
{
	public GameObject container;

	[SerializeField]
	private CanvasGroup leftCanvasGroup;

	[SerializeField]
	private TabButton settingsTabButton;

	[SerializeField]
	private MenuButton roomSaveMenuButton;

	[SerializeField]
	private MenuButton netplayMenuButton;

	private float showDistance = 0.47f;

	private float showDistanceVR = 0.4f;

	private float menuPressedTime = -1f;

	private float reloadPressedTime = -1f;

	private bool forceMenuVisible;

	private bool isPreloading;

	public static MainMenu Instance { get; private set; }

	public static void StaticInit()
	{
		if (Instance == null)
		{
			SceneManager.LoadScene("UI", LoadSceneMode.Additive);
		}
	}

	private void Awake()
	{
		Instance = this;
		GameObject[] rootGameObjects = base.gameObject.scene.GetRootGameObjects();
		for (int i = 0; i < rootGameObjects.Length; i++)
		{
			Object.DontDestroyOnLoad(rootGameObjects[i]);
		}
		if (PlayerVRSetup.VREnabled)
		{
			showDistance = showDistanceVR + Settings.MenuDistance * 0.5f;
		}
		if (!GameManager.isHeadless && Settings.HasDebugMode(Settings.DebugMode.Stats))
		{
			Object.Instantiate(Resources.Load("[Graphy Default]"), base.transform);
		}
		SetVisible(false);
	}

	private IEnumerator Start()
	{
		while (!PropManager.IsReady)
		{
			yield return null;
		}
		yield return new WaitForSecondsRealtime(0.3f);
		isPreloading = true;
		SetVisible(true);
		container.transform.position = new Vector3(0f, -100f, 0f);
		if (GameManager.isHeadless)
		{
			ShowNetplayMenu();
		}
		yield return new WaitForSecondsRealtime(1f);
		isPreloading = false;
	}

	private void Update()
	{
		if (LevelManager.IsInitedOnce && menuPressedTime >= 0f && Time.realtimeSinceStartup > menuPressedTime + 0.5f)
		{
			if (container.activeInHierarchy && settingsTabButton.isSelected && Instance.netplayMenuButton.isSelected)
			{
				SetVisible(false);
			}
			else
			{
				ShowNetplayMenu(true);
			}
			menuPressedTime = -1f;
		}
		if (InputManager.GetButtonDown(Button.ToggleMenu))
		{
			menuPressedTime = Time.realtimeSinceStartup;
		}
		if (InputManager.GetButtonUp(Button.ToggleMenu))
		{
			if (Time.realtimeSinceStartup <= menuPressedTime + 0.5f)
			{
				SetVisible(!container.activeSelf);
			}
			menuPressedTime = -1f;
		}
		if (GameSystem.ControlledSystem != null && container.activeSelf)
		{
			SetVisible(!container.activeSelf);
		}
		forceMenuVisible = LevelManager.IsInitedOnce && (!NetworkClient.isConnected || LoadingProgressManager.ForceMenuVisible);
		if (forceMenuVisible)
		{
			if (!Instance.settingsTabButton.isSelected)
			{
				Instance.settingsTabButton.SetSelected(true);
			}
			if (!Instance.container.activeInHierarchy)
			{
				Instance.SetVisible(true);
			}
		}
		if (container.activeInHierarchy)
		{
			float z = container.transform.InverseTransformDirection(PlayerVRSetup.PlayerCamera.transform.position - container.transform.position).z;
			float num = Vector3.Distance(container.transform.position, PlayerVRSetup.PlayerCamera.transform.position);
			if ((z > 0.1f || num > 1.8f) && !isPreloading)
			{
				SetVisible(false);
			}
			if (forceMenuVisible)
			{
				if (NetworkServer.active)
				{
					if (!Instance.roomSaveMenuButton.isSelected && !Instance.netplayMenuButton.isSelected)
					{
						Instance.roomSaveMenuButton.Select();
					}
				}
				else if (!Instance.netplayMenuButton.isSelected)
				{
					Instance.netplayMenuButton.Select();
				}
			}
			if (leftCanvasGroup.interactable == forceMenuVisible)
			{
				leftCanvasGroup.interactable = !forceMenuVisible;
			}
			if (roomSaveMenuButton.interactable != NetworkServer.active)
			{
				roomSaveMenuButton.interactable = NetworkServer.active;
			}
		}
		if (GameSystem.ControlledSystem == null && Input.GetKeyDown(KeyCode.F) && (Input.GetKey(KeyCode.LeftControl) || Input.GetKey(KeyCode.RightControl)))
		{
			if (G_Singleton<GraphyManager>.Instance == null)
			{
				Object.Instantiate(Resources.Load("[Graphy Default]"), base.transform);
			}
			else if (Settings.HasDebugMode(Settings.DebugMode.Stats))
			{
				G_Singleton<GraphyManager>.Instance.Disable();
			}
			else
			{
				G_Singleton<GraphyManager>.Instance.Enable();
			}
			Settings.SetDebugMode(Settings.DebugMode.Stats, !Settings.HasDebugMode(Settings.DebugMode.Stats));
		}
		if (GameSystem.ControlledSystem == null && NetworkServer.active && Input.GetKeyDown(KeyCode.F4))
		{
			if (Time.unscaledTime - reloadPressedTime < 0.3f)
			{
				LevelManager.ReloadLevel();
			}
			reloadPressedTime = Time.unscaledTime;
		}
	}

	public void SetVisible(bool show, bool force = false)
	{
		if (force || (show != container.activeSelf && (show || !forceMenuVisible)))
		{
			Vector3 forward = PlayerVRSetup.PlayerCamera.transform.forward;
			forward.y = 0f;
			Vector3 position = PlayerVRSetup.PlayerCamera.transform.position + forward.normalized * showDistance;
			position.y = Mathf.Max(0.23f, PlayerVRSetup.PlayerCamera.transform.position.y - (PlayerVRSetup.VREnabled ? 0.15f : 0.05f));
			container.transform.position = position;
			Quaternion rotation = Quaternion.Euler(0f, PlayerVRSetup.PlayerCamera.transform.rotation.eulerAngles.y, 0f);
			container.transform.rotation = rotation;
			container.SetActive(show);
			if (SessionPlayer.IsReady)
			{
				NetworkPlayer.ShowMenu(show, container.transform.position, container.transform.rotation);
			}
		}
	}

	public static void ShowNetplayMenu(bool showMenu = false)
	{
		if (!(GameSystem.ControlledSystem != null) && (showMenu || Instance.container.activeInHierarchy))
		{
			if (!Instance.settingsTabButton.isSelected)
			{
				Instance.settingsTabButton.SetSelected(true);
			}
			if (showMenu && !Instance.container.activeInHierarchy)
			{
				Instance.SetVisible(true);
			}
			if (!Instance.netplayMenuButton.isSelected)
			{
				Instance.netplayMenuButton.Select();
			}
		}
	}

	public static void UpdateDistance()
	{
		Instance.showDistance = Instance.showDistanceVR + Settings.MenuDistance * 0.5f;
		Vector3 position = Instance.container.transform.position - PlayerVRSetup.PlayerCamera.transform.position;
		position.y = 0f;
		position.Normalize();
		position *= Instance.showDistance;
		position += PlayerVRSetup.PlayerCamera.transform.position;
		position.y = Instance.container.transform.position.y;
		Instance.container.transform.position = position;
	}

	public static void UpdateHeight()
	{
		if ((bool)Instance && Instance.container.activeSelf)
		{
			Vector3 position = Instance.container.transform.position;
			position.y = Mathf.Max(0.23f, PlayerVRSetup.PlayerCamera.transform.position.y - 0.05f);
			Instance.container.transform.position = position;
		}
	}

	private void OnApplicationQuit()
	{
		if (container.activeInHierarchy)
		{
			SetVisible(false);
		}
	}
}
