using System;
using System.Collections;
using System.ComponentModel;
using System.Text.RegularExpressions;
using Mirror;
using Newtonsoft.Json;
using UnityEngine;
using UnityEngine.Networking;

public class Authenticator : NetworkAuthenticator
{
	private class AuthRequestMessage : MessageBase
	{
		public string version;

		public string playerName;

		public string password;

		public string deviceIdentifier;

		public bool handshake;

		public override void Serialize(NetworkWriter writer)
		{
			base.Serialize(writer);
			writer.WriteString(version);
			writer.WriteString(playerName);
			writer.WriteString(password);
			writer.WriteString(deviceIdentifier);
			writer.WriteBoolean(handshake);
		}

		public override void Deserialize(NetworkReader reader)
		{
			base.Deserialize(reader);
			version = reader.ReadString();
			playerName = reader.ReadString();
			password = reader.ReadString();
			deviceIdentifier = reader.ReadString();
			handshake = reader.ReadBoolean();
		}
	}

	private class AuthResponseMessageV2 : MessageBase
	{
		public byte code;

		public string message;

		public byte[] payload;

		public override void Serialize(NetworkWriter writer)
		{
			base.Serialize(writer);
			NetworkWriterExtensions.WriteByte(writer, code);
			writer.WriteString(message);
			writer.WriteBytesAndSize(payload);
		}

		public override void Deserialize(NetworkReader reader)
		{
			base.Deserialize(reader);
			code = NetworkReaderExtensions.ReadByte(reader);
			message = reader.ReadString();
			payload = reader.ReadBytesAndSize();
		}
	}

	[Serializable]
	private class AuthResponsePayload
	{
		public bool isHeadless;

		[DefaultValue(true)]
		public bool allowSnapshot = true;

		public string serverName;

		public string propsInfo;
	}

	public class AuthenticationData
	{
		public string name;

		public string deviceIdentifier;
	}

	private class AuthResponseMessage : MessageBase
	{
		public byte code;

		public string message;

		public override void Serialize(NetworkWriter writer)
		{
			base.Serialize(writer);
			NetworkWriterExtensions.WriteByte(writer, code);
			writer.WriteString(message);
		}

		public override void Deserialize(NetworkReader reader)
		{
			base.Deserialize(reader);
			code = NetworkReaderExtensions.ReadByte(reader);
			message = reader.ReadString();
		}
	}

	private static JsonSerializerSettings jsonSettings = new JsonSerializerSettings
	{
		DefaultValueHandling = DefaultValueHandling.Ignore
	};

	public override void OnStartServer()
	{
		NetworkServer.RegisterHandler<AuthRequestMessage>(OnAuthRequestMessage, false);
	}

	public override void OnStartClient()
	{
		NetworkClient.RegisterHandler<AuthResponseMessageV2>(OnAuthResponseMessageV2, false);
		NetworkClient.RegisterHandler<AuthResponseMessage>(OnAuthResponseMessage, false);
	}

	public override void OnServerAuthenticate(NetworkConnection conn)
	{
	}

	public override void OnClientAuthenticate(NetworkConnection conn)
	{
		StartCoroutine(OnClientAuthenticateCoroutine(conn, NetworkServer.active));
	}

	private IEnumerator OnClientAuthenticateCoroutine(NetworkConnection conn, bool isServer)
	{
		AuthRequestMessage authRequestMessage = new AuthRequestMessage
		{
			version = GameManager.EMUVR_VERSION,
			playerName = Settings.PlayerName,
			password = NetworkManager.Password,
			deviceIdentifier = SystemInfo.deviceUniqueIdentifier.Substring(0, 16),
			handshake = isServer
		};
		if (!isServer)
		{
			UnityWebRequest handshakeRequest = new UnityWebRequest(string.Format("http://{0}:{1}/handshake", NetworkManager.Address, NetworkManager.Port), "GET");
			handshakeRequest.downloadHandler = new DownloadHandlerBuffer();
			handshakeRequest.timeout = 2;
			handshakeRequest.SendWebRequest();
			while (!handshakeRequest.isDone)
			{
				yield return null;
			}
			if (!handshakeRequest.isNetworkError && !handshakeRequest.isHttpError && handshakeRequest.responseCode == 264)
			{
				authRequestMessage.handshake = true;
			}
		}
		conn.Send(authRequestMessage);
	}

	private void OnAuthRequestMessage(NetworkConnection conn, AuthRequestMessage msg)
	{
		System.Version result;
		if (msg.version != GameManager.EMUVR_VERSION && System.Version.TryParse(msg.version.Split('a')[0], out result) && result < System.Version.Parse("1.0.13"))
		{
			AuthResponseMessage authResponseMessage = new AuthResponseMessage();
			authResponseMessage.code = 201;
			authResponseMessage.message = "Mismatching EmuVR version. (Host: \"" + GameManager.EMUVR_VERSION + "\" / You: \"" + msg.version + "\")";
			conn.Send(authResponseMessage);
			conn.isAuthenticated = false;
			StartCoroutine(DelayedDisconnect(conn));
			return;
		}
		AuthResponseMessageV2 authResponseMessageV = new AuthResponseMessageV2();
		if (msg.password != NetworkManager.Password && msg.password != Settings.HeadlessCmdPassword)
		{
			authResponseMessageV.code = 202;
			authResponseMessageV.message = "Incorrect password.";
		}
		else if (msg.version != GameManager.EMUVR_VERSION)
		{
			authResponseMessageV.code = 201;
			authResponseMessageV.message = "Mismatching EmuVR version. (Host: \"" + GameManager.EMUVR_VERSION + "\" / You: \"" + msg.version + "\")";
		}
		else if (!msg.handshake)
		{
			authResponseMessageV.code = 203;
			authResponseMessageV.message = string.Format("Host's TCP port {0} could not be reached. It's not your fault.", NetworkManager.Port);
			NetworkManager.NetworkLog(string.Format("Connection from client failed:\nYour TCP port {0} could not be reached.\nCheck your port forwarding (TCP and UDP\nports from {1} to {2}) and firewall settings.", NetworkManager.Port, NetworkManager.Port, NetworkManager.Port + 30));
			NetworkManager.HandleTCPAttempt(false);
		}
		else if (SessionPlayer.PlayersCount >= Settings.MaxPlayers && msg.password != Settings.HeadlessCmdPassword)
		{
			authResponseMessageV.code = 204;
			authResponseMessageV.message = string.Format("The room you tried to join is full ({0} players).", Settings.MaxPlayers);
			NetworkManager.NetworkLog(string.Format("Connection from client failed:\n{0} tried to join but your room is full ({1} players).", msg.playerName.DefaultIfEmpty("Someone"), Settings.MaxPlayers));
		}
		else if (conn.connectionId > 0 && Regex.Match(Settings.BannedPlayers, string.Format("(,{0},|,{1}\\|)", msg.deviceIdentifier, conn.address.GetStableHashCode())).Success)
		{
			authResponseMessageV.code = 205;
			authResponseMessageV.message = "You're banned from this room. (My mom said we can't be friends anymore.)";
		}
		else
		{
			authResponseMessageV.code = 100;
			AuthResponsePayload authResponsePayload = new AuthResponsePayload();
			authResponsePayload.isHeadless = GameManager.isHeadless;
			authResponsePayload.allowSnapshot = Settings.ServerAllowSnapshot;
			authResponsePayload.serverName = NetworkManager.ServerName;
			authResponsePayload.propsInfo = ((conn.connectionId > 0) ? PropManager.GetHostProps() : null);
			authResponseMessageV.payload = Utils.GzipCompress(JsonConvert.SerializeObject(authResponsePayload, jsonSettings));
		}
		conn.Send(authResponseMessageV);
		if (authResponseMessageV.code == 100)
		{
			conn.authenticationData = new AuthenticationData
			{
				name = msg.playerName,
				deviceIdentifier = msg.deviceIdentifier
			};
			OnServerAuthenticated.Invoke(conn);
		}
		else
		{
			conn.isAuthenticated = false;
			StartCoroutine(DelayedDisconnect(conn));
		}
	}

	public IEnumerator DelayedDisconnect(NetworkConnection conn)
	{
		yield return new WaitForSeconds(1f);
		conn.Disconnect();
	}

	private void OnAuthResponseMessageV2(NetworkConnection conn, AuthResponseMessageV2 msg)
	{
		if (msg.code == 100)
		{
			if (!NetworkServer.active)
			{
				AuthResponsePayload authResponsePayload = JsonConvert.DeserializeObject<AuthResponsePayload>(Utils.GzipDecompress(msg.payload), jsonSettings);
				NetworkManager.ServerIsHeadless = authResponsePayload.isHeadless;
				NetworkManager.ServerAllowSnapshot = authResponsePayload.allowSnapshot;
				NetworkManager.ServerName = authResponsePayload.serverName;
				PropManager.SetClientProps(authResponsePayload.propsInfo);
			}
			OnClientAuthenticated.Invoke(conn);
		}
		else
		{
			MainMenu.ShowNetplayMenu(true);
			NetworkManager.NetworkLog("Connection failed: " + msg.message);
			conn.isAuthenticated = false;
			NetworkManager.Instance.StopClient();
		}
	}

	private void OnAuthResponseMessage(NetworkConnection conn, AuthResponseMessage msg)
	{
		if (msg.code == 100)
		{
			OnClientAuthenticated.Invoke(conn);
			return;
		}
		MainMenu.ShowNetplayMenu(true);
		NetworkManager.NetworkLog("Connection failed: " + msg.message);
		conn.isAuthenticated = false;
		NetworkManager.Instance.StopClient();
	}
}
