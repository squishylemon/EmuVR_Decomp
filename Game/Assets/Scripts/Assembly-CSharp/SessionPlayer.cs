using System.Collections.Generic;
using System.Linq;
using Mirror;
using UnityEngine;

public class SessionPlayer
{
	public static SessionPlayer LocalPlayer;

	public static Dictionary<int, SessionPlayer> Players = new Dictionary<int, SessionPlayer>();

	private static bool[] playerSlots = new bool[100];

	private static Dictionary<string, float> lastPropSyncTimes = new Dictionary<string, float>();

	public int playerIndex = -1;

	public bool isReadyLobby;

	public float readyProgress;

	public int isLateJoiner = -1;

	public string playerName;

	public string deviceIdentifier;

	public string addressIdentifier;

	public NetworkPlayer networkPlayer;

	public NetworkConnection conn;

	private bool isLocalPlayer;

	public Dictionary<string, float> remotePropStates = new Dictionary<string, float>();

	public static int PlayersCount
	{
		get
		{
			return Players.Count - (NetworkManager.ServerIsHeadless ? 1 : 0);
		}
	}

	public static bool IsReady
	{
		get
		{
			SessionPlayer localPlayer = LocalPlayer;
			bool? obj;
			if (localPlayer == null)
			{
				obj = null;
			}
			else
			{
				NetworkPlayer obj2 = localPlayer.networkPlayer;
				obj = (((object)obj2 != null) ? new bool?(obj2.isReady) : ((bool?)null));
			}
			return obj ?? false;
		}
	}

	public static SessionPlayer HostPlayer
	{
		get
		{
			if (!Players.ContainsKey(0))
			{
				return null;
			}
			return Players[0];
		}
	}

	public static bool IsHostReady
	{
		get
		{
			SessionPlayer hostPlayer = HostPlayer;
			if (hostPlayer == null)
			{
				return false;
			}
			return hostPlayer.isReadyLobby;
		}
	}

	public static void AddPlayer(NetworkConnection conn, ConnectionMessage msgToClient = null)
	{
		SessionPlayer sessionPlayer = new SessionPlayer();
		if (msgToClient == null)
		{
			for (int i = 0; i < playerSlots.Length; i++)
			{
				if (!playerSlots[i])
				{
					playerSlots[i] = true;
					sessionPlayer.playerIndex = i;
					break;
				}
			}
			Authenticator.AuthenticationData authenticationData = (Authenticator.AuthenticationData)conn.authenticationData;
			sessionPlayer.conn = conn;
			sessionPlayer.isLocalPlayer = sessionPlayer.playerIndex == 0 && NetworkServer.active;
			sessionPlayer.playerName = authenticationData.name.DefaultIfEmpty("Player " + (sessionPlayer.playerIndex + ((!NetworkManager.ServerIsHeadless) ? 1 : 0)));
			sessionPlayer.deviceIdentifier = authenticationData.deviceIdentifier;
			sessionPlayer.addressIdentifier = conn.address.GetStableHashCode().ToString();
			if (sessionPlayer.playerIndex == 0)
			{
				foreach (Prop prop in PropManager.Props)
				{
					if (prop.IsUGC && prop.state > 0f)
					{
						sessionPlayer.remotePropStates[prop.hash] = prop.state;
					}
				}
			}
			foreach (NetworkConnectionToClient value in NetworkServer.connections.Values)
			{
				if (value.connectionId > 0)
				{
					ConnectionMessage obj = new ConnectionMessage
					{
						playerIndex = sessionPlayer.playerIndex,
						isReadyLobby = sessionPlayer.isReadyLobby,
						isLocalPlayer = (sessionPlayer.conn == value),
						playerName = sessionPlayer.playerName,
						deviceIdentifier = sessionPlayer.deviceIdentifier
					};
					Dictionary<string, float> dictionary = sessionPlayer.remotePropStates;
					obj.spawnedPropHashes = ((dictionary != null) ? dictionary.Keys.ToArray() : null);
					Dictionary<string, float> dictionary2 = sessionPlayer.remotePropStates;
					obj.spawnedPropStates = ((dictionary2 != null) ? dictionary2.Values.ToArray() : null);
					value.Send(obj);
				}
			}
			foreach (SessionPlayer value2 in Players.Values)
			{
				ConnectionMessage obj2 = new ConnectionMessage
				{
					playerIndex = value2.playerIndex,
					isReadyLobby = value2.isReadyLobby,
					readyProgress = value2.readyProgress,
					playerName = value2.playerName,
					deviceIdentifier = value2.deviceIdentifier
				};
				Dictionary<string, float> dictionary3 = value2.remotePropStates;
				obj2.spawnedPropHashes = ((dictionary3 != null) ? dictionary3.Keys.ToArray() : null);
				Dictionary<string, float> dictionary4 = value2.remotePropStates;
				obj2.spawnedPropStates = ((dictionary4 != null) ? dictionary4.Values.ToArray() : null);
				conn.Send(obj2);
			}
			WebServer.PlayerJoinedWebhook(sessionPlayer.playerName);
			NetworkManager.HandleTCPAttempt(true);
			if (sessionPlayer.playerIndex > 0)
			{
				ServerInfo.UpdateVisitor(sessionPlayer);
			}
		}
		else
		{
			sessionPlayer.playerIndex = msgToClient.playerIndex;
			sessionPlayer.playerName = msgToClient.playerName;
			sessionPlayer.deviceIdentifier = msgToClient.deviceIdentifier;
			sessionPlayer.isLocalPlayer = msgToClient.isLocalPlayer && !NetworkServer.active;
			sessionPlayer.isReadyLobby = msgToClient.isReadyLobby;
			sessionPlayer.readyProgress = msgToClient.readyProgress;
			sessionPlayer.remotePropStates = msgToClient.spawnedPropHashes.Zip(msgToClient.spawnedPropStates, (string hash, float state) => new { hash, state }).ToDictionary(pair => pair.hash, pair => pair.state);
		}
		if (sessionPlayer.isLocalPlayer)
		{
			LocalPlayer = sessionPlayer;
		}
		Players.Add(sessionPlayer.playerIndex, sessionPlayer);
		if (msgToClient == null)
		{
			return;
		}
		if (sessionPlayer.isLocalPlayer)
		{
			if (!NetworkServer.active)
			{
				List<Prop> source = PropManager.Props.Where((Prop p) => p.IsUGC && p.state >= 1f).ToList();
				string[] hashes = source.Select((Prop p) => p.hash).ToArray();
				float[] states = source.Select((Prop p) => p.state).ToArray();
				sessionPlayer.SetPropState(hashes, states);
			}
		}
		else
		{
			sessionPlayer.remotePropStates = msgToClient.spawnedPropHashes.Zip(msgToClient.spawnedPropStates, (string hash, float state) => new { hash, state }).ToDictionary(pair => pair.hash, pair => pair.state);
		}
	}

	public static void RemovePlayer(NetworkConnection conn, DisconnectionMessage msg = null)
	{
		SessionPlayer sessionPlayer = ((msg != null) ? Players.GetValueOrDefault(msg.playerIndex) : Players.Values.FirstOrDefault((SessionPlayer p) => p.conn == conn));
		if (!sessionPlayer)
		{
			return;
		}
		playerSlots[sessionPlayer.playerIndex] = false;
		Players.Remove(sessionPlayer.playerIndex);
		if (msg == null)
		{
			foreach (KeyValuePair<int, NetworkConnectionToClient> connection in NetworkServer.connections)
			{
				if (connection.Key > 0 && connection.Value != sessionPlayer.conn)
				{
					connection.Value.Send(new DisconnectionMessage
					{
						playerIndex = sessionPlayer.playerIndex
					});
				}
			}
		}
		if ((bool)sessionPlayer.networkPlayer)
		{
			NetworkManager.NetworkLog(sessionPlayer.playerName + " left.", true, sessionPlayer.playerIndex - 100);
		}
		else
		{
			NetworkManager.NetworkLog(sessionPlayer.playerName + " disconnected.", true, sessionPlayer.playerIndex - 100);
		}
	}

	public static SessionPlayer AttachNetworkPlayer(NetworkPlayer networkPlayer, int playerIndex = -1)
	{
		if (playerIndex < 0)
		{
			SessionPlayer sessionPlayer = Players.Values.FirstOrDefault((SessionPlayer p) => p.conn == networkPlayer.connectionToClient);
			sessionPlayer.networkPlayer = networkPlayer;
			return sessionPlayer;
		}
		SessionPlayer valueOrDefault = Players.GetValueOrDefault(playerIndex);
		valueOrDefault.networkPlayer = networkPlayer;
		return valueOrDefault;
	}

	public static void SyncState(SessionPlayerSyncMessage msg)
	{
		SessionPlayer value;
		if (!Players.TryGetValue(msg.playerIndex, out value))
		{
			return;
		}
		if (msg.isReadyLobby)
		{
			value.isReadyLobby = true;
		}
		if (msg.readyProgress > 0f)
		{
			value.readyProgress = msg.readyProgress;
			if (NetworkServer.active)
			{
				SessionPlayerSyncMessage sessionPlayerSyncMessage = new SessionPlayerSyncMessage();
				sessionPlayerSyncMessage.playerIndex = value.playerIndex;
				sessionPlayerSyncMessage.readyProgress = value.readyProgress;
				foreach (NetworkConnectionToClient value2 in NetworkServer.connections.Values)
				{
					if (value2.connectionId > 0 && value2.connectionId != value.conn.connectionId)
					{
						value2.Send(sessionPlayerSyncMessage);
					}
				}
			}
		}
		if (msg.isLateJoiner > -1 && NetworkServer.active)
		{
			value.isLateJoiner = msg.isLateJoiner;
			if (value.isLateJoiner == 1)
			{
				NetworkManager.NetworkLog(value.playerName + " is connecting...", true, value.playerIndex - 100);
			}
		}
		if (msg.playerName != null)
		{
			value.playerName = msg.playerName.DefaultIfEmpty("Player " + (msg.playerIndex + ((!NetworkManager.ServerIsHeadless) ? 1 : 0)));
			if (NetworkServer.active && value.playerIndex > 0)
			{
				ServerInfo.UpdateVisitor(value);
			}
		}
		if (msg.serverName != null && msg.playerIndex == 0)
		{
			NetworkManager.ServerName = msg.serverName;
		}
	}

	public void SetState(bool isServer = true, bool isReadyLobby = false, float readyProgress = -1f, int isLateJoiner = -1, string playerName = null)
	{
		if (isServer != NetworkServer.active)
		{
			return;
		}
		if (isReadyLobby)
		{
			this.isReadyLobby = true;
		}
		if (readyProgress >= 0f)
		{
			this.readyProgress = readyProgress;
		}
		if (isLateJoiner >= 0)
		{
			this.isLateJoiner = isLateJoiner;
		}
		if (playerName != null)
		{
			this.playerName = playerName.DefaultIfEmpty("Player " + (playerIndex + ((!NetworkManager.ServerIsHeadless) ? 1 : 0)));
		}
		SessionPlayerSyncMessage sessionPlayerSyncMessage = new SessionPlayerSyncMessage
		{
			playerIndex = playerIndex,
			playerName = playerName,
			isReadyLobby = isReadyLobby,
			isLateJoiner = isLateJoiner,
			readyProgress = readyProgress,
			serverName = ((playerName != null && playerIndex == 0 && NetworkServer.active && !NetworkManager.ServerIsHeadless) ? (playerName.DefaultIfEmpty("Player 1") + "'s Room") : null)
		};
		if (isServer)
		{
			foreach (NetworkConnectionToClient value in NetworkServer.connections.Values)
			{
				if (value.connectionId > 0)
				{
					value.Send(sessionPlayerSyncMessage);
				}
			}
			return;
		}
		NetworkClient.Send(sessionPlayerSyncMessage);
	}

	public static void SetPropState(Prop prop, float state)
	{
		prop.state = state;
		SessionPlayer localPlayer = LocalPlayer;
		if (localPlayer != null)
		{
			localPlayer.SetPropState(null, null, prop.hash, state);
		}
	}

	public void SetPropState(string[] hashes = null, float[] states = null, string hash = null, float state = -2f)
	{
		SyncPropsMessage syncPropsMessage = new SyncPropsMessage
		{
			playerIndex = playerIndex,
			hashes = hashes,
			states = states,
			hash = hash,
			state = state
		};
		if (!SyncPropState(syncPropsMessage, true))
		{
			return;
		}
		if (syncPropsMessage.hash != null && state % 1f != 0f)
		{
			if (!lastPropSyncTimes.ContainsKey(syncPropsMessage.hash))
			{
				lastPropSyncTimes[syncPropsMessage.hash] = -1f;
			}
			else if (Time.unscaledTime - lastPropSyncTimes[syncPropsMessage.hash] <= 0.1f)
			{
				return;
			}
			lastPropSyncTimes[syncPropsMessage.hash] = Time.unscaledTime;
		}
		if (NetworkServer.active)
		{
			foreach (NetworkConnectionToClient value in NetworkServer.connections.Values)
			{
				if (value.connectionId > 0)
				{
					value.Send(syncPropsMessage);
				}
			}
			return;
		}
		NetworkClient.Send(syncPropsMessage);
	}

	public static bool SyncPropState(SyncPropsMessage msg, bool localOnly = false)
	{
		SessionPlayer value;
		if (Players.TryGetValue(msg.playerIndex, out value))
		{
			bool flag = false;
			if (msg.hashes != null)
			{
				for (int i = 0; i < msg.hashes.Length; i++)
				{
					string key = msg.hashes[i];
					float num = ((msg.states != null) ? msg.states[i] : msg.state);
					float value2;
					if (!value.remotePropStates.TryGetValue(key, out value2) || num > value2)
					{
						value.remotePropStates[key] = num;
					}
				}
				flag = true;
			}
			else if (msg.hash != null && msg.state > -2f)
			{
				if (msg.state >= 0f)
				{
					float value3;
					if (!value.remotePropStates.TryGetValue(msg.hash, out value3) || value3 != msg.state)
					{
						value.remotePropStates[msg.hash] = msg.state;
						flag = true;
					}
				}
				else if (value.remotePropStates.ContainsKey(msg.hash))
				{
					value.remotePropStates.Remove(msg.hash);
					flag = true;
				}
			}
			if (!flag)
			{
				return false;
			}
			if (NetworkServer.active && !localOnly)
			{
				foreach (NetworkConnectionToClient value4 in NetworkServer.connections.Values)
				{
					if (value4.connectionId > 0 && value4 != value.conn)
					{
						value4.Send(msg);
					}
				}
			}
			return true;
		}
		return false;
	}

	public static void Reset()
	{
		LocalPlayer = null;
		playerSlots = new bool[100];
		Players.Clear();
	}

	public static implicit operator bool(SessionPlayer sessionPlayer)
	{
		return sessionPlayer != null;
	}
}
