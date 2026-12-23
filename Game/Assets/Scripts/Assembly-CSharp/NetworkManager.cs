using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Runtime.CompilerServices;
using System.Text.RegularExpressions;
using LiteNetLib4Mirror.Open.Nat;
using Mirror;
using Mirror.LiteNetLib4Mirror;
using UnityEngine;
using UnityEngine.SceneManagement;

public class NetworkManager : Mirror.NetworkManager
{
	private static readonly Dictionary<Guid, GameObject> customPrefabs = new Dictionary<Guid, GameObject>();

	private static readonly Dictionary<Guid, bool> compoundGuids = new Dictionary<Guid, bool>();

	[TupleElementNames(new string[] { "port", "tcp", "name" })]
	private static Queue<ValueTuple<int, bool, string>> portForwardingQueue = null;

	public static NetworkManager Instance;

	public static bool Listening;

	public static string Password = "";

	public static bool ServerIsHeadless;

	public static bool ServerAllowSnapshot;

	public static string ServerName;

	private NetworkConnection unreadyConn;

	private bool shouldConnect;

	private int tcpAttempts = -1;

	public static string Address
	{
		get
		{
			if (!LiteNetLib4MirrorTransport.Singleton.clientAddress.Contains(":"))
			{
				return LiteNetLib4MirrorTransport.Singleton.clientAddress;
			}
			return "[" + LiteNetLib4MirrorTransport.Singleton.clientAddress + "]";
		}
	}

	public static int Port
	{
		get
		{
			return LiteNetLib4MirrorTransport.Singleton.port;
		}
	}

	public static bool IsClientOnly
	{
		get
		{
			if (!NetworkServer.active)
			{
				return NetworkClient.active;
			}
			return false;
		}
	}

	public static bool IsSinglePlayer
	{
		get
		{
			if (NetworkServer.active)
			{
				return NetworkServer.connections.Count <= 1;
			}
			return false;
		}
	}

	public override void Awake()
	{
		if (dontDestroyOnLoad && Instance != null)
		{
			UnityEngine.Object.Destroy(base.gameObject);
			return;
		}
		Instance = this;
		Transport.activeTransport = transport;
		Mirror.NetworkManager.networkSceneName = "Main";
		ServerIsHeadless = GameManager.isHeadless;
		ServerAllowSnapshot = Settings.ServerAllowSnapshot;
		ServerName = (ServerIsHeadless ? Settings.ServerName.DefaultIfEmpty(Settings.PlayerName.DefaultIfEmpty("Player 1") + "'s Server") : (Settings.PlayerName.DefaultIfEmpty("Player 1") + "'s Room"));
		SceneManager.sceneLoaded += OnSceneLoaded;
	}

	public override void Start()
	{
		if (Application.isEditor)
		{
			LiteNetLib4MirrorTransport.Singleton.maxConnectAttempts = 100;
		}
		base.Start();
	}

	public override void OnStartServer()
	{
		NetworkServer.RegisterHandler<NetworkLogMessage>(OnServerNetworkLog, false);
		NetworkServer.RegisterHandler<SessionPlayerSyncMessage>(OnSessionPlayerSync, false);
		NetworkServer.RegisterHandler<SyncPropsMessage>(OnSyncPropsMessage, false);
	}

	public override void OnStartClient()
	{
		NetworkClient.RegisterHandler<ConnectionMessage>(OnConnectionMessage, false);
		NetworkClient.RegisterHandler<DisconnectionMessage>(OnDisconnectionMessage, false);
		NetworkClient.RegisterHandler<NetworkLogMessage>(OnClientNetworkLog, false);
		NetworkClient.RegisterHandler<SessionPlayerSyncMessage>(OnSessionPlayerSync, false);
		NetworkClient.RegisterHandler<SyncPropsMessage>(OnSyncPropsMessage, false);
	}

	public override void OnDestroy()
	{
		if (Transport.activeTransport.ServerActive())
		{
			Listening = false;
			WebServer.ServerStop();
			Transport.activeTransport.Shutdown();
		}
		base.OnDestroy();
	}

	public override void OnStopHost()
	{
		StopListen();
	}

	public override void OnStopClient()
	{
		ServerIsHeadless = GameManager.isHeadless;
		ServerAllowSnapshot = Settings.ServerAllowSnapshot;
		LabelData.Reset();
		SessionPlayer.Reset();
		LevelManager.ReloadLevel(false);
	}

	public static void DeferredConnection()
	{
		if (Instance.shouldConnect)
		{
			Instance.StartClient();
		}
		else if (!NetworkServer.active && !NetworkClient.active)
		{
			Instance.StartHost();
		}
		Instance.shouldConnect = false;
	}

	public void TryConnection()
	{
		shouldConnect = true;
		RemoteCoreManager.LoadCRCWhitelist();
		StopHost();
	}

	public static void StartListen()
	{
		if (!Transport.activeTransport.ServerActive())
		{
			Listening = true;
			Mirror.NetworkManager.networkSceneName = "Main";
			LiteNetLib4MirrorTransport.Singleton.port = (ushort)Settings.ServerPort;
			ForwardPort(Port, Application.productName);
			Transport.activeTransport.ServerStart();
			WebServer.ServerStart();
			Retroarch.SetHostMode(true);
			RemoteCoreManager.LoadCRCWhitelist();
			NetworkLog("You're hosting.");
			ServerInfo.Init();
		}
	}

	public static void StopListen()
	{
		if (Transport.activeTransport.ServerActive() && Listening)
		{
			Instance.StartCoroutine(StopListenCoroutine());
		}
	}

	private static IEnumerator StopListenCoroutine()
	{
		Listening = false;
		if (SessionPlayer.PlayersCount > 1)
		{
			DoorAudio.Play(DoorAudio.Sound.Left);
		}
		NetworkLog("You've stopped hosting.");
		NetworkLog(ServerName + " has stopped hosting.", true, -100);
		yield return null;
		foreach (KeyValuePair<int, SessionPlayer> player in SessionPlayer.Players)
		{
			if (player.Key > 0)
			{
				player.Value.conn.Disconnect();
			}
		}
		yield return null;
		yield return null;
		Transport.activeTransport.ServerStop();
		WebServer.ServerStop();
		Retroarch.SetHostMode(false);
	}

	public override void OnServerConnect(NetworkConnection conn)
	{
		SessionPlayer.AddPlayer(conn);
	}

	public override void OnServerDisconnect(NetworkConnection conn)
	{
		SessionPlayer.RemovePlayer(conn);
		base.OnServerDisconnect(conn);
	}

	public override void OnServerSceneChanged(string sceneName)
	{
		UnreadyAllPlayers();
	}

	public override void OnClientChangeScene(string newSceneName, SceneOperation sceneOperation, bool customHandling)
	{
		UnreadyAllPlayers();
	}

	private void UnreadyAllPlayers()
	{
		foreach (SessionPlayer value in SessionPlayer.Players.Values)
		{
			value.isReadyLobby = false;
			value.readyProgress = 0f;
			NetworkPlayer networkPlayer = value.networkPlayer;
			if ((object)networkPlayer != null)
			{
				networkPlayer.SetNotReady();
			}
		}
	}

	public override void OnClientSceneChanged(NetworkConnection conn)
	{
	}

	public override void OnServerReady(NetworkConnection conn)
	{
		base.OnServerReady(conn);
		NetworkPlayer component;
		if ((bool)conn.identity && conn.identity.GetComponent<NetworkPlayer>(out component))
		{
			component.NetworkisReady = true;
		}
	}

	public void SetPlayerReady()
	{
		if (!ClientScene.ready)
		{
			ClientScene.Ready(unreadyConn);
		}
		if (!unreadyConn.identity)
		{
			ClientScene.AddPlayer(unreadyConn);
		}
	}

	public override void OnServerAddPlayer(NetworkConnection conn)
	{
		GameObject gameObject = UnityEngine.Object.Instantiate(playerPrefab);
		gameObject.GetComponent<NetworkPlayer>().NetworkisReady = true;
		NetworkServer.AddPlayerForConnection(conn, gameObject);
	}

	private void OnConnectionMessage(NetworkConnection conn, ConnectionMessage msg)
	{
		SessionPlayer.AddPlayer(conn, msg);
	}

	private void OnDisconnectionMessage(NetworkConnection conn, DisconnectionMessage msg)
	{
		SessionPlayer.RemovePlayer(conn, msg);
	}

	public override void OnClientConnect(NetworkConnection conn)
	{
		unreadyConn = conn;
		InventoryMenu.ReloadInventory();
		foreach (Guid key in customPrefabs.Keys)
		{
			ClientScene.prefabs.Remove(key);
			ClientScene.UnregisterSpawnHandler(key);
		}
		customPrefabs.Clear();
		foreach (Prop prop in PropManager.Props)
		{
			RegisterProp(prop);
		}
		ClientScene.RegisterPrefab(Resources.Load<GameObject>("Prefabs/NetworkCable"));
	}

	public static void RegisterProp(Prop prop)
	{
		if (!(((prop != null) ? prop.prefab : null) == null) && !customPrefabs.ContainsKey(prop.guid))
		{
			if (!customPrefabs.ContainsValue(prop.prefab))
			{
				ClientScene.RegisterPrefab(prop.prefab, SpawnCustom, UnSpawnCustom);
			}
			customPrefabs.Add(prop.guid, prop.prefab);
		}
	}

	public static void UnregisterProp(Prop prop)
	{
		customPrefabs.Remove(prop.guid);
		if ((bool)((prop != null) ? prop.prefab : null))
		{
			ClientScene.UnregisterPrefab(prop.prefab);
		}
		else
		{
			ClientScene.prefabs.Remove(prop.guid);
		}
	}

	public override void OnClientDisconnect(NetworkConnection conn)
	{
		unreadyConn = null;
		PropManager.ReloadLocalProps();
		MainMenu.ShowNetplayMenu(true);
		NetworkLog((!conn.isAuthenticated) ? string.Format("Could not connect to host. Ask if they've forwarded TCP and UDP ports from {0} to {1}, and allowed EmuVR and Retroarch in their firewall settings.", Port, Port + 30) : (NetworkPlayer.Instance ? "You left the server." : "You've disconnected."));
		base.OnClientDisconnect(conn);
	}

	public static void NetworkLog(string text, bool transmit = false, int playerIndex = -999)
	{
		if (!transmit || (playerIndex == 0 && NetworkServer.active))
		{
			NetplayMenu.NetworkLog(text);
		}
		else if (NetworkServer.active)
		{
			OnServerNetworkLog(null, new NetworkLogMessage
			{
				playerIndex = playerIndex,
				text = text
			});
		}
		else
		{
			NetworkClient.Send(new NetworkLogMessage
			{
				playerIndex = playerIndex,
				text = text
			});
		}
	}

	private static void OnServerNetworkLog(NetworkConnection conn, NetworkLogMessage msg)
	{
		foreach (KeyValuePair<int, SessionPlayer> player in SessionPlayer.Players)
		{
			if ((msg.playerIndex >= 0 && player.Key == msg.playerIndex) || (msg.playerIndex < 0 && player.Key != msg.playerIndex + 100))
			{
				if (player.Key == 0 && NetworkServer.active)
				{
					NetworkLog(msg.text);
				}
				else
				{
					player.Value.conn.Send(msg);
				}
			}
		}
	}

	private static void OnClientNetworkLog(NetworkConnection conn, NetworkLogMessage msg)
	{
		NetworkLog(msg.text);
	}

	private static void OnSessionPlayerSync(NetworkConnection conn, SessionPlayerSyncMessage msg)
	{
		SessionPlayer.SyncState(msg);
	}

	private static void OnSyncPropsMessage(NetworkConnection conn, SyncPropsMessage msg)
	{
		SessionPlayer.SyncPropState(msg);
	}

	public static void BanPlayer(SessionPlayer player)
	{
		Settings.BannedPlayers = Settings.BannedPlayers + player.playerName + "," + DateTime.Now.ToString("yyyyMMdd_HHmmss") + "," + player.deviceIdentifier + "," + player.addressIdentifier + "|";
	}

	public static void UnbanPlayer(string name, string device, string address)
	{
		Settings.BannedPlayers = Regex.Replace(Settings.BannedPlayers, "[^|]+(" + device + ",[^|]*\\||" + address + "\\|)", "");
		NetworkLog(name + " was unbanned.");
		NetplayMenu.PopulateBansList();
	}

	public static List<string[]> GetBannedList()
	{
		List<string[]> list = new List<string[]>();
		string[] array = Settings.BannedPlayers.Split('|');
		for (int i = 0; i < array.Length; i++)
		{
			string[] array2 = array[i].Split(',');
			DateTime result;
			if (array2.Length == 4 && !string.IsNullOrEmpty(array2[0]) && !string.IsNullOrEmpty(array2[1]) && !string.IsNullOrEmpty(array2[2]) && !string.IsNullOrEmpty(array2[3]) && DateTime.TryParseExact(array2[1], "yyyyMMdd_HHmmss", CultureInfo.InvariantCulture, DateTimeStyles.None, out result))
			{
				array2[1] = result.ToString("g", Settings.DefaultCulture);
				list.Add(array2);
			}
		}
		return list;
	}

	public static GameObject SpawnCustom(Vector3 position, Guid assetId)
	{
		bool value = false;
		if (!compoundGuids.TryGetValue(assetId, out value))
		{
			value = customPrefabs[assetId].GetComponent<CompoundObject>() != null;
			compoundGuids[assetId] = value;
		}
		return UnityEngine.Object.Instantiate(customPrefabs[assetId], position, Quaternion.identity, value ? NetworkSpawner.SpawnContainer : null);
	}

	public static void UnSpawnCustom(GameObject obj)
	{
		UnityEngine.Object.Destroy(obj);
	}

	public static bool GetCustomPrefab(Guid assetId, out GameObject prefab)
	{
		prefab = null;
		if (customPrefabs.TryGetValue(assetId, out prefab))
		{
			return prefab != null;
		}
		return false;
	}

	public static void HandleTCPAttempt(bool success)
	{
		if (success)
		{
			Instance.tcpAttempts = 0;
		}
		else if (Instance.tcpAttempts >= 0)
		{
			Instance.tcpAttempts++;
		}
		if (Instance.tcpAttempts == 2)
		{
			Instance.tcpAttempts = 0;
			WebServer.ServerRestart();
		}
	}

	public static void ForwardPort(int port, string name = null)
	{
		if (portForwardingQueue == null)
		{
			portForwardingQueue = new Queue<ValueTuple<int, bool, string>>();
			CoroutineManager.Start(HandlePortForwarding());
		}
		portForwardingQueue.Enqueue(new ValueTuple<int, bool, string>(port, true, name));
		portForwardingQueue.Enqueue(new ValueTuple<int, bool, string>(port, false, name));
	}

	private static IEnumerator HandlePortForwarding()
	{
		yield return null;
		while (true)
		{
			if (portForwardingQueue == null)
			{
				yield break;
			}
			if (portForwardingQueue.Count <= 0)
			{
				break;
			}
			ValueTuple<int, bool, string> valueTuple = portForwardingQueue.Dequeue();
			LiteNetLib4MirrorUtils.ForwardPort((ushort)valueTuple.Item1, (!valueTuple.Item2) ? NetworkProtocolType.Udp : NetworkProtocolType.Tcp, valueTuple.Item3);
			yield return new WaitForSeconds(0.1f);
		}
		portForwardingQueue = null;
	}

	public override void OnApplicationQuit()
	{
		if (Listening)
		{
			StopListen();
		}
		if (NetworkClient.isConnected)
		{
			StopClient();
		}
		if (NetworkServer.active)
		{
			StopServer();
		}
		WebServer.ServerStop();
		LiteNetLib4MirrorUtils.ReleasePorts();
	}
}
