using System;
using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using Obi;
using UnityEngine;

public class Phone : NetworkBehaviour
{
	public GameObject phone;

	public GameObject handset;

	public GameObject socketHint;

	public ObiRope cable;

	public BoxCollider socket;

	public AudioSource audioSource;

	public AudioSource handsetAudioSource;

	public AudioClip dialTone;

	public AudioClip offHookTone;

	public AudioClip insert;

	public AudioClip remove;

	private Rigidbody handsetRigidbody;

	private bool inited;

	private bool lateDestroy;

	private bool isHoldingHandset;

	private bool isHovering;

	private bool canAttach;

	private float playTime;

	private FlexNetworkTransform phoneFlex;

	[SyncVar]
	private bool onHook;

	[SyncVar]
	private bool useDialTone = true;

	public bool NetworkonHook
	{
		get
		{
			return onHook;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref onHook))
			{
				bool flag = onHook;
				SetSyncVar(value, ref onHook, 1uL);
			}
		}
	}

	public bool NetworkuseDialTone
	{
		get
		{
			return useDialTone;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref useDialTone))
			{
				bool flag = useDialTone;
				SetSyncVar(value, ref useDialTone, 2uL);
			}
		}
	}

	private void Start()
	{
		Init();
	}

	private void Init()
	{
		if (inited)
		{
			return;
		}
		inited = true;
		if (phone.GetComponent<Rigidbody>() == null)
		{
			lateDestroy = true;
			NetworkonHook = true;
			return;
		}
		handsetRigidbody = handset.GetComponent<Rigidbody>();
		Vector3 position = handset.transform.position;
		Quaternion rotation = handset.transform.rotation;
		handset.transform.position = socketHint.transform.position;
		handset.transform.rotation = socketHint.transform.rotation;
		cable.gameObject.SetActive(true);
		cable.Solver = UnityEngine.Object.FindObjectOfType<ObiSolver>() ?? UnityEngine.Object.Instantiate(Resources.Load<GameObject>("CableContainer")).GetComponent<ObiSolver>();
		ObiParticleHandle obiParticleHandle = phone.AddComponent<ObiParticleHandle>();
		ObiParticleHandle obiParticleHandle2 = handset.AddComponent<ObiParticleHandle>();
		obiParticleHandle.Actor = cable;
		obiParticleHandle2.Actor = cable;
		obiParticleHandle.fixOrientations = true;
		obiParticleHandle2.fixOrientations = true;
		obiParticleHandle.AddParticle(0, cable.GetParticlePosition(0), Quaternion.identity, cable.invMasses[0], 0f);
		obiParticleHandle.AddParticle(1, cable.GetParticlePosition(1), Quaternion.identity, cable.invMasses[1], 0f);
		obiParticleHandle2.AddParticle(cable.UsedParticles - 1, cable.GetParticlePosition(cable.UsedParticles - 1), Quaternion.identity, cable.invMasses[cable.UsedParticles - 1], 0f);
		obiParticleHandle2.AddParticle(cable.UsedParticles - 2, cable.GetParticlePosition(cable.UsedParticles - 2), Quaternion.identity, cable.invMasses[cable.UsedParticles - 2], 0f);
		handset.transform.position = position;
		handset.transform.rotation = rotation;
		cable.transform.SetParent(cable.transform.parent.parent);
		OnTriggerListener onTriggerListener = phone.AddComponent<OnTriggerListener>();
		onTriggerListener.onTriggerEnterDelegate = (OnTriggerListener.OnTriggerEnterDelegate)Delegate.Combine(onTriggerListener.onTriggerEnterDelegate, new OnTriggerListener.OnTriggerEnterDelegate(OnTriggerEnter));
		onTriggerListener.onTriggerExitDelegate = (OnTriggerListener.OnTriggerExitDelegate)Delegate.Combine(onTriggerListener.onTriggerExitDelegate, new OnTriggerListener.OnTriggerExitDelegate(OnTriggerExit));
		if (!base.isClientOnly)
		{
			return;
		}
		FlexNetworkTransform[] components = GetComponents<FlexNetworkTransform>();
		foreach (FlexNetworkTransform flexNetworkTransform in components)
		{
			if (flexNetworkTransform.TargetTransform == phone.transform)
			{
				phoneFlex = flexNetworkTransform;
			}
		}
	}

	public override void OnStartClient()
	{
		Init();
		if (lateDestroy)
		{
			UnityEngine.Object.DestroyImmediate(this);
		}
		else
		{
			if (!base.isServer)
			{
				return;
			}
			Collider[] array = Physics.OverlapBox(socket.bounds.center, socket.bounds.extents, socket.transform.rotation, 1 << LayerDatabase.Instance.SocketMale, QueryTriggerInteraction.Collide);
			for (int i = 0; i < array.Length; i++)
			{
				if (array[i].attachedRigidbody.gameObject == handset)
				{
					CmdAttach(true, false);
					break;
				}
			}
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdAttach(bool attached, bool playSound)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(attached);
		writer.WriteBoolean(playSound);
		SendCommandInternal(typeof(Phone), "CmdAttach", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcAttachedPlaySound(bool attached)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(attached);
		SendRPCInternal(typeof(Phone), "RpcAttachedPlaySound", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private void Update()
	{
		if (handset == null)
		{
			return;
		}
		bool flag = ObjectGrabber.carriedObject == handset || HandGrabber.IsGrabbed(handset);
		if (isHoldingHandset != flag)
		{
			isHoldingHandset = flag;
			if (!isHoldingHandset && canAttach)
			{
				CmdAttach(true, true);
			}
			else if (isHoldingHandset && onHook)
			{
				CmdAttach(false, true);
			}
		}
		bool flag2 = isHovering && isHoldingHandset;
		if (canAttach != flag2)
		{
			canAttach = flag2;
			if (canAttach)
			{
				SelectableManager.AddSocket(socketHint);
			}
			else
			{
				SelectableManager.RemoveSocket(socketHint);
			}
		}
		if (onHook && handsetAudioSource.isPlaying)
		{
			handsetAudioSource.Stop();
		}
		if (!onHook)
		{
			if (base.isServer)
			{
				playTime += Time.deltaTime;
				NetworkuseDialTone = playTime < dialTone.length;
			}
			if (useDialTone)
			{
				if (handsetAudioSource.clip != dialTone)
				{
					handsetAudioSource.clip = dialTone;
					handsetAudioSource.loop = false;
				}
			}
			else if (handsetAudioSource.clip != offHookTone)
			{
				handsetAudioSource.clip = offHookTone;
				handsetAudioSource.loop = true;
			}
			bool flag3 = Vector3.Distance(handsetAudioSource.transform.position, PlayerVRSetup.PlayerCamera.transform.position) < 0.345f;
			if (handsetAudioSource.isPlaying != flag3)
			{
				if (flag3)
				{
					handsetAudioSource.Play();
				}
				else
				{
					handsetAudioSource.Pause();
				}
			}
		}
		else if (base.isClientOnly && (bool)phoneFlex && phoneFlex.isGrabbed && !HandGrabber.IsGrabbed(phone))
		{
			phoneFlex.isGrabbed = false;
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (other.attachedRigidbody != null && other.attachedRigidbody.gameObject == handset)
		{
			isHovering = true;
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.attachedRigidbody != null && other.attachedRigidbody.gameObject == handset)
		{
			isHovering = false;
			if (base.isServer && onHook)
			{
				CmdAttach(false, false);
			}
		}
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdAttach(bool attached, bool playSound)
	{
		if (attached)
		{
			NetworkonHook = true;
			handset.transform.position = socketHint.transform.position;
			handset.transform.rotation = socketHint.transform.rotation;
			handsetRigidbody.linearVelocity = Vector3.zero;
			handsetRigidbody.angularVelocity = Vector3.zero;
		}
		else if (onHook)
		{
			playTime = 0f;
			NetworkonHook = false;
		}
		if (playSound)
		{
			RpcAttachedPlaySound(attached);
		}
	}

	protected static void InvokeCmdCmdAttach(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdAttach called on client.");
		}
		else
		{
			((Phone)obj).CallCmdAttach(reader.ReadBoolean(), reader.ReadBoolean());
		}
	}

	private void CallRpcAttachedPlaySound(bool attached)
	{
		audioSource.PlayOneShot(attached ? insert : remove);
	}

	protected static void InvokeRpcRpcAttachedPlaySound(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcAttachedPlaySound called on server.");
		}
		else
		{
			((Phone)obj).CallRpcAttachedPlaySound(reader.ReadBoolean());
		}
	}

	static Phone()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(Phone), "CmdAttach", InvokeCmdCmdAttach, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(Phone), "RpcAttachedPlaySound", InvokeRpcRpcAttachedPlaySound);
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(onHook);
			writer.WriteBoolean(useDialTone);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(onHook);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteBoolean(useDialTone);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = onHook;
			NetworkonHook = reader.ReadBoolean();
			bool flag2 = useDialTone;
			NetworkuseDialTone = reader.ReadBoolean();
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool flag3 = onHook;
			NetworkonHook = reader.ReadBoolean();
		}
		if ((num & 2L) != 0L)
		{
			bool flag4 = useDialTone;
			NetworkuseDialTone = reader.ReadBoolean();
		}
	}
}
