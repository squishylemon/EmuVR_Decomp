using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using Mirror;
using UnityEngine;
using UnityEngine.SceneManagement;

public class LevelManager : MonoBehaviour
{
	public class TempCustomLevelData
	{
		public HashSet<string> unselectableHashes = new HashSet<string>();

		public HashSet<string> keepPositionIds = new HashSet<string>();

		public HashSet<string> prevHashes = new HashSet<string>();

		public HashSet<string> hashes = new HashSet<string>();

		public HashSet<string> ids = new HashSet<string>();

		public bool hasCeiling = true;

		public bool hasFloorLimit = true;

		public bool hasBackyard = true;

		public string values = "";
	}

	public GameObject loadingBackground;

	public static bool IsLoaded;

	public static bool IsInitedOnce;

	public static float levelLoadedFrame = -1f;

	private static string level = "Bedroom";

	private static List<string> preloadPropHashes;

	private static Material skyboxBlack;

	public static TempCustomLevelData TempCustomLevel = new TempCustomLevelData();

	private static bool firstLoad = true;

	public static bool JustLoadedLevel
	{
		get
		{
			if (!(levelLoadedFrame <= 0f))
			{
				return (float)Time.frameCount - levelLoadedFrame < (float)(NetworkServer.active ? 60 : 600);
			}
			return true;
		}
	}

	private void Awake()
	{
		IsLoaded = false;
		levelLoadedFrame = -1f;
		loadingBackground.SetActive(true);
	}

	private void Start()
	{
		if (!skyboxBlack)
		{
			skyboxBlack = new Material(Resources.Load<Material>("Materials/Skybox_Black"));
		}
		RenderSettings.skybox = skyboxBlack;
		NetworkManager.DeferredConnection();
		if (NetworkClient.isConnected)
		{
			StartCoroutine(LoadLevel());
		}
	}

	private IEnumerator LoadLevel()
	{
		while (!PropManager.IsReady)
		{
			yield return null;
		}
		if (preloadPropHashes == null)
		{
			preloadPropHashes = LevelSerializer.GetPreloadHashes();
		}
		object obj;
		if (!NetworkServer.active)
		{
			SessionPlayer hostPlayer = SessionPlayer.HostPlayer;
			obj = ((hostPlayer != null) ? (from item in hostPlayer.remotePropStates
				where item.Value >= 2f
				select item.Key).ToList() : null);
		}
		else
		{
			obj = preloadPropHashes;
		}
		List<string> preloadHashes = (List<string>)obj;
		while (MainMenu.Instance == null)
		{
			yield return null;
		}
		TempCustomLevelHackyEasterEgg(preloadHashes, true);
		LoadingProgressManager.InitProgress(preloadHashes);
		if (preloadHashes != null && preloadHashes.Count > 0)
		{
			CoroutineManager.Job job = CoroutineManager.StartJob(PropManager.LoadByHashes(preloadHashes, NetworkServer.active ? 100 : 5));
			while (!job.isDone)
			{
				yield return null;
			}
		}
		while (!NetworkServer.active && !SessionPlayer.IsHostReady)
		{
			yield return null;
		}
		while (!PropManager.IsReady)
		{
			yield return null;
		}
		AsyncOperation sceneOperation = SceneManager.LoadSceneAsync(level, new LoadSceneParameters(LoadSceneMode.Additive));
		while (!sceneOperation.isDone)
		{
			yield return null;
		}
		Scene sceneByName = SceneManager.GetSceneByName(level);
		Scene activeScene = SceneManager.GetActiveScene();
		SceneManager.SetActiveScene(sceneByName);
		Material skybox = new Material(RenderSettings.skybox);
		SceneManager.SetActiveScene(activeScene);
		RenderSettings.skybox = skybox;
		SkyManager.Instance.ForceUpdate();
		TempCustomLevelHackyEasterEgg(preloadHashes, false);
		ReflectionProbeManager.InitProbes();
		GameObject[] array = GameObject.FindGameObjectsWithTag("EditorOnly");
		for (int num = 0; num < array.Length; num++)
		{
			Object.DestroyImmediate(array[num]);
		}
		new List<Collider>();
		array = sceneByName.GetRootGameObjects();
		for (int num = 0; num < array.Length; num++)
		{
			Collider[] componentsInChildren = array[num].GetComponentsInChildren<Collider>();
			for (int num2 = 0; num2 < componentsInChildren.Length; num2++)
			{
				ObiCompoundCollider.AddCollider(componentsInChildren[num2]);
			}
		}
		NetworkManager.Instance.SetPlayerReady();
		IsLoaded = true;
		levelLoadedFrame = Time.frameCount;
		yield return null;
		yield return null;
		loadingBackground.SetActive(false);
		IsInitedOnce = true;
	}

	public static void ReloadLevel(bool networkMode = true)
	{
		Retroarch.CloseAll();
		if (networkMode)
		{
			preloadPropHashes = LevelSerializer.GetPreloadHashes();
			SessionPlayer hostPlayer = SessionPlayer.HostPlayer;
			if (hostPlayer != null)
			{
				hostPlayer.SetPropState(preloadPropHashes.ToArray(), null, null, 2f);
			}
			foreach (string hash in TempCustomLevel.hashes)
			{
				if (!preloadPropHashes.Contains(hash))
				{
					SessionPlayer hostPlayer2 = SessionPlayer.HostPlayer;
					if (hostPlayer2 != null)
					{
						hostPlayer2.SetPropState(null, null, hash, 1f);
					}
				}
			}
			NetworkManager.Instance.ServerChangeScene("Main");
		}
		else
		{
			preloadPropHashes = null;
			SceneManager.LoadScene("Main");
		}
	}

	private static void TempCustomLevelHackyEasterEgg(List<string> preloadHashes, bool preLoading)
	{
		if (preLoading)
		{
			TempCustomLevel.prevHashes = new HashSet<string>(TempCustomLevel.hashes);
			TempCustomLevel.unselectableHashes.Clear();
			TempCustomLevel.hashes.Clear();
			TempCustomLevel.ids.Clear();
			TempCustomLevel.hasCeiling = true;
			TempCustomLevel.hasFloorLimit = true;
			TempCustomLevel.hasBackyard = true;
			TempCustomLevel.values = "";
			{
				foreach (string preloadHash in preloadHashes)
				{
					Prop prop;
					if (!PropManager.GetProp(preloadHash, out prop))
					{
						continue;
					}
					string text = prop.remotePath ?? prop.path;
					if (text.Contains("temp_level_stopgap"))
					{
						Match match = Regex.Match(Path.GetFileNameWithoutExtension(text), "temp_level_stopgap_([0-9a-zA-Z]*)\\]?$");
						string text2 = (match.Success ? match.Groups[1].Value.ToLower() : "");
						if (!text2.Contains('0'))
						{
							TempCustomLevel.unselectableHashes.Add(prop.hash);
						}
						if (text2.Contains('3'))
						{
							TempCustomLevel.hasCeiling = false;
						}
						if (text2.Contains('8') || text2.Contains('9'))
						{
							TempCustomLevel.hasBackyard = false;
						}
						if (text2.Contains('a'))
						{
							TempCustomLevel.keepPositionIds.Add(prop.id);
						}
						if (text2.Contains('b'))
						{
							TempCustomLevel.hasFloorLimit = false;
						}
						TempCustomLevel.values += text2;
						TempCustomLevel.hashes.Add(prop.hash);
						TempCustomLevel.ids.Add(prop.id);
					}
				}
				return;
			}
		}
		if (TempCustomLevel.values != null)
		{
			Dictionary<char, string[]> dictionary = new Dictionary<char, string[]>();
			dictionary['1'] = new string[2] { "/Room/Furniture", "/Room/Wall Clock" };
			dictionary['2'] = new string[8] { "/Walls/wall (Right)", "/Walls/wall (Back)", "/Walls/wall (Left)", "/Walls/windowed_wall (Front)", "/Walls/Backside Shadow", "/Walls/Navigation Obstacles", "/Room/Wall Clock", "/Posters" };
			dictionary['3'] = new string[2] { "/Walls/Floor", "/Walls/Ceiling" };
			dictionary['4'] = new string[1] { "/Room/Door" };
			dictionary['5'] = new string[2] { "/Room/Fan", "/Room/Light Switch" };
			dictionary['6'] = new string[1] { "/Room/Light Switch" };
			dictionary['7'] = new string[4] { "/Walls/Window", "/Walls/Blinds", "/Sky/Window Light", "/Sky/Moon" };
			dictionary['8'] = new string[2] { "/Backyard", "/Walls/Reflection Probe [Outdoors]" };
			dictionary['9'] = new string[1] { "/Sky" };
			foreach (KeyValuePair<char, string[]> item in dictionary)
			{
				if (!TempCustomLevel.values.Contains(item.Key))
				{
					continue;
				}
				string[] value = item.Value;
				for (int i = 0; i < value.Length; i++)
				{
					GameObject obj = GameObject.Find(value[i]);
					if ((object)obj != null)
					{
						obj.SetActive(false);
					}
				}
			}
		}
		if (TempCustomLevel.values.Contains('2') && TempCustomLevel.values.Contains('3'))
		{
			GameObject obj2 = GameObject.Find("/Walls/Reflection Probe [Main]");
			if ((object)obj2 != null)
			{
				obj2.SetActive(false);
			}
		}
		if (TempCustomLevel.values.Contains('9'))
		{
			RenderSettings.skybox.EnableKeyword("_SUNDISK_NONE");
		}
		if (GameManager.isHeadless)
		{
			return;
		}
		if (!TempCustomLevel.prevHashes.SetEquals(TempCustomLevel.hashes))
		{
			PlayerController.ResetHeightAndScale();
			LevelSerializer.LoadPlayerPosition(LevelSerializer.playerPositionZero);
			if (!firstLoad)
			{
				MainMenu instance = MainMenu.Instance;
				if ((object)instance != null)
				{
					instance.SetVisible(true, true);
				}
			}
		}
		else if (TempCustomLevel.values != null)
		{
			LevelSerializer.LoadPlayerPosition();
		}
		firstLoad = false;
	}
}
