using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using Mirror;
using UnityEngine;

[SelectionBase]
public class RandomSystemSpawner : NetworkBehaviour
{
	public int gameCount;

	public bool system;

	public GameObject connectedScreen;

	public Transform gameSpawner;

	public string forceMedium;

	public GameObject replaceThis;

	private int spawnSettings = -1;

	private KeyValuePair<string, List<string>> medium;

	private static bool inited = false;

	private static List<string> scannedMedia;

	private static Dictionary<string, List<string>> games = new Dictionary<string, List<string>>();

	private void Awake()
	{
		Renderer[] componentsInChildren = GetComponentsInChildren<Renderer>();
		for (int i = 0; i < componentsInChildren.Length; i++)
		{
			UnityEngine.Object.Destroy(componentsInChildren[i].gameObject);
		}
	}

	private static void Init()
	{
		if (inited)
		{
			return;
		}
		inited = true;
		scannedMedia = (from media in GamesManager.FindScannedMedia()
			where PropManager.FindMedium(media).state == 2f && !PropManager.FindCompatibleSystems(media)[0].id.StartsWith("ugc_")
			orderby Guid.NewGuid()
			select media).ToList();
		games.Clear();
		foreach (string scannedMedium in scannedMedia)
		{
			games.Add(scannedMedium, (from game in GamesManager.FindGamesOfMedium(scannedMedium)
				orderby Guid.NewGuid()
				select game.path).ToList());
		}
	}

	public override void OnStartClient()
	{
		if (!base.isClientOnly)
		{
			PlayerVRSetup.Instance.StartCoroutine(Load());
		}
	}

	private IEnumerator Load()
	{
		while (!PropManager.IsReady)
		{
			yield return null;
		}
		Init();
		if (!base.gameObject.activeSelf)
		{
			yield break;
		}
		bool selfDestruct = replaceThis != null && UnityEngine.Random.value < 0.333f;
		medium = default(KeyValuePair<string, List<string>>);
		if (!string.IsNullOrEmpty(forceMedium))
		{
			medium = games.Where((KeyValuePair<string, List<string>> medium) => medium.Key == forceMedium).FirstOrDefault();
			if (!string.IsNullOrEmpty(medium.Key))
			{
				games.Remove(medium.Key);
			}
			else
			{
				selfDestruct = true;
			}
		}
		else
		{
			yield return null;
		}
		if (selfDestruct)
		{
			base.gameObject.SetActive(false);
		}
		else if (replaceThis != null)
		{
			replaceThis.SetActive(false);
		}
		if (spawnSettings == -1 && !LevelSerializer.WillLoadLevel())
		{
			spawnSettings = Settings.StartSpawn;
		}
		yield return null;
		PlayerVRSetup.Instance.StartCoroutine(Spawn());
		yield return null;
		yield return null;
		base.gameObject.SetActive(false);
		inited = false;
	}

	private IEnumerator Spawn()
	{
		if (spawnSettings < 2 || (games.Count <= 0 && gameCount >= 0 && string.IsNullOrEmpty(medium.Key)))
		{
			yield break;
		}
		if (gameCount < 0)
		{
			if (scannedMedia.Count <= 0)
			{
				base.gameObject.SetActive(false);
				yield break;
			}
			string text = scannedMedia.Last();
			scannedMedia.Remove(text);
			medium = new KeyValuePair<string, List<string>>(text, null);
		}
		else if (string.IsNullOrEmpty(medium.Key))
		{
			medium = games.Last();
			games.Remove(medium.Key);
		}
		if (system)
		{
			GameSystem component = UnityEngine.Object.Instantiate(PropManager.FindCompatibleSystems(medium.Key)[0].prefab).GetComponent<GameSystem>();
			Selectable component2 = component.GetComponent<Selectable>();
			if (gameCount >= 0)
			{
				string text2 = medium.Value.Last();
				medium.Value.Remove(text2);
				if (medium.Value.Count <= 0)
				{
					games.Remove(medium.Key);
				}
				component.SetStartingGame(text2);
			}
			if ((bool)component.GetComponent<GenericSystem>())
			{
				component.NetworksystemName = medium.Key;
			}
			if (connectedScreen != null && component.HasAvCableSocket)
			{
				component.Screen = connectedScreen;
			}
			component.transform.position = base.transform.position;
			component.transform.rotation = base.transform.rotation * Quaternion.Inverse(Quaternion.Euler(component2.grabRotation));
			NetworkServer.Spawn(component.gameObject);
		}
		if (spawnSettings < 3)
		{
			yield break;
		}
		yield return null;
		if (!(gameSpawner != null))
		{
			yield break;
		}
		for (int i = 0; i < gameCount; i++)
		{
			if (!system)
			{
				if (games.Count <= 0)
				{
					break;
				}
				medium = games.OrderBy((KeyValuePair<string, List<string>> item) => Guid.NewGuid()).Last();
			}
			if (medium.Value.Count <= 0)
			{
				break;
			}
			string text3 = medium.Value.Last();
			medium.Value.Remove(text3);
			if (medium.Value.Count <= 0)
			{
				games.Remove(medium.Key);
			}
			GameMedium gameMedium = GamesManager.GetMedium(text3);
			Selectable component3 = gameMedium.GetComponent<Selectable>();
			gameMedium.transform.position = gameSpawner.position + Vector3.up * i * 0.05f;
			gameMedium.transform.rotation = Quaternion.Euler(UnityEngine.Random.onUnitSphere * 25f) * gameSpawner.rotation * Quaternion.Inverse(Quaternion.Euler(component3.grabRotation));
			NetworkServer.Spawn(gameMedium.gameObject);
		}
	}

	private void MirrorProcessed()
	{
	}
}
