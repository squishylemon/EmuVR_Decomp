using System.Collections.Generic;
using System.Linq;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;
using UnityEngine.Serialization;

[AddComponentMenu("Network/FlexNetworkAnimator Alpha")]
[RequireComponent(typeof(NetworkIdentity))]
[HelpURL("https://mirror-networking.com/docs/Components/NetworkAnimator.html")]
public class FlexNetworkAnimator : NetworkBehaviour
{
	private struct LerpingFloat
	{
		public readonly float Rate;

		public readonly float Target;

		public LerpingFloat(float rate, float target)
		{
			Rate = rate;
			Target = target;
		}
	}

	private static readonly ILogger logger;

	[Header("Authority")]
	[Tooltip("Set to true if animations come from owner client,  set to false if animations always come from server")]
	public bool clientAuthority;

	[Tooltip("True to sync to owner when using clientAuthority. This setting does nothing when not using clientAuthority.")]
	public bool syncToOwner;

	[Tooltip("True to smooth floats on spectators rather than snap to their values immediately.")]
	public bool smoothFloats = true;

	[Tooltip("How much time to fall behind when SmoothFloats is true. Only increase value if the smoothing is sometimes jittery. Recommended between 0 and 0.04.")]
	[Range(0f, 0.1f)]
	public float fallBehind = 0.01f;

	[FormerlySerializedAs("m_Animator")]
	[Header("Animator")]
	[Tooltip("Animator that will have parameters synchronized")]
	public Animator animator;

	private int[] lastIntParameters;

	private float[] lastFloatParameters;

	private bool[] lastBoolParameters;

	private AnimatorControllerParameter[] parameters;

	private Dictionary<int, LerpingFloat> _floatTargets;

	private int[] animationHash;

	private int[] transitionHash;

	private float[] layerWeight;

	private float nextSendTime;

	private bool SendMessagesAllowed
	{
		get
		{
			if (base.isServer)
			{
				if (!clientAuthority)
				{
					return true;
				}
				if (base.netIdentity != null && base.netIdentity.connectionToClient == null)
				{
					return true;
				}
			}
			if (base.hasAuthority)
			{
				return clientAuthority;
			}
			return false;
		}
	}

	private void Awake()
	{
		parameters = animator.parameters.Where((AnimatorControllerParameter par) => !animator.IsParameterControlledByCurve(par.nameHash)).ToArray();
		_floatTargets = new Dictionary<int, LerpingFloat>();
		lastIntParameters = new int[parameters.Length];
		lastFloatParameters = new float[parameters.Length];
		lastBoolParameters = new bool[parameters.Length];
		animationHash = new int[animator.layerCount];
		transitionHash = new int[animator.layerCount];
		layerWeight = new float[animator.layerCount];
	}

	private void FixedUpdate()
	{
		if (!SendMessagesAllowed || !animator || !animator.enabled)
		{
			return;
		}
		CheckSendRate();
		for (int i = 0; i < animator.layerCount; i++)
		{
			int stateHash;
			float normalizedTime;
			if (CheckAnimStateChanged(out stateHash, out normalizedTime, i))
			{
				using (PooledNetworkWriter pooledNetworkWriter = NetworkWriterPool.GetWriter())
				{
					WriteParameters(pooledNetworkWriter);
					SendAnimationMessage(stateHash, normalizedTime, i, layerWeight[i], pooledNetworkWriter.ToArray());
				}
			}
		}
	}

	private void Update()
	{
		if (base.hasAuthority || _floatTargets.Count <= 0)
		{
			return;
		}
		float deltaTime = Time.deltaTime;
		List<int> list = new List<int>();
		foreach (KeyValuePair<int, LerpingFloat> floatTarget in _floatTargets)
		{
			float num = Mathf.MoveTowards(animator.GetFloat(floatTarget.Key), floatTarget.Value.Target, floatTarget.Value.Rate * deltaTime);
			animator.SetFloat(floatTarget.Key, num);
			if (num == floatTarget.Value.Target)
			{
				list.Add(floatTarget.Key);
			}
		}
		for (int i = 0; i < list.Count; i++)
		{
			_floatTargets.Remove(list[i]);
		}
	}

	private bool CheckAnimStateChanged(out int stateHash, out float normalizedTime, int layerId)
	{
		bool result = false;
		stateHash = 0;
		normalizedTime = 0f;
		float num = animator.GetLayerWeight(layerId);
		if (Mathf.Abs(num - layerWeight[layerId]) > 0.001f)
		{
			layerWeight[layerId] = num;
			result = true;
		}
		if (animator.IsInTransition(layerId))
		{
			AnimatorTransitionInfo animatorTransitionInfo = animator.GetAnimatorTransitionInfo(layerId);
			if (animatorTransitionInfo.fullPathHash != transitionHash[layerId])
			{
				transitionHash[layerId] = animatorTransitionInfo.fullPathHash;
				animationHash[layerId] = 0;
				return true;
			}
			return result;
		}
		AnimatorStateInfo currentAnimatorStateInfo = animator.GetCurrentAnimatorStateInfo(layerId);
		if (currentAnimatorStateInfo.fullPathHash != animationHash[layerId])
		{
			if (animationHash[layerId] != 0)
			{
				stateHash = currentAnimatorStateInfo.fullPathHash;
				normalizedTime = currentAnimatorStateInfo.normalizedTime;
			}
			transitionHash[layerId] = 0;
			animationHash[layerId] = currentAnimatorStateInfo.fullPathHash;
			return true;
		}
		return result;
	}

	private void CheckSendRate()
	{
		float time = Time.time;
		if (!SendMessagesAllowed || !(syncInterval >= 0f) || !(time > nextSendTime))
		{
			return;
		}
		nextSendTime = time + syncInterval;
		using (PooledNetworkWriter pooledNetworkWriter = NetworkWriterPool.GetWriter())
		{
			if (WriteParameters(pooledNetworkWriter))
			{
				SendAnimationParametersMessage(pooledNetworkWriter.ToArray());
			}
		}
	}

	private void SendAnimationMessage(int stateHash, float normalizedTime, int layerId, float weight, byte[] parameters)
	{
		if (base.isServer)
		{
			RpcOnAnimationClientMessage(stateHash, normalizedTime, layerId, weight, parameters);
		}
		else if (ClientScene.readyConnection != null)
		{
			CmdOnAnimationServerMessage(stateHash, normalizedTime, layerId, weight, parameters);
		}
	}

	private void SendAnimationParametersMessage(byte[] parameters)
	{
		if (base.isServer)
		{
			RpcOnAnimationParametersClientMessage(parameters);
		}
		else if (ClientScene.readyConnection != null)
		{
			CmdOnAnimationParametersServerMessage(parameters);
		}
	}

	private void HandleAnimMsg(int stateHash, float normalizedTime, int layerId, float weight, NetworkReader reader)
	{
		if (!base.hasAuthority || !clientAuthority)
		{
			if (stateHash != 0 && animator.enabled)
			{
				animator.Play(stateHash, layerId, normalizedTime);
			}
			animator.SetLayerWeight(layerId, weight);
			ReadParameters(reader);
		}
	}

	private void HandleAnimParamsMsg(NetworkReader reader)
	{
		if (!base.hasAuthority || !clientAuthority)
		{
			ReadParameters(reader);
		}
	}

	private void HandleAnimTriggerMsg(int hash)
	{
		if (animator.enabled)
		{
			animator.SetTrigger(hash);
		}
	}

	private void HandleAnimResetTriggerMsg(int hash)
	{
		if (animator.enabled)
		{
			animator.ResetTrigger(hash);
		}
	}

	private ulong NextDirtyBits()
	{
		ulong num = 0uL;
		for (int i = 0; i < parameters.Length; i++)
		{
			AnimatorControllerParameter animatorControllerParameter = parameters[i];
			bool flag = false;
			if (animatorControllerParameter.type == AnimatorControllerParameterType.Int)
			{
				int integer = animator.GetInteger(animatorControllerParameter.nameHash);
				flag = integer != lastIntParameters[i];
				if (flag)
				{
					lastIntParameters[i] = integer;
				}
			}
			else if (animatorControllerParameter.type == AnimatorControllerParameterType.Float)
			{
				float num2 = animator.GetFloat(animatorControllerParameter.nameHash);
				flag = Mathf.Abs(num2 - lastFloatParameters[i]) > 0.001f;
				if (flag)
				{
					lastFloatParameters[i] = num2;
				}
			}
			else if (animatorControllerParameter.type == AnimatorControllerParameterType.Bool)
			{
				bool flag2 = animator.GetBool(animatorControllerParameter.nameHash);
				flag = flag2 != lastBoolParameters[i];
				if (flag)
				{
					lastBoolParameters[i] = flag2;
				}
			}
			if (flag)
			{
				num |= (ulong)(1L << i);
			}
		}
		return num;
	}

	private bool WriteParameters(NetworkWriter writer, bool forceAll = false)
	{
		ulong num = (forceAll ? ulong.MaxValue : NextDirtyBits());
		writer.WritePackedUInt64(num);
		for (int i = 0; i < parameters.Length; i++)
		{
			if ((num & (ulong)(1L << i)) != 0L)
			{
				AnimatorControllerParameter animatorControllerParameter = parameters[i];
				if (animatorControllerParameter.type == AnimatorControllerParameterType.Int)
				{
					int integer = animator.GetInteger(animatorControllerParameter.nameHash);
					writer.WritePackedInt32(integer);
				}
				else if (animatorControllerParameter.type == AnimatorControllerParameterType.Float)
				{
					float value = animator.GetFloat(animatorControllerParameter.nameHash);
					writer.WriteSingle(value);
				}
				else if (animatorControllerParameter.type == AnimatorControllerParameterType.Bool)
				{
					bool value2 = animator.GetBool(animatorControllerParameter.nameHash);
					writer.WriteBoolean(value2);
				}
			}
		}
		return num != 0;
	}

	private void ReadParameters(NetworkReader reader)
	{
		bool flag = animator.enabled;
		ulong num = reader.ReadPackedUInt64();
		for (int i = 0; i < parameters.Length; i++)
		{
			if ((num & (ulong)(1L << i)) == 0L)
			{
				continue;
			}
			AnimatorControllerParameter animatorControllerParameter = parameters[i];
			if (animatorControllerParameter.type == AnimatorControllerParameterType.Int)
			{
				int value = reader.ReadPackedInt32();
				if (flag)
				{
					animator.SetInteger(animatorControllerParameter.nameHash, value);
				}
			}
			else if (animatorControllerParameter.type == AnimatorControllerParameterType.Float)
			{
				float num2 = reader.ReadSingle();
				if (flag)
				{
					if (smoothFloats)
					{
						float num3 = animator.GetFloat(animatorControllerParameter.nameHash);
						float num4 = syncInterval + fallBehind;
						float rate = Mathf.Abs(num3 - num2) / num4;
						_floatTargets[animatorControllerParameter.nameHash] = new LerpingFloat(rate, num2);
					}
					else
					{
						animator.SetFloat(animatorControllerParameter.nameHash, num2);
					}
				}
			}
			else if (animatorControllerParameter.type == AnimatorControllerParameterType.Bool)
			{
				bool value2 = reader.ReadBoolean();
				if (flag)
				{
					animator.SetBool(animatorControllerParameter.nameHash, value2);
				}
			}
		}
	}

	public override bool OnSerialize(NetworkWriter writer, bool initialState)
	{
		if (initialState)
		{
			for (int i = 0; i < animator.layerCount; i++)
			{
				if (animator.IsInTransition(i))
				{
					AnimatorStateInfo nextAnimatorStateInfo = animator.GetNextAnimatorStateInfo(i);
					writer.WriteInt32(nextAnimatorStateInfo.fullPathHash);
					writer.WriteSingle(nextAnimatorStateInfo.normalizedTime);
				}
				else
				{
					AnimatorStateInfo currentAnimatorStateInfo = animator.GetCurrentAnimatorStateInfo(i);
					writer.WriteInt32(currentAnimatorStateInfo.fullPathHash);
					writer.WriteSingle(currentAnimatorStateInfo.normalizedTime);
				}
				writer.WriteSingle(animator.GetLayerWeight(i));
			}
			WriteParameters(writer, initialState);
			return true;
		}
		return false;
	}

	public override void OnDeserialize(NetworkReader reader, bool initialState)
	{
		if (initialState)
		{
			for (int i = 0; i < animator.layerCount; i++)
			{
				int stateNameHash = reader.ReadInt32();
				float normalizedTime = reader.ReadSingle();
				animator.SetLayerWeight(i, reader.ReadSingle());
				animator.Play(stateNameHash, i, normalizedTime);
			}
			ReadParameters(reader);
		}
	}

	public void SetTrigger(string triggerName)
	{
		SetTrigger(Animator.StringToHash(triggerName));
	}

	public void SetTrigger(int hash)
	{
		if (clientAuthority)
		{
			if (!base.isClient)
			{
				logger.LogWarning("Tried to set animation in the server for a client-controlled animator");
				return;
			}
			if (!base.hasAuthority)
			{
				logger.LogWarning("Only the client with authority can set animations");
				return;
			}
			if (ClientScene.readyConnection != null)
			{
				CmdOnAnimationTriggerServerMessage(hash);
			}
			HandleAnimTriggerMsg(hash);
		}
		else if (!base.isServer)
		{
			logger.LogWarning("Tried to set animation in the client for a server-controlled animator");
		}
		else
		{
			HandleAnimTriggerMsg(hash);
			RpcOnAnimationTriggerClientMessage(hash);
		}
	}

	public void ResetTrigger(string triggerName)
	{
		ResetTrigger(Animator.StringToHash(triggerName));
	}

	public void ResetTrigger(int hash)
	{
		if (clientAuthority)
		{
			if (!base.isClient)
			{
				logger.LogWarning("Tried to reset animation in the server for a client-controlled animator");
				return;
			}
			if (!base.hasAuthority)
			{
				logger.LogWarning("Only the client with authority can reset animations");
				return;
			}
			if (ClientScene.readyConnection != null)
			{
				CmdOnAnimationResetTriggerServerMessage(hash);
			}
			HandleAnimResetTriggerMsg(hash);
		}
		else if (!base.isServer)
		{
			logger.LogWarning("Tried to reset animation in the client for a server-controlled animator");
		}
		else
		{
			HandleAnimResetTriggerMsg(hash);
			RpcOnAnimationResetTriggerClientMessage(hash);
		}
	}

	[Command]
	private void CmdOnAnimationServerMessage(int stateHash, float normalizedTime, int layerId, float weight, byte[] parameters)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(stateHash);
		writer.WriteSingle(normalizedTime);
		writer.WritePackedInt32(layerId);
		writer.WriteSingle(weight);
		writer.WriteBytesAndSize(parameters);
		SendCommandInternal(typeof(FlexNetworkAnimator), "CmdOnAnimationServerMessage", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command]
	private void CmdOnAnimationParametersServerMessage(byte[] parameters)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBytesAndSize(parameters);
		SendCommandInternal(typeof(FlexNetworkAnimator), "CmdOnAnimationParametersServerMessage", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command]
	private void CmdOnAnimationTriggerServerMessage(int hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(hash);
		SendCommandInternal(typeof(FlexNetworkAnimator), "CmdOnAnimationTriggerServerMessage", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command]
	private void CmdOnAnimationResetTriggerServerMessage(int hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(hash);
		SendCommandInternal(typeof(FlexNetworkAnimator), "CmdOnAnimationResetTriggerServerMessage", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcOnAnimationClientMessage(int stateHash, float normalizedTime, int layerId, float weight, byte[] parameters)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(stateHash);
		writer.WriteSingle(normalizedTime);
		writer.WritePackedInt32(layerId);
		writer.WriteSingle(weight);
		writer.WriteBytesAndSize(parameters);
		SendRPCInternal(typeof(FlexNetworkAnimator), "RpcOnAnimationClientMessage", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcOnAnimationParametersClientMessage(byte[] parameters)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBytesAndSize(parameters);
		SendRPCInternal(typeof(FlexNetworkAnimator), "RpcOnAnimationParametersClientMessage", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcOnAnimationTriggerClientMessage(int hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(hash);
		SendRPCInternal(typeof(FlexNetworkAnimator), "RpcOnAnimationTriggerClientMessage", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcOnAnimationResetTriggerClientMessage(int hash)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(hash);
		SendRPCInternal(typeof(FlexNetworkAnimator), "RpcOnAnimationResetTriggerClientMessage", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	protected virtual void Reset()
	{
		if (animator == null)
		{
			animator = GetComponent<Animator>();
		}
	}

	static FlexNetworkAnimator()
	{
		logger = LogFactory.GetLogger(typeof(FlexNetworkAnimator));
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkAnimator), "CmdOnAnimationServerMessage", InvokeCmdCmdOnAnimationServerMessage, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkAnimator), "CmdOnAnimationParametersServerMessage", InvokeCmdCmdOnAnimationParametersServerMessage, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkAnimator), "CmdOnAnimationTriggerServerMessage", InvokeCmdCmdOnAnimationTriggerServerMessage, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkAnimator), "CmdOnAnimationResetTriggerServerMessage", InvokeCmdCmdOnAnimationResetTriggerServerMessage, false);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkAnimator), "RpcOnAnimationClientMessage", InvokeRpcRpcOnAnimationClientMessage);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkAnimator), "RpcOnAnimationParametersClientMessage", InvokeRpcRpcOnAnimationParametersClientMessage);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkAnimator), "RpcOnAnimationTriggerClientMessage", InvokeRpcRpcOnAnimationTriggerClientMessage);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkAnimator), "RpcOnAnimationResetTriggerClientMessage", InvokeRpcRpcOnAnimationResetTriggerClientMessage);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdOnAnimationServerMessage(int stateHash, float normalizedTime, int layerId, float weight, byte[] parameters)
	{
		if (!clientAuthority)
		{
			return;
		}
		if (logger.LogEnabled())
		{
			logger.Log("OnAnimationMessage for netId=" + base.netId);
		}
		using (PooledNetworkReader reader = NetworkReaderPool.GetReader(parameters))
		{
			HandleAnimMsg(stateHash, normalizedTime, layerId, weight, reader);
			RpcOnAnimationClientMessage(stateHash, normalizedTime, layerId, weight, parameters);
		}
	}

	protected static void InvokeCmdCmdOnAnimationServerMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdOnAnimationServerMessage called on client.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallCmdOnAnimationServerMessage(reader.ReadPackedInt32(), reader.ReadSingle(), reader.ReadPackedInt32(), reader.ReadSingle(), reader.ReadBytesAndSize());
		}
	}

	private void CallCmdOnAnimationParametersServerMessage(byte[] parameters)
	{
		if (!clientAuthority)
		{
			return;
		}
		using (PooledNetworkReader reader = NetworkReaderPool.GetReader(parameters))
		{
			HandleAnimParamsMsg(reader);
			RpcOnAnimationParametersClientMessage(parameters);
		}
	}

	protected static void InvokeCmdCmdOnAnimationParametersServerMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdOnAnimationParametersServerMessage called on client.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallCmdOnAnimationParametersServerMessage(reader.ReadBytesAndSize());
		}
	}

	private void CallCmdOnAnimationTriggerServerMessage(int hash)
	{
		if (clientAuthority)
		{
			if (!base.isClient)
			{
				HandleAnimTriggerMsg(hash);
			}
			RpcOnAnimationTriggerClientMessage(hash);
		}
	}

	protected static void InvokeCmdCmdOnAnimationTriggerServerMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdOnAnimationTriggerServerMessage called on client.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallCmdOnAnimationTriggerServerMessage(reader.ReadPackedInt32());
		}
	}

	private void CallCmdOnAnimationResetTriggerServerMessage(int hash)
	{
		if (clientAuthority)
		{
			if (!base.isClient)
			{
				HandleAnimResetTriggerMsg(hash);
			}
			RpcOnAnimationResetTriggerClientMessage(hash);
		}
	}

	protected static void InvokeCmdCmdOnAnimationResetTriggerServerMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdOnAnimationResetTriggerServerMessage called on client.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallCmdOnAnimationResetTriggerServerMessage(reader.ReadPackedInt32());
		}
	}

	private void CallRpcOnAnimationClientMessage(int stateHash, float normalizedTime, int layerId, float weight, byte[] parameters)
	{
		if (clientAuthority && !syncToOwner && base.hasAuthority)
		{
			return;
		}
		using (PooledNetworkReader reader = NetworkReaderPool.GetReader(parameters))
		{
			HandleAnimMsg(stateHash, normalizedTime, layerId, weight, reader);
		}
	}

	protected static void InvokeRpcRpcOnAnimationClientMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcOnAnimationClientMessage called on server.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallRpcOnAnimationClientMessage(reader.ReadPackedInt32(), reader.ReadSingle(), reader.ReadPackedInt32(), reader.ReadSingle(), reader.ReadBytesAndSize());
		}
	}

	private void CallRpcOnAnimationParametersClientMessage(byte[] parameters)
	{
		if (clientAuthority && !syncToOwner && base.hasAuthority)
		{
			return;
		}
		using (PooledNetworkReader reader = NetworkReaderPool.GetReader(parameters))
		{
			HandleAnimParamsMsg(reader);
		}
	}

	protected static void InvokeRpcRpcOnAnimationParametersClientMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcOnAnimationParametersClientMessage called on server.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallRpcOnAnimationParametersClientMessage(reader.ReadBytesAndSize());
		}
	}

	private void CallRpcOnAnimationTriggerClientMessage(int hash)
	{
		if (!base.isServer && (!clientAuthority || syncToOwner || !base.hasAuthority))
		{
			HandleAnimTriggerMsg(hash);
		}
	}

	protected static void InvokeRpcRpcOnAnimationTriggerClientMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcOnAnimationTriggerClientMessage called on server.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallRpcOnAnimationTriggerClientMessage(reader.ReadPackedInt32());
		}
	}

	private void CallRpcOnAnimationResetTriggerClientMessage(int hash)
	{
		if (!base.isServer && (!clientAuthority || syncToOwner || !base.hasAuthority))
		{
			HandleAnimResetTriggerMsg(hash);
		}
	}

	protected static void InvokeRpcRpcOnAnimationResetTriggerClientMessage(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcOnAnimationResetTriggerClientMessage called on server.");
		}
		else
		{
			((FlexNetworkAnimator)obj).CallRpcOnAnimationResetTriggerClientMessage(reader.ReadPackedInt32());
		}
	}
}
