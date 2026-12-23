using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Text.RegularExpressions;
using Mirror;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class LoadingProgressManager : MonoBehaviour
{
	[StructLayout(LayoutKind.Auto)]
	[CompilerGenerated]
	private struct _003C_003Ec__DisplayClass67_0
	{
		public Transform transform;
	}

	private const long MB = 1048576L;

	private const long DOWNLOAD_SIZE_THRESHOLD = 10485760L;

	private const long LOAD_SIZE_THRESHOLD = 20971520L;

	private const float SPEED_UPDATE_INTERVAL = 0.5f;

	private const float SPEED_SMOOTHING_WINDOW = 1f;

	public static bool ForceMenuVisible;

	private static LoadingProgressManager instance;

	private static bool isSplash = true;

	private static int forceSplashFrames = 0;

	[SerializeField]
	private Canvas canvas;

	[SerializeField]
	private Transform panel;

	[SerializeField]
	private Image nowLoading;

	[SerializeField]
	private Image progressBar;

	[SerializeField]
	private Image progressBarBackground;

	[SerializeField]
	private TextMeshProUGUI progressPercentage;

	[SerializeField]
	private TextMeshProUGUI progressCount;

	[SerializeField]
	private TextMeshProUGUI progressItem;

	[SerializeField]
	private TextMeshProUGUI progressSize;

	[SerializeField]
	private TextMeshProUGUI progressMessage;

	[SerializeField]
	private TextMeshProUGUI version;

	[SerializeField]
	private RectTransform container_mini;

	[SerializeField]
	private TextMeshProUGUI nowLoading_mini;

	[SerializeField]
	private TextMeshProUGUI progressPercentage_mini;

	[SerializeField]
	private TextMeshProUGUI progressItem_mini;

	[SerializeField]
	private TextMeshProUGUI progressCount_mini;

	[SerializeField]
	private TextMeshProUGUI progressSize_mini;

	[SerializeField]
	private Image progressBar_mini;

	[SerializeField]
	private RectTransform playerSettingsContainer_net;

	[SerializeField]
	private RectTransform hostTooltip_net;

	[SerializeField]
	private RectTransform container_net;

	[SerializeField]
	private RectTransform downloadingPanel_net;

	[SerializeField]
	private Image progressBar_net;

	[SerializeField]
	private TextMeshProUGUI progressSize_net;

	[SerializeField]
	private TextMeshProUGUI progressPercentage_net;

	[SerializeField]
	private TextMeshProUGUI progressSpeed_net;

	[SerializeField]
	private TextMeshProUGUI progressCount_net;

	[SerializeField]
	private GameObject downloadItemTemplate_net;

	[SerializeField]
	private Image progressBar_load_net;

	[SerializeField]
	private RectTransform loadingPanel_net;

	[SerializeField]
	private TextMeshProUGUI loadingTitle_load_net;

	[SerializeField]
	private TextMeshProUGUI progressSize_load_net;

	[SerializeField]
	private TextMeshProUGUI progressPercentage_load_net;

	[SerializeField]
	private TextMeshProUGUI progressItem_load_net;

	[SerializeField]
	private TextMeshProUGUI progressCount_load_net;

	private static List<Prop> propsToLoad = new List<Prop>();

	private static List<Prop> propsToDownload = new List<Prop>();

	private static List<Prop> downloadItemsList = new List<Prop>();

	private static Transform downloadItemsContainer;

	private static long downloadTotalSize;

	private static long loadTotalSize;

	private static float lastDownloadedSize;

	private static float lastSpeedTime;

	private static float lastDownloadSpeed;

	private static float lastReadyProgressTime = -1f;

	private static Dictionary<string, long> loadingList = new Dictionary<string, long>();

	private static string currentItemPath = "";

	private static string currentItemName = "";

	private static int stepCurrentIndex = 0;

	private static int stepItemsTotal = 0;

	private static long stepCurrentSize = 0L;

	private static long stepTotalSize = 0L;

	private static string currentMessage = "";

	private static WaitForSecondsRealtime ellipsisWait = new WaitForSecondsRealtime(0.2f);

	private void Awake()
	{
		instance = this;
		if (!PlayerVRSetup.VREnabled)
		{
			canvas.renderMode = RenderMode.ScreenSpaceOverlay;
			panel.GetComponent<Image>().sprite = null;
			Image[] componentsInChildren = progressBar.transform.parent.GetComponentsInChildren<Image>();
			for (int i = 0; i < componentsInChildren.Length; i++)
			{
				componentsInChildren[i].sprite.texture.filterMode = FilterMode.Point;
			}
		}
		version.SetText("v" + GameManager.EMUVR_VERSION);
		downloadItemsContainer = downloadItemTemplate_net.transform.parent;
		downloadItemTemplate_net.SetActive(false);
		UpdateUI();
	}

	private IEnumerator Start()
	{
		StartCoroutine(EllipsisCoroutine());
		while (!LevelManager.IsLoaded)
		{
			yield return null;
		}
		yield return null;
		panel.gameObject.SetActive(false);
		canvas.enabled = false;
		isSplash = false;
	}

	public static void InitProgress(List<string> hashes)
	{
		propsToLoad = PropManager.Props.Where((Prop prop) => hashes.Contains(prop.hash) && prop.state < 2f).ToList();
		propsToDownload = propsToLoad.Where((Prop prop) => prop.state < 1f).ToList();
		loadTotalSize = propsToLoad.Sum((Prop prop) => prop.size);
		downloadTotalSize = propsToDownload.Sum((Prop prop) => prop.size);
		instance.downloadingPanel_net.gameObject.SetActive(downloadTotalSize > 0);
		instance.loadingPanel_net.anchoredPosition = new Vector2(0f, (downloadTotalSize > 0) ? (-114) : (-60));
		instance.loadingTitle_load_net.SetText((downloadTotalSize > 0) ? "Loaded:" : "Loading . . .");
		lastSpeedTime = Time.unscaledTime;
		lastDownloadSpeed = 0f;
		lastDownloadedSize = 0f;
		instance.progressBar_net.fillAmount = 0f;
		instance.progressSize_net.SetText(string.Format("[ 0 / {0:#,0} MB ]", downloadTotalSize / 1048576));
		instance.progressPercentage_net.SetText("0%");
		instance.progressSpeed_net.SetText("");
		instance.progressCount_net.SetText(string.Format("[ 0 / {0} ]", propsToDownload.Count));
		instance.progressBar_load_net.fillAmount = 0f;
		instance.progressSize_load_net.SetText(string.Format("[ 0 / {0:#,0} MB ]", loadTotalSize / 1048576));
		instance.progressPercentage_load_net.SetText("0%");
		instance.progressItem_load_net.SetText("");
		instance.progressCount_load_net.SetText(string.Format("[ 0 / {0} ]", propsToLoad.Count));
		downloadItemsList.Clear();
		foreach (Transform item in downloadItemsContainer)
		{
			if (item != instance.downloadItemTemplate_net.transform)
			{
				UnityEngine.Object.Destroy(item.gameObject);
			}
		}
		if (!NetworkManager.IsClientOnly)
		{
			return;
		}
		SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
		if (localPlayer != null && localPlayer.isLateJoiner < 0)
		{
			if (downloadTotalSize > 20971520 || loadTotalSize > 41943040)
			{
				SessionPlayer.LocalPlayer.SetState(false, false, -1f, 1);
				NetworkManager.NetworkLog("You're connecting to " + NetworkManager.ServerName + "...");
			}
			else
			{
				NetworkManager.NetworkLog(SessionPlayer.LocalPlayer.playerName + " has joined the room.", true, SessionPlayer.LocalPlayer.playerIndex - 100);
				NetworkManager.NetworkLog("You have joined " + NetworkManager.ServerName + ".");
				SessionPlayer.LocalPlayer.SetState(false, false, -1f, 0);
			}
			SessionPlayer.LocalPlayer.isLateJoiner = 99;
		}
	}

	private void Update()
	{
		SessionPlayer hostPlayer = SessionPlayer.HostPlayer;
		SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
		float num = 0f;
		float num2 = 0f;
		int num3 = 0;
		int num4 = 0;
		foreach (Prop item in propsToLoad)
		{
			num += ((item.state <= 1f) ? 0f : ((item.state >= 2f) ? 1f : (item.state % 1f))) * (float)item.size;
			if (item.state >= 2f)
			{
				num3++;
			}
			if (propsToDownload.Contains(item))
			{
				num2 += ((item.state >= 1f) ? 1f : (item.state % 1f)) * (float)item.size;
				if (item.state >= 1f)
				{
					num4++;
				}
			}
		}
		float num5;
		if (loadTotalSize <= 0 && downloadTotalSize <= 0)
		{
			num5 = 1f;
		}
		else if (loadTotalSize <= 0)
		{
			num5 = ((downloadTotalSize > 0) ? (num2 / (float)downloadTotalSize) : 1f);
		}
		else if (downloadTotalSize <= 0)
		{
			num5 = ((loadTotalSize > 0) ? (num / (float)loadTotalSize) : 1f);
		}
		else
		{
			float num6 = ((loadTotalSize > 0) ? (num / (float)loadTotalSize) : 0f);
			num5 = ((downloadTotalSize > 0) ? (num2 / (float)downloadTotalSize) : 0f) * (2f / 3f) + num6 * (1f / 3f);
		}
		if (localPlayer != null && !localPlayer.isReadyLobby && localPlayer.readyProgress != num5 && (num5 % 1f == 0f || Time.unscaledTime - lastReadyProgressTime > 0.1f))
		{
			lastReadyProgressTime = Time.unscaledTime;
			localPlayer.SetState(NetworkServer.active, false, num5);
		}
		ForceMenuVisible = LevelManager.IsInitedOnce && (localPlayer == null || !localPlayer.isReadyLobby) && (loadTotalSize > 20971520 || downloadTotalSize > 10485760);
		bool flag = NetplayMenu.Instance != null && hostPlayer != null && localPlayer != null && !localPlayer.isReadyLobby && loadTotalSize > 0;
		if (container_net.gameObject.activeSelf != flag)
		{
			container_net.gameObject.SetActive(flag);
			playerSettingsContainer_net.gameObject.SetActive(!flag);
			hostTooltip_net.gameObject.SetActive(!flag);
			NetplayMenu.Instance.ToggleVoiceChatMenus(!flag);
		}
		if (!flag)
		{
			return;
		}
		foreach (Prop item2 in propsToDownload)
		{
			if (item2.state > 0f && item2.state < 1f && !downloadItemsList.Contains(item2))
			{
				PropDownloadProgress component = UnityEngine.Object.Instantiate(downloadItemTemplate_net, downloadItemsContainer).GetComponent<PropDownloadProgress>();
				component.prop = item2;
				component.gameObject.SetActive(true);
				downloadItemsList.Add(item2);
			}
		}
		float num7 = Time.unscaledTime - lastSpeedTime;
		if (num7 >= 0.5f)
		{
			float num8 = num2 - lastDownloadedSize;
			float num9 = ((num7 > 0f) ? (num8 / num7) : 0f);
			float num10 = 1f / 3f;
			lastDownloadSpeed = num10 * num9 + (1f - num10) * lastDownloadSpeed;
			lastDownloadedSize = num2;
			lastSpeedTime = Time.unscaledTime;
		}
		float num11 = ((downloadTotalSize > 0) ? (num2 / (float)downloadTotalSize) : 1f);
		progressBar_net.fillAmount = num11;
		progressSize_net.SetText(string.Format("[ {0:#,0} / {1:#,0} MB ]", num2 / 1048576f, downloadTotalSize / 1048576));
		progressPercentage_net.SetText(string.Format("{0}%", Mathf.RoundToInt(num11 * 100f)));
		progressSpeed_net.SetText(string.Format("{0:#,0.00} MB/s", lastDownloadSpeed / 1048576f));
		progressCount_net.SetText(string.Format("[ {0} / {1} ]", num4, propsToDownload.Count));
		float num12 = ((loadTotalSize > 0) ? (num / (float)loadTotalSize) : 1f);
		progressBar_load_net.fillAmount = num12;
		progressSize_load_net.SetText(string.Format("[ {0:#,0} / {1:#,0} MB ]", num / 1048576f, loadTotalSize / 1048576));
		progressPercentage_load_net.SetText(string.Format("{0}%", Mathf.RoundToInt(num12 * 100f)));
		progressItem_load_net.SetText(currentItemPath);
		progressCount_load_net.SetText(string.Format("[ {0} / {1} ]", num3, propsToLoad.Count));
	}

	private void LateUpdate()
	{
		if (!isSplash && LevelManager.IsLoaded && container_mini.gameObject.activeSelf)
		{
			container_mini.gameObject.SetActive(false);
		}
		if (!canvas.enabled && !ForceMenuVisible)
		{
			return;
		}
		if (isSplash && PlayerVRSetup.VREnabled && forceSplashFrames < 10)
		{
			Vector3 forward = PlayerVRSetup.PlayerCamera.transform.forward;
			forward.y = 0f;
			Vector3 position = PlayerVRSetup.PlayerCamera.transform.position + forward.normalized * (0.4f + Settings.MenuDistance * 0.5f);
			position.y = Mathf.Max(0.23f, PlayerVRSetup.PlayerCamera.transform.position.y - 0.15f);
			base.transform.position = position;
			Quaternion rotation = Quaternion.Euler(0f, PlayerVRSetup.PlayerCamera.transform.rotation.eulerAngles.y, 0f);
			base.transform.rotation = rotation;
			forceSplashFrames++;
			return;
		}
		_003C_003Ec__DisplayClass67_0 obj = default(_003C_003Ec__DisplayClass67_0);
		obj.transform = ((canvas.enabled || !MainMenu.Instance.container.activeSelf) ? base.transform : MainMenu.Instance.container.transform);
		Vector3 position2 = obj.transform.position;
		Quaternion rotation2 = obj.transform.rotation;
		float num = 0.4f + Settings.MenuDistance * 0.5f;
		Transform obj2 = PlayerVRSetup.PlayerCamera.transform;
		float num2 = obj2.position.y - 0.15f - obj.transform.position.y;
		if (Mathf.Abs(num2) > 0.1f)
		{
			float num3 = num2 - Mathf.Sign(num2) * 0.1f;
			_003CLateUpdate_003Eg__ApplyMovement_007C67_1(Vector3.up * num3, Mathf.Abs(num3), 0.1f, ref obj);
		}
		Vector3 vector = _003CLateUpdate_003Eg__ToXZ_007C67_0(obj2.position);
		Vector3 vector2 = _003CLateUpdate_003Eg__ToXZ_007C67_0(obj.transform.position);
		Vector3 vector3 = vector - vector2;
		float magnitude = vector3.magnitude;
		float num4 = magnitude - (num + 0.5f);
		float num5 = num - 0.04f - magnitude;
		if (num4 > 0f)
		{
			_003CLateUpdate_003Eg__ApplyMovement_007C67_1(vector3.normalized * num4, num4, 0.5f, ref obj);
		}
		else if (num5 > 0f)
		{
			_003CLateUpdate_003Eg__ApplyMovement_007C67_1(-vector3.normalized * num5, num5, 0.04f, ref obj);
		}
		Vector3 normalized = _003CLateUpdate_003Eg__ToXZ_007C67_0(obj2.forward).normalized;
		Vector3 normalized2 = (_003CLateUpdate_003Eg__ToXZ_007C67_0(obj.transform.position) - vector).normalized;
		float num6 = Vector3.Angle(normalized, normalized2);
		if (num6 > 30f)
		{
			magnitude = (_003CLateUpdate_003Eg__ToXZ_007C67_0(obj.transform.position) - vector).magnitude;
			Vector3 vector4 = Vector3.RotateTowards(normalized2, normalized, (num6 - 30f) * ((float)Math.PI / 180f), 0f);
			Vector3 vector5 = vector + Vector3.up * obj.transform.position.y + vector4.normalized * magnitude;
			if (num6 > 75f)
			{
				obj.transform.position = vector5;
			}
			else
			{
				Vector3 vector6 = Vector3.MoveTowards(obj.transform.position, vector5, (num6 - 30f) * ((float)Math.PI / 180f) * magnitude * 10f * Time.deltaTime);
				obj.transform.position = vector + Vector3.up * obj.transform.position.y + _003CLateUpdate_003Eg__ToXZ_007C67_0(vector6 - vector).normalized * magnitude;
			}
		}
		vector3 = _003CLateUpdate_003Eg__ToXZ_007C67_0(obj2.position) - _003CLateUpdate_003Eg__ToXZ_007C67_0(obj.transform.position);
		Quaternion quaternion = Quaternion.LookRotation(vector3, Vector3.up) * Quaternion.Euler(0f, 180f, 0f);
		Quaternion quaternion2 = Quaternion.Euler(0f, obj.transform.eulerAngles.y, 0f);
		float num7 = Quaternion.Angle(quaternion2, quaternion);
		if (num7 > 30f)
		{
			Quaternion quaternion3 = Quaternion.RotateTowards(quaternion2, quaternion, num7 - 30f);
			Vector3 euler = _003CLateUpdate_003Eg__ToXZ_007C67_0(obj.transform.eulerAngles);
			obj.transform.rotation = ((num7 > 75f) ? quaternion3 : Quaternion.Slerp(quaternion2, quaternion3, 20f * Time.deltaTime)) * Quaternion.Euler(euler);
		}
	}

	private void UpdateUI()
	{
		if (stepTotalSize == 0L)
		{
			progressBar.fillAmount = 0f;
			progressPercentage.SetText("");
			progressCount.SetText("");
			progressItem.SetText("");
			progressMessage.SetText("");
			progressSize.SetText("");
			progressBar_mini.fillAmount = 0f;
			progressPercentage_mini.SetText("");
			progressItem_mini.SetText("");
			progressCount_mini.SetText("");
			progressSize_mini.SetText("");
			return;
		}
		float num = (float)stepCurrentSize / (float)stepTotalSize;
		if (!LevelManager.IsLoaded && !panel.gameObject.activeSelf && stepTotalSize >= 20971520)
		{
			if (isSplash)
			{
				panel.gameObject.SetActive(true);
				canvas.enabled = true;
			}
			else
			{
				container_mini.gameObject.SetActive(true);
			}
		}
		if (isSplash)
		{
			progressBar.fillAmount = num;
			progressPercentage.SetText(string.Format("{0}%", Mathf.RoundToInt(num * 100f)));
			progressCount.SetText(string.Format("[ {0} / {1} ]", stepCurrentIndex, stepItemsTotal));
			progressItem.SetText(currentItemName);
			progressSize.SetText(string.Format("[ {0:#,0} MB / {1:#,0} MB ]", stepCurrentSize / 1048576, stepTotalSize / 1048576));
			if (progressMessage.text != currentMessage)
			{
				progressMessage.SetText(currentMessage);
			}
		}
		else
		{
			progressBar_mini.fillAmount = num;
			progressPercentage_mini.SetText(string.Format("{0}%", Mathf.RoundToInt(num * 100f)));
			progressItem_mini.SetText(currentItemName);
			progressCount_mini.SetText(string.Format("UGC:\t{0}  /  {1}", stepCurrentIndex, stepItemsTotal));
			progressSize_mini.SetText(string.Format("Size:\t{0:#,0} MB  /  {1:#,0} MB", stepCurrentSize / 1048576, stepTotalSize / 1048576));
		}
	}

	private IEnumerator EllipsisCoroutine()
	{
		string[] ellipsisStates = new string[5] { "Loading", "Loading.", "Loading..", "Loading...", "Loading..." };
		int ellipsisIndex = 0;
		float fillAmount = 1f;
		while (true)
		{
			yield return ellipsisWait;
			if (LevelManager.IsLoaded)
			{
				continue;
			}
			float obj = fillAmount;
			if (!1f.Equals(obj))
			{
				if (!0.85f.Equals(obj))
				{
					if (!0.9f.Equals(obj))
					{
						if (!0.95f.Equals(obj))
						{
							if (0.999f.Equals(obj))
							{
								fillAmount = 1f;
							}
						}
						else
						{
							fillAmount = 0.999f;
						}
					}
					else
					{
						fillAmount = 0.95f;
					}
				}
				else
				{
					fillAmount = 0.9f;
				}
			}
			else
			{
				fillAmount = 0.85f;
			}
			if (isSplash)
			{
				nowLoading.fillAmount = fillAmount;
				continue;
			}
			TextMeshProUGUI textMeshProUGUI = nowLoading_mini;
			int num = ellipsisIndex + 1;
			ellipsisIndex = num;
			textMeshProUGUI.SetText(ellipsisStates[num % 4]);
		}
	}

	public static void SetLoadedItem(string path)
	{
		if (loadingList.ContainsKey(path))
		{
			Prop prop = propsToLoad.FirstOrDefault((Prop prop2) => prop2.path == path);
			currentItemPath = ((prop != null) ? prop.name : null) ?? path;
			currentItemName = Regex.Replace(Path.GetFileNameWithoutExtension(path), "[\\-._ ][0-9a-f]{8}([\\-._ ]\\(\\d+\\))?$", "").Replace("_", " ");
			stepCurrentIndex++;
			stepCurrentSize += loadingList[path];
			LoadingProgressManager loadingProgressManager = instance;
			if ((object)loadingProgressManager != null)
			{
				loadingProgressManager.UpdateUI();
			}
		}
	}

	public static void SetLoadingList(Dictionary<string, long> list, int step = 0)
	{
		if (step == 0)
		{
			currentMessage = "[ Step 1 of 2 ]<size=5>\n\n</size>New UGC files detected.\nCaching for faster load times next session...";
		}
		else if (stepTotalSize >= 20971520)
		{
			currentMessage = "[ Step 2 of 2 ]<size=5>\n\n</size>Loading UGC for current level...";
		}
		else
		{
			currentMessage = "\nLoading UGC for current level...";
		}
		if ((bool)instance)
		{
			instance.progressBarBackground.color = ((step == 0 || stepTotalSize < 20971520) ? Color.white : new Color(0.6f, 1f, 0.83f));
		}
		stepCurrentIndex = 0;
		stepCurrentSize = 0L;
		currentItemPath = "";
		currentItemName = "";
		loadingList = list ?? new Dictionary<string, long>();
		stepItemsTotal = loadingList.Count;
		stepTotalSize = loadingList.Values.Sum();
		LoadingProgressManager loadingProgressManager = instance;
		if ((object)loadingProgressManager != null)
		{
			loadingProgressManager.UpdateUI();
		}
	}

	public static void AttachMiniLoadingUI(Transform parent)
	{
		instance.container_mini.SetParent(parent);
		instance.container_mini.localPosition = Vector3.zero;
		instance.container_mini.localRotation = Quaternion.identity;
		instance.container_mini.localScale = Vector3.one;
		instance.container_mini.anchoredPosition = Vector2.zero;
		instance.container_mini.sizeDelta = Vector2.zero;
	}

	[CompilerGenerated]
	internal static Vector3 _003CLateUpdate_003Eg__ToXZ_007C67_0(Vector3 vec)
	{
		return new Vector3(vec.x, 0f, vec.z);
	}

	[CompilerGenerated]
	private static void _003CLateUpdate_003Eg__ApplyMovement_007C67_1(Vector3 targetMove, float excess, float tolerance, ref _003C_003Ec__DisplayClass67_0 P_3)
	{
		P_3.transform.position += ((excess > tolerance * 5f) ? targetMove : (targetMove * 10f * Time.deltaTime));
	}
}
