using System;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class NetworkSpawner : NetworkBehaviour
{
	public static NetworkSpawner Instance;

	private static Transform _spawnContainer;

	public static Transform SpawnContainer
	{
		get
		{
			if (_spawnContainer == null)
			{
				_spawnContainer = new GameObject("SpawnContainer").transform;
				_spawnContainer.gameObject.SetActive(false);
			}
			return _spawnContainer;
		}
	}

	public override void OnStartLocalPlayer()
	{
		base.OnStartLocalPlayer();
		Instance = this;
	}

	[Command]
	public void CmdClientInventorySpawn(Guid assetId, Vector3 position, Quaternion rotation, Vector3 fromScale, Vector3 toScale, Vector3 assetOffset, string textData, int handType)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGuid(assetId);
		writer.WriteVector3(position);
		writer.WriteQuaternion(rotation);
		writer.WriteVector3(fromScale);
		writer.WriteVector3(toScale);
		writer.WriteVector3(assetOffset);
		writer.WriteString(textData);
		writer.WritePackedInt32(handType);
		SendCommandInternal(typeof(NetworkSpawner), "CmdClientInventorySpawn", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command]
	public void CmdSpawnNetworkCable(int index, float hue, NetworkIdentity id)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(index);
		writer.WriteSingle(hue);
		writer.WriteNetworkIdentity(id);
		SendCommandInternal(typeof(NetworkSpawner), "CmdSpawnNetworkCable", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[TargetRpc]
	public void TargetGrab(GameObject target)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(target);
		SendTargetRPCInternal(null, typeof(NetworkSpawner), "TargetGrab", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[TargetRpc]
	public void TargetHandGrab(int handType, GameObject item, Vector3 fromScale, Vector3 toScale, Vector3 assetOffset)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(handType);
		writer.WriteGameObject(item);
		writer.WriteVector3(fromScale);
		writer.WriteVector3(toScale);
		writer.WriteVector3(assetOffset);
		SendTargetRPCInternal(null, typeof(NetworkSpawner), "TargetHandGrab", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	public static void Destroy(GameObject target)
	{
		ValueTuple<GameObject, int> valueTuple = NetworkPlayer.PackNetworkObject(target);
		GameObject item = valueTuple.Item1;
		int item2 = valueTuple.Item2;
		Instance.CmdDestroy(item, item2);
	}

	[Command(ignoreAuthority = true)]
	public void CmdDestroy(GameObject target, int childIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		SendCommandInternal(typeof(NetworkSpawner), "CmdDestroy", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	public void CmdShrinkDestroy(GameObject target, int childIndex, Vector3 shrinkTarget)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		writer.WriteVector3(shrinkTarget);
		SendCommandInternal(typeof(NetworkSpawner), "CmdShrinkDestroy", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	public void CmdSyncProp(string hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(hash);
		SendCommandInternal(typeof(NetworkSpawner), "CmdSyncProp", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcSyncProp(string hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(hash);
		SendRPCInternal(typeof(NetworkSpawner), "RpcSyncProp", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private void MirrorProcessed()
	{
	}

	public void CallCmdClientInventorySpawn(Guid assetId, Vector3 position, Quaternion rotation, Vector3 fromScale, Vector3 toScale, Vector3 assetOffset, string textData, int handType)
	{
		GameObject prefab;
		if (!NetworkManager.GetCustomPrefab(assetId, out prefab))
		{
			return;
		}
		GameObject gameObject = UnityEngine.Object.Instantiate(prefab, position, rotation, SpawnContainer);
		gameObject.transform.localScale = toScale;
		if (fromScale != Vector3.zero)
		{
			gameObject.AddComponent<InventoryGrabScaler>().FromScale = fromScale;
		}
		if (handType >= 0)
		{
			HandGrabber.OffsetInventoryItem(gameObject);
		}
		CompoundObject component;
		if (gameObject.GetComponent<CompoundObject>(out component))
		{
			component.prefab = prefab;
			component.NetworkreplaceMode = CompoundObject.ReplaceMode.OnRelease;
		}
		if (!string.IsNullOrEmpty(textData))
		{
			GameMedium component2;
			GameSystem component3;
			if (gameObject.GetComponent<GameMedium>(out component2))
			{
				component2.Networkpath = textData;
			}
			else if ((bool)gameObject.GetComponent<GenericSystem>() && gameObject.GetComponent<GameSystem>(out component3))
			{
				component3.NetworksystemName = textData;
			}
		}
		NetworkServer.Spawn(gameObject);
		gameObject.transform.parent = null;
		if (handType < 0)
		{
			TargetGrab(gameObject);
		}
		else
		{
			TargetHandGrab(handType, gameObject, fromScale, toScale, assetOffset);
		}
	}

	protected static void InvokeCmdCmdClientInventorySpawn(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdClientInventorySpawn called on client.");
		}
		else
		{
			((NetworkSpawner)obj).CallCmdClientInventorySpawn(reader.ReadGuid(), reader.ReadVector3(), reader.ReadQuaternion(), reader.ReadVector3(), reader.ReadVector3(), reader.ReadVector3(), reader.ReadString(), reader.ReadPackedInt32());
		}
	}

	public void CallCmdSpawnNetworkCable(int index, float hue, NetworkIdentity id)
	{
		NetworkCable component = UnityEngine.Object.Instantiate(NetworkCable.Prefab).GetComponent<NetworkCable>();
		component.Networkindex = index;
		component.Networkhue = hue;
		NetworkServer.Spawn(component.gameObject, id.connectionToClient);
	}

	protected static void InvokeCmdCmdSpawnNetworkCable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSpawnNetworkCable called on client.");
		}
		else
		{
			((NetworkSpawner)obj).CallCmdSpawnNetworkCable(reader.ReadPackedInt32(), reader.ReadSingle(), reader.ReadNetworkIdentity());
		}
	}

	public void CallTargetGrab(GameObject target)
	{
		ObjectGrabber.Instance.Grab(false, true, target);
	}

	protected static void InvokeRpcTargetGrab(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("TargetRPC TargetGrab called on server.");
		}
		else
		{
			((NetworkSpawner)obj).CallTargetGrab(reader.ReadGameObject());
		}
	}

	public void CallTargetHandGrab(int handType, GameObject item, Vector3 fromScale, Vector3 toScale, Vector3 assetOffset)
	{
		HandGrabber.InventoryGrab(handType, item, fromScale, toScale, assetOffset);
	}

	protected static void InvokeRpcTargetHandGrab(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("TargetRPC TargetHandGrab called on server.");
		}
		else
		{
			((NetworkSpawner)obj).CallTargetHandGrab(reader.ReadPackedInt32(), reader.ReadGameObject(), reader.ReadVector3(), reader.ReadVector3(), reader.ReadVector3());
		}
	}

	public void CallCmdDestroy(GameObject target, int childIndex)
	{
		target = NetworkPlayer.UnpackNetworkObject(target, childIndex);
		UnityEngine.Object.Destroy(target);
	}

	protected static void InvokeCmdCmdDestroy(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdDestroy called on client.");
		}
		else
		{
			((NetworkSpawner)obj).CallCmdDestroy(reader.ReadGameObject(), reader.ReadPackedInt32());
		}
	}

	public void CallCmdShrinkDestroy(GameObject target, int childIndex, Vector3 shrinkTarget)
	{
		target = NetworkPlayer.UnpackNetworkObject(target, childIndex);
		ObjectDestroyer.Destroy(target, shrinkTarget);
	}

	protected static void InvokeCmdCmdShrinkDestroy(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdShrinkDestroy called on client.");
		}
		else
		{
			((NetworkSpawner)obj).CallCmdShrinkDestroy(reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadVector3());
		}
	}

	public void CallCmdSyncProp(string hash)
	{
		foreach (SessionPlayer value in SessionPlayer.Players.Values)
		{
			if (!value.isReadyLobby)
			{
				return;
			}
		}
		RpcSyncProp(hash);
	}

	protected static void InvokeCmdCmdSyncProp(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSyncProp called on client.");
		}
		else
		{
			((NetworkSpawner)obj).CallCmdSyncProp(reader.ReadString());
		}
	}

	private void CallRpcSyncProp(string hash)
	{
		CoroutineManager.Start(PropManager.LoadByHash(hash));
	}

	protected static void InvokeRpcRpcSyncProp(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSyncProp called on server.");
		}
		else
		{
			((NetworkSpawner)obj).CallRpcSyncProp(reader.ReadString());
		}
	}

	static NetworkSpawner()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkSpawner), "CmdClientInventorySpawn", InvokeCmdCmdClientInventorySpawn, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkSpawner), "CmdSpawnNetworkCable", InvokeCmdCmdSpawnNetworkCable, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkSpawner), "CmdDestroy", InvokeCmdCmdDestroy, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkSpawner), "CmdShrinkDestroy", InvokeCmdCmdShrinkDestroy, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkSpawner), "CmdSyncProp", InvokeCmdCmdSyncProp, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkSpawner), "RpcSyncProp", InvokeRpcRpcSyncProp);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkSpawner), "TargetGrab", InvokeRpcTargetGrab);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkSpawner), "TargetHandGrab", InvokeRpcTargetHandGrab);
	}
}
