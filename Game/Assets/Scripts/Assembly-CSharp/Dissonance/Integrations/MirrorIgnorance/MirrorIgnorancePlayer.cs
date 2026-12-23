using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

namespace Dissonance.Integrations.MirrorIgnorance
{
	[RequireComponent(typeof(NetworkIdentity))]
	public class MirrorIgnorancePlayer : NetworkBehaviour, IDissonancePlayer
	{
		public static MirrorIgnorancePlayer Instance;

		private static readonly Log Log;

		[SerializeField]
		private Transform origin;

		private DissonanceComms _comms;

		private VoicePlayerState _voiceState;

		[SyncVar]
		private string _playerId;

		public bool IsTracking { get; private set; }

		public VoicePlayerState VoiceState
		{
			get
			{
				if (!IsTracking)
				{
					return null;
				}
				if (_voiceState == null)
				{
					_voiceState = _comms.FindPlayer(_playerId);
				}
				return _voiceState;
			}
		}

		public string PlayerId
		{
			get
			{
				return _playerId;
			}
		}

		public Vector3 Position
		{
			get
			{
				return (origin ?? base.transform).position;
			}
		}

		public Quaternion Rotation
		{
			get
			{
				return (origin ?? base.transform).rotation;
			}
		}

		public NetworkPlayerType Type
		{
			get
			{
				if (_comms == null || _playerId == null)
				{
					return NetworkPlayerType.Unknown;
				}
				if (!_comms.LocalPlayerName.Equals(_playerId))
				{
					return NetworkPlayerType.Remote;
				}
				return NetworkPlayerType.Local;
			}
		}

		public string Network_playerId
		{
			get
			{
				return _playerId;
			}
			[param: In]
			set
			{
				if (!SyncVarEqual(value, ref _playerId))
				{
					string playerId = _playerId;
					SetSyncVar(value, ref _playerId, 1uL);
				}
			}
		}

		public void OnDestroy()
		{
			if (_comms != null)
			{
				_comms.LocalPlayerNameChanged -= SetPlayerName;
			}
		}

		public void OnEnable()
		{
			_comms = DissonanceComms.Instance;
			if (_comms != null)
			{
				_comms.OnPlayerJoinedSession += ResetVoiceState;
			}
		}

		public void OnDisable()
		{
			if (IsTracking)
			{
				StopTracking();
			}
			if (_comms != null)
			{
				_comms.OnPlayerJoinedSession -= ResetVoiceState;
			}
		}

		public override void OnStartLocalPlayer()
		{
			Instance = this;
			base.OnStartLocalPlayer();
			DissonanceComms instance = DissonanceComms.Instance;
			if (instance == null)
			{
				throw Log.CreateUserErrorException("cannot find DissonanceComms component in scene", "not placing a DissonanceComms component on a game object in the scene", "https://dissonance.readthedocs.io/en/latest/Basics/Quick-Start-MirrorIgnorance/", "2D90A6C3-5F2B-4859-994C-EBBDDD4A10F4");
			}
			if (instance.LocalPlayerName != null)
			{
				SetPlayerName(instance.LocalPlayerName);
			}
			instance.LocalPlayerNameChanged += SetPlayerName;
		}

		private void SetPlayerName(string playerName)
		{
			if (IsTracking)
			{
				StopTracking();
			}
			Network_playerId = playerName;
			StartTracking();
			if (base.isLocalPlayer)
			{
				CmdSetPlayerName(playerName);
			}
		}

		public override void OnStartClient()
		{
			base.OnStartClient();
			if (!string.IsNullOrEmpty(PlayerId))
			{
				StartTracking();
			}
		}

		[Command]
		private void CmdSetPlayerName(string playerName)
		{
			PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
			writer.WriteString(playerName);
			SendCommandInternal(typeof(MirrorIgnorancePlayer), "CmdSetPlayerName", writer, 0);
			NetworkWriterPool.Recycle(writer);
		}

		[ClientRpc]
		private void RpcSetPlayerName(string playerName)
		{
			PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
			writer.WriteString(playerName);
			SendRPCInternal(typeof(MirrorIgnorancePlayer), "RpcSetPlayerName", writer, 0, false);
			NetworkWriterPool.Recycle(writer);
		}

		private void StartTracking()
		{
			if (IsTracking)
			{
				throw Log.CreatePossibleBugException("Attempting to start player tracking, but tracking is already started", "31971B1F-52FD-4FCF-89E9-67A17A917921");
			}
			if (_comms != null)
			{
				_comms.TrackPlayerPosition(this);
				IsTracking = true;
			}
		}

		private void StopTracking()
		{
			if (!IsTracking)
			{
				throw Log.CreatePossibleBugException("Attempting to stop player tracking, but tracking is not started", "C7CF0174-0667-4F07-88E3-800ED652142D");
			}
			if (_comms != null)
			{
				_comms.StopTracking(this);
				IsTracking = false;
			}
		}

		public static void ReconnectVoices()
		{
			MirrorIgnorancePlayer instance = Instance;
			if ((object)instance != null)
			{
				instance.CmdReconnectVoices();
			}
		}

		[Command]
		private void CmdReconnectVoices()
		{
			PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
			SendCommandInternal(typeof(MirrorIgnorancePlayer), "CmdReconnectVoices", writer, 0);
			NetworkWriterPool.Recycle(writer);
		}

		[ClientRpc]
		private void RpcReconnectVoices()
		{
			PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
			SendRPCInternal(typeof(MirrorIgnorancePlayer), "RpcReconnectVoices", writer, 0, false);
			NetworkWriterPool.Recycle(writer);
		}

		private void ResetVoiceState(VoicePlayerState state)
		{
			_voiceState = null;
		}

		static MirrorIgnorancePlayer()
		{
			Log = Logs.Create(LogCategory.Network, "Mirror Player Component");
			RemoteCallHelper.RegisterCommandDelegate(typeof(MirrorIgnorancePlayer), "CmdSetPlayerName", InvokeCmdCmdSetPlayerName, false);
			RemoteCallHelper.RegisterCommandDelegate(typeof(MirrorIgnorancePlayer), "CmdReconnectVoices", InvokeCmdCmdReconnectVoices, false);
			RemoteCallHelper.RegisterRpcDelegate(typeof(MirrorIgnorancePlayer), "RpcSetPlayerName", InvokeRpcRpcSetPlayerName);
			RemoteCallHelper.RegisterRpcDelegate(typeof(MirrorIgnorancePlayer), "RpcReconnectVoices", InvokeRpcRpcReconnectVoices);
		}

		private void MirrorProcessed()
		{
		}

		private void CallCmdSetPlayerName(string playerName)
		{
			Network_playerId = playerName;
			RpcSetPlayerName(playerName);
		}

		protected static void InvokeCmdCmdSetPlayerName(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
		{
			if (!NetworkServer.active)
			{
				Debug.LogError("Command CmdSetPlayerName called on client.");
			}
			else
			{
				((MirrorIgnorancePlayer)obj).CallCmdSetPlayerName(reader.ReadString());
			}
		}

		private void CallRpcSetPlayerName(string playerName)
		{
			if (!base.isLocalPlayer)
			{
				SetPlayerName(playerName);
			}
		}

		protected static void InvokeRpcRpcSetPlayerName(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
		{
			if (!NetworkClient.active)
			{
				Debug.LogError("RPC RpcSetPlayerName called on server.");
			}
			else
			{
				((MirrorIgnorancePlayer)obj).CallRpcSetPlayerName(reader.ReadString());
			}
		}

		private void CallCmdReconnectVoices()
		{
			RpcReconnectVoices();
		}

		protected static void InvokeCmdCmdReconnectVoices(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
		{
			if (!NetworkServer.active)
			{
				Debug.LogError("Command CmdReconnectVoices called on client.");
			}
			else
			{
				((MirrorIgnorancePlayer)obj).CallCmdReconnectVoices();
			}
		}

		private void CallRpcReconnectVoices()
		{
			if (!base.isServer)
			{
				MirrorIgnoranceCommsNetwork.Reconnect();
			}
		}

		protected static void InvokeRpcRpcReconnectVoices(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
		{
			if (!NetworkClient.active)
			{
				Debug.LogError("RPC RpcReconnectVoices called on server.");
			}
			else
			{
				((MirrorIgnorancePlayer)obj).CallRpcReconnectVoices();
			}
		}

		public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
		{
			bool result = base.SerializeSyncVars(writer, forceAll);
			if (forceAll)
			{
				writer.WriteString(_playerId);
				return true;
			}
			writer.WritePackedUInt64(base.syncVarDirtyBits);
			if ((base.syncVarDirtyBits & 1L) != 0L)
			{
				writer.WriteString(_playerId);
				result = true;
			}
			return result;
		}

		public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
		{
			base.DeserializeSyncVars(reader, initialState);
			if (initialState)
			{
				string playerId = _playerId;
				Network_playerId = reader.ReadString();
				return;
			}
			long num = (long)reader.ReadPackedUInt64();
			if ((num & 1L) != 0L)
			{
				string playerId2 = _playerId;
				Network_playerId = reader.ReadString();
			}
		}
	}
}
