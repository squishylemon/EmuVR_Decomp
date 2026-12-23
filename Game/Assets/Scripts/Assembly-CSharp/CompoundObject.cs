using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

[SelectionBase]
public class CompoundObject : NetworkBehaviour
{
	public enum ReplaceMode
	{
		Never = 0,
		OnLoad = 1,
		OnRelease = 2
	}

	private static List<Component> childrenComponents;

	public List<Transform> children;

	public GameObject prefab;

	[SyncVar]
	public ReplaceMode replaceMode;

	private SyncListInt frozenChildren = new SyncListInt();

	private List<FlexNetworkTransform> flexList = new List<FlexNetworkTransform>();

	private Prop prop;

	public ReplaceMode NetworkreplaceMode
	{
		get
		{
			return replaceMode;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref this.replaceMode))
			{
				ReplaceMode replaceMode = this.replaceMode;
				SetSyncVar(value, ref this.replaceMode, 1uL);
			}
		}
	}

	private void Awake()
	{
		if (replaceMode == ReplaceMode.OnRelease)
		{
			GetComponentsInChildren(true, childrenComponents);
			foreach (Component childrenComponent in childrenComponents)
			{
				bool flag = true;
				if (childrenComponent != null)
				{
					FlexNetworkTransform flexNetworkTransform;
					if (childrenComponent is Collider || childrenComponent.transform == base.transform || ((object)(flexNetworkTransform = childrenComponent as FlexNetworkTransform) != null && flexNetworkTransform.TargetTransform != base.transform))
					{
						continue;
					}
					Type[] allowedTypes = InventoryItem.allowedTypes;
					for (int i = 0; i < allowedTypes.Length; i++)
					{
						if (allowedTypes[i].IsAssignableFrom(childrenComponent.GetType()))
						{
							flag = false;
							break;
						}
					}
				}
				if (flag)
				{
					Utils.DestroyImmediateWithRequired(childrenComponent);
				}
			}
		}
		else
		{
			UnityEngine.Object.DestroyImmediate(GetComponent<Selectable>());
			UnityEngine.Object.DestroyImmediate(GetComponent<Rigidbody>());
			UnityEngine.Object.DestroyImmediate(GetComponent<HandGrabbable>());
			base.gameObject.SetActive(false);
			foreach (Transform child in children)
			{
				FlexNetworkTransform flexNetworkTransform2 = base.gameObject.AddComponent<FlexNetworkTransform>();
				flexNetworkTransform2.TargetTransform = child;
				flexList.Add(flexNetworkTransform2);
			}
			base.netIdentity.CreateNetworkBehavioursCache();
			base.gameObject.SetActive(true);
			if (PropManager.GetProp(base.netIdentity.assetId, out prop))
			{
				PropManager.Spawned(prop, base.gameObject);
			}
		}
		if (replaceMode == ReplaceMode.OnLoad)
		{
			for (int num = base.transform.childCount - 1; num >= 0; num--)
			{
				UnityEngine.Object.DestroyImmediate(base.transform.GetChild(num).gameObject);
			}
		}
	}

	private void Start()
	{
		if (replaceMode == ReplaceMode.OnLoad && base.isServer)
		{
			Replace();
		}
	}

	public override void OnStartClient()
	{
		if (base.isClientOnly && base.transform.parent == NetworkSpawner.SpawnContainer)
		{
			base.transform.parent = null;
		}
		for (int i = 0; i < flexList.Count; i++)
		{
			if (frozenChildren.Contains(i))
			{
				if (NetworkServer.active)
				{
					flexList[i].CmdFreeze(true);
				}
				else
				{
					flexList[i].Networkfrozen = true;
				}
			}
		}
	}

	private void Update()
	{
		foreach (Transform child in children)
		{
			if (child == null)
			{
				UnityEngine.Object.Destroy(base.gameObject);
			}
		}
	}

	public void OnReleased_Message(HandType handType)
	{
		if (replaceMode == ReplaceMode.OnRelease)
		{
			if (base.isServer)
			{
				Replace();
			}
			else
			{
				CmdReplace(GetComponent<Rigidbody>().linearVelocity);
			}
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdReplace(Vector3 velocity)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteVector3(velocity);
		SendCommandInternal(typeof(CompoundObject), "CmdReplace", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public void Replace()
	{
		GameObject gameObject = UnityEngine.Object.Instantiate(prefab, NetworkSpawner.SpawnContainer);
		gameObject.transform.localPosition = base.transform.localPosition;
		gameObject.transform.localRotation = base.transform.localRotation;
		gameObject.transform.localScale = base.transform.localScale;
		InventoryGrabScaler component = GetComponent<InventoryGrabScaler>();
		if ((bool)component)
		{
			gameObject.transform.localScale = component.scaleEnd;
		}
		Rigidbody component2 = GetComponent<Rigidbody>();
		if ((bool)component2)
		{
			Rigidbody[] componentsInChildren = gameObject.GetComponentsInChildren<Rigidbody>();
			for (int i = 0; i < componentsInChildren.Length; i++)
			{
				componentsInChildren[i].linearVelocity = component2.linearVelocity;
			}
		}
		gameObject.transform.parent = base.transform.parent;
		NetworkServer.Spawn(gameObject);
		base.gameObject.SetActive(false);
		UnityEngine.Object.Destroy(base.gameObject);
	}

	public void Freeze(Transform transform, bool frozen)
	{
		int num = children.IndexOf(transform);
		if (num >= 0)
		{
			if (frozen && !frozenChildren.Contains(num))
			{
				frozenChildren.Add(num);
			}
			else if (!frozen)
			{
				frozenChildren.Remove(num);
			}
		}
	}

	private void OnDestroy()
	{
		PropManager.Despawned(prop, base.gameObject);
	}

	public CompoundObject()
	{
		InitSyncObject(frozenChildren);
	}

	static CompoundObject()
	{
		childrenComponents = new List<Component>();
		RemoteCallHelper.RegisterCommandDelegate(typeof(CompoundObject), "CmdReplace", InvokeCmdCmdReplace, true);
	}

	private void MirrorProcessed()
	{
	}

	public void CallCmdReplace(Vector3 velocity)
	{
		Rigidbody component = GetComponent<Rigidbody>();
		if (component != null && velocity != Vector3.zero)
		{
			component.linearVelocity += velocity;
		}
		Replace();
	}

	protected static void InvokeCmdCmdReplace(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdReplace called on client.");
		}
		else
		{
			((CompoundObject)obj).CallCmdReplace(reader.ReadVector3());
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WritePackedInt32((int)replaceMode);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WritePackedInt32((int)replaceMode);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			ReplaceMode replaceMode = this.replaceMode;
			NetworkreplaceMode = (ReplaceMode)reader.ReadPackedInt32();
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			ReplaceMode replaceMode2 = this.replaceMode;
			NetworkreplaceMode = (ReplaceMode)reader.ReadPackedInt32();
		}
	}
}
