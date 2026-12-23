using System;
using System.Runtime.InteropServices;
using FlexNetworkTransformsUtils;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class FlexNetworkTransform : NetworkBehaviour
{
	private class ExtrapolationData
	{
		public float Remaining;

		public Vector3 Position;

		public float TransformOffset;
	}

	private struct MoveRateData
	{
		public float Position;

		public float Rotation;

		public float Scale;
	}

	private class TargetSyncData
	{
		public readonly TransformSyncData GoalData;

		public readonly MoveRateData MoveRates;

		public readonly ExtrapolationData Extrapolation;

		public TargetSyncData(TransformSyncData goalData, MoveRateData moveRates, ExtrapolationData extrapolationData)
		{
			GoalData = goalData;
			MoveRates = moveRates;
			Extrapolation = extrapolationData;
		}
	}

	[Serializable]
	private enum SynchronizeTypes
	{
		Normal = 0,
		NoSynchronization = 1
	}

	[Serializable]
	private enum IntervalTypes
	{
		Timed = 0,
		FixedUpdate = 1
	}

	public Transform TargetTransform;

	[Tooltip("True to synchronize using localSpace rather than worldSpace. If you are to child this object throughout it's lifespan using worldspace is recommended. However, when using worldspace synchronization may not behave properly on VR. LocalSpace is the default.")]
	[SerializeField]
	private bool _useLocalSpace;

	[Tooltip("How to operate synchronization timings. Timed will synchronized every specified interval while FixedUpdate will synchronize every FixedUpdate.")]
	[SerializeField]
	private IntervalTypes _intervalType = IntervalTypes.FixedUpdate;

	[Tooltip("How often to synchronize this transform.")]
	[Range(0.01f, 0.5f)]
	[SerializeField]
	private float _synchronizeInterval = 0.1f;

	[Tooltip("True to synchronize using the reliable channel. False to synchronize using the unreliable channel. Your project must use 0 as reliable, and 1 as unreliable for this to function properly.")]
	[SerializeField]
	private bool _reliable;

	[Tooltip("True to synchronize data anytime it has changed. False to allow greater differences before synchronizing.")]
	[SerializeField]
	private bool _preciseSynchronization;

	[Tooltip("How far in the past objects should be for interpolation. Higher values will result in smoother movement with network fluctuations but lower values will result in objects being closer to their actual position. Lower values can generally be used for longer synchronization intervals.")]
	[Range(0f, 0.5f)]
	[SerializeField]
	private float _interpolationFallbehind = 0.06f;

	[Tooltip("How long to extrapolate when data is expected but does not arrive. Smaller values are best for fast synchronization intervals. For precision or fast reaction games you may want to use no extrapolation or only one or two synchronization intervals worth. Extrapolation is client-side only.")]
	[Range(0f, 5f)]
	[SerializeField]
	private float _extrapolationSpan = 0.05f;

	[Tooltip("True if using client authoritative movement.")]
	[SerializeField]
	private bool _clientAuthoritative;

	[Tooltip("True to synchronize server results back to owner. Typically used when you are sending inputs to the server and are relying on the server response to move the transform.")]
	[SerializeField]
	private bool _synchronizeToOwner;

	[Tooltip("Synchronize options for position.")]
	[SerializeField]
	private SynchronizeTypes _synchronizePosition;

	[Tooltip("Euler axes on the rotation to snap into place rather than move towards over time.")]
	[SerializeField]
	[BitMask(typeof(Axes))]
	private Axes _snapPosition;

	[Tooltip("Synchronize states for position.")]
	[SerializeField]
	private SynchronizeTypes _synchronizeRotation;

	[Tooltip("Euler axes on the rotation to snap into place rather than move towards over time.")]
	[SerializeField]
	[BitMask(typeof(Axes))]
	private Axes _snapRotation;

	[Tooltip("Synchronize states for scale.")]
	[SerializeField]
	private SynchronizeTypes _synchronizeScale;

	[Tooltip("Euler axes on the scale to snap into place rather than move towards over time.")]
	[SerializeField]
	[BitMask(typeof(Axes))]
	private Axes _snapScale;

	private TransformSyncData _clientSyncData;

	private TransformSyncData _serverSyncData;

	private float _nextClientSendTime;

	private double _lastClientSequenceId = -1.0;

	private float _nextServerSendTime;

	private double _lastServerSequenceId = -1.0;

	private TargetSyncData _targetSyncData;

	private bool _clientSettleSent;

	private bool _serverSettleSent;

	private int _lastFixedFrame = -1;

	private bool _requestedInitialData;

	[NonSerialized]
	public bool isGrabbed;

	private bool isChild;

	[NonSerialized]
	[SyncVar(hook = "OnFrozenChanged")]
	public bool frozen;

	protected bool UseLocalSpace
	{
		get
		{
			return _useLocalSpace;
		}
	}

	protected bool ClientAuthoritative
	{
		get
		{
			return _clientAuthoritative;
		}
	}

	public bool Networkfrozen
	{
		get
		{
			return frozen;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref frozen))
			{
				bool oldFrozen = frozen;
				SetSyncVar(value, ref frozen, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnFrozenChanged(oldFrozen, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	public void SetSnapPosition(Axes value)
	{
		_snapPosition = value;
	}

	public void SetSnapRotation(Axes value)
	{
		_snapRotation = value;
	}

	public void SetSnapScale(Axes value)
	{
		_snapScale = value;
	}

	private void Awake()
	{
		if (TargetTransform == null)
		{
			TargetTransform = base.transform;
		}
		else
		{
			isChild = true;
		}
		Rigidbody component;
		Selectable component2;
		if (!NetworkServer.active && NetworkClient.active && TargetTransform.GetComponent<Rigidbody>(out component) && TargetTransform.GetComponent<Selectable>(out component2) && component2.isGrabbable)
		{
			component.isKinematic = true;
		}
	}

	private void Update()
	{
		if (!NetworkManager.IsSinglePlayer && !(TargetTransform == null) && base.enabled)
		{
			CheckSendToServer();
			CheckSendToClients();
			MoveTowardsTargetSyncData();
			if (base.isClientOnly && isChild)
			{
				RequestTransformProperties();
			}
		}
	}

	private void FixedUpdate()
	{
		if (!NetworkManager.IsSinglePlayer && !(TargetTransform == null) && base.enabled && Time.frameCount != _lastFixedFrame)
		{
			_lastFixedFrame = Time.frameCount;
			CheckSendToServer();
			CheckSendToClients();
		}
	}

	private float ReturnSyncInterval()
	{
		if (_intervalType != IntervalTypes.FixedUpdate)
		{
			return _synchronizeInterval;
		}
		return Time.fixedDeltaTime;
	}

	private void CheckSendToServer()
	{
		if (_intervalType == IntervalTypes.Timed)
		{
			if (Time.inFixedTimeStep || Time.time < _nextClientSendTime)
			{
				return;
			}
		}
		else if (!Time.inFixedTimeStep)
		{
			return;
		}
		if (!ClientAuthoritative || !base.isClient || !base.hasAuthority)
		{
			return;
		}
		SyncProperties sp = ReturnDifferentProperties(_clientSyncData);
		bool useReliable = _reliable;
		if (CanSendProperties(ref sp, ref _clientSettleSent, ref useReliable))
		{
			ApplyRequiredSyncProperties(ref sp);
			_nextClientSendTime = Time.time + _synchronizeInterval;
			_clientSyncData = new TransformSyncData((byte)sp, NetworkTime.time, TargetTransform.GetPosition(UseLocalSpace), TargetTransform.GetRotation(UseLocalSpace), TargetTransform.GetScale());
			if (useReliable)
			{
				CmdSendSyncDataReliable(_clientSyncData);
			}
			else
			{
				CmdSendSyncDataUnreliable(_clientSyncData);
			}
		}
	}

	private void CheckSendToClients()
	{
		if (_intervalType == IntervalTypes.Timed)
		{
			if (Time.inFixedTimeStep || Time.time < _nextServerSendTime)
			{
				return;
			}
		}
		else if (!Time.inFixedTimeStep)
		{
			return;
		}
		if (!base.isServer)
		{
			return;
		}
		bool flag = _targetSyncData == null;
		SyncProperties sp = ((!flag) ? ReturnDifferentProperties(_serverSyncData, _targetSyncData) : ReturnDifferentProperties(_serverSyncData));
		bool useReliable = _reliable;
		if (CanSendProperties(ref sp, ref _serverSettleSent, ref useReliable))
		{
			ApplyRequiredSyncProperties(ref sp);
			_nextServerSendTime = Time.time + _synchronizeInterval;
			if (!flag)
			{
				_serverSyncData = new TransformSyncData((byte)sp, NetworkTime.time, _targetSyncData.GoalData.Position, _targetSyncData.GoalData.Rotation, _targetSyncData.GoalData.Scale);
			}
			else
			{
				_serverSyncData = new TransformSyncData((byte)sp, NetworkTime.time, TargetTransform.GetPosition(UseLocalSpace), TargetTransform.GetRotation(UseLocalSpace), TargetTransform.GetScale());
			}
			if (useReliable)
			{
				RpcSendSyncDataReliable(_serverSyncData);
			}
			else
			{
				RpcSendSyncDataUnreliable(_serverSyncData);
			}
		}
	}

	private void ApplyRequiredSyncProperties(ref SyncProperties sp)
	{
		if (!_reliable)
		{
			sp |= ReturnConfiguredSynchronizedProperties() | SyncProperties.Sequenced;
		}
		else if (EnumContains.SyncPropertiesContains(sp, SyncProperties.Settled))
		{
			sp |= ReturnConfiguredSynchronizedProperties();
		}
	}

	private SyncProperties ReturnConfiguredSynchronizedProperties()
	{
		SyncProperties syncProperties = SyncProperties.None;
		if (_synchronizePosition == SynchronizeTypes.Normal)
		{
			syncProperties |= SyncProperties.Position;
		}
		if (_synchronizeRotation == SynchronizeTypes.Normal)
		{
			syncProperties |= SyncProperties.Rotation;
		}
		if (_synchronizeScale == SynchronizeTypes.Normal)
		{
			syncProperties |= SyncProperties.Scale;
		}
		return syncProperties;
	}

	private bool CanSendProperties(ref SyncProperties sp, ref bool settleSent, ref bool useReliable)
	{
		if (sp == SyncProperties.None)
		{
			if (_reliable && _extrapolationSpan == 0f)
			{
				return false;
			}
			if (settleSent)
			{
				return false;
			}
			settleSent = true;
			useReliable = true;
			sp |= SyncProperties.Settled;
			return true;
		}
		settleSent = false;
		return true;
	}

	private SyncProperties ReturnDifferentProperties(TransformSyncData data)
	{
		return ReturnDifferentProperties(data, null);
	}

	private SyncProperties ReturnDifferentProperties(TransformSyncData data, TargetSyncData targetData)
	{
		if (data == null)
		{
			return SyncProperties.Position | SyncProperties.Rotation | SyncProperties.Scale;
		}
		SyncProperties syncProperties = SyncProperties.None;
		if (_synchronizePosition == SynchronizeTypes.Normal && !PositionMatches(data, targetData, _preciseSynchronization))
		{
			syncProperties |= SyncProperties.Position;
		}
		if (_synchronizeRotation == SynchronizeTypes.Normal && !RotationMatches(data, targetData, _preciseSynchronization))
		{
			syncProperties |= SyncProperties.Rotation;
		}
		if (_synchronizeScale == SynchronizeTypes.Normal && !ScaleMatches(data, targetData, _preciseSynchronization))
		{
			syncProperties |= SyncProperties.Scale;
		}
		return syncProperties;
	}

	private void MoveTowardsTargetSyncData()
	{
		if (_targetSyncData == null)
		{
			return;
		}
		if (base.isServer && ClientAuthoritative && base.connectionToClient == null && _targetSyncData != null)
		{
			_targetSyncData = null;
		}
		else
		{
			if ((base.hasAuthority && ClientAuthoritative) || (base.hasAuthority && !ClientAuthoritative && !_synchronizeToOwner))
			{
				return;
			}
			bool flag = _targetSyncData.Extrapolation != null && _targetSyncData.Extrapolation.Remaining > 0f;
			if (SyncDataMatchesTransform(_targetSyncData.GoalData, true) && !flag)
			{
				return;
			}
			if (isGrabbed)
			{
				TargetTransform.SetScale(_targetSyncData.GoalData.Scale);
				return;
			}
			Vector3 target = (flag ? _targetSyncData.Extrapolation.Position : _targetSyncData.GoalData.Position);
			TargetTransform.SetPosition(UseLocalSpace, Vector3.MoveTowards(TargetTransform.GetPosition(UseLocalSpace), target, _targetSyncData.MoveRates.Position * Time.deltaTime));
			TargetTransform.SetRotation(UseLocalSpace, Quaternion.RotateTowards(TargetTransform.GetRotation(UseLocalSpace), _targetSyncData.GoalData.Rotation, _targetSyncData.MoveRates.Rotation * Time.deltaTime));
			TargetTransform.SetScale(Vector3.MoveTowards(TargetTransform.GetScale(), _targetSyncData.GoalData.Scale, _targetSyncData.MoveRates.Scale * Time.deltaTime));
			if (flag)
			{
				_targetSyncData.Extrapolation.Remaining -= Time.deltaTime;
			}
		}
	}

	private bool SnapAll(Axes axes)
	{
		return axes == (Axes.X | Axes.Y | Axes.Z);
	}

	private bool SyncDataMatchesTransform(TransformSyncData data, bool precise)
	{
		if (data == null)
		{
			return false;
		}
		if (PositionMatches(data, null, precise) && RotationMatches(data, null, precise))
		{
			return ScaleMatches(data, null, precise);
		}
		return false;
	}

	private bool PositionMatches(TransformSyncData data, TargetSyncData targetData, bool precise)
	{
		if (data == null)
		{
			return false;
		}
		if (precise)
		{
			if (targetData == null)
			{
				return TargetTransform.GetPosition(UseLocalSpace) == data.Position;
			}
			return targetData.GoalData.Position == data.Position;
		}
		float num = ((targetData != null) ? Vector3.SqrMagnitude(targetData.GoalData.Position - data.Position) : Vector3.SqrMagnitude(TargetTransform.GetPosition(UseLocalSpace) - data.Position));
		return num < 0.0001f;
	}

	private bool RotationMatches(TransformSyncData data, TargetSyncData targetData, bool precise)
	{
		if (data == null)
		{
			return false;
		}
		Quaternion r = ((targetData == null) ? TargetTransform.GetRotation(UseLocalSpace) : targetData.GoalData.Rotation);
		if (precise)
		{
			return r.Matches(data.Rotation, 0.0001f);
		}
		return r.Matches(data.Rotation, 1f);
	}

	private bool ScaleMatches(TransformSyncData data, TargetSyncData targetData, bool precise)
	{
		if (data == null)
		{
			return false;
		}
		Vector3 vector = ((targetData == null) ? TargetTransform.GetScale() : targetData.GoalData.Scale);
		if (precise)
		{
			return TargetTransform.GetScale() == data.Scale;
		}
		return Vector3.SqrMagnitude(vector - data.Scale) < 0.0001f;
	}

	[Command(channel = 0)]
	private void CmdSendSyncDataReliable(TransformSyncData data)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteTransformSyncData(data);
		SendCommandInternal(typeof(FlexNetworkTransform), "CmdSendSyncDataReliable", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(channel = 1)]
	private void CmdSendSyncDataUnreliable(TransformSyncData data)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteTransformSyncData(data);
		SendCommandInternal(typeof(FlexNetworkTransform), "CmdSendSyncDataUnreliable", writer, 1);
		NetworkWriterPool.Recycle(writer);
	}

	private void RequestTransformProperties()
	{
		if (NetworkClient.active && !_requestedInitialData && (!base.hasAuthority || !ClientAuthoritative) && !(ClientScene.localPlayer == null) && !(TargetTransform == null))
		{
			_requestedInitialData = true;
			CmdSendProperties(ClientScene.localPlayer);
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdSendProperties(NetworkIdentity localPlayer)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteNetworkIdentity(localPlayer);
		SendCommandInternal(typeof(FlexNetworkTransform), "CmdSendProperties", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[TargetRpc]
	private void TargetSendProperties(NetworkConnection conn, Vector3 pos, Quaternion rot, Vector3 scale)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteVector3(pos);
		writer.WriteQuaternion(rot);
		writer.WriteVector3(scale);
		SendTargetRPCInternal(conn, typeof(FlexNetworkTransform), "TargetSendProperties", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Server]
	private void ClientDataReceived(TransformSyncData data)
	{
		if (!NetworkServer.active)
		{
			Debug.LogWarning("[Server] function 'System.Void FlexNetworkTransform::ClientDataReceived(FlexNetworkTransformsUtils.TransformSyncData)' called on client");
		}
		else if (!base.hasAuthority && !OutOfSequence(data, ref _lastClientSequenceId) && base.enabled)
		{
			if (isChild && !_requestedInitialData)
			{
				ApplyGoalData(data, _targetSyncData);
				ApplyTransformSnapping(data, true);
				_requestedInitialData = true;
			}
			else if (base.isServerOnly)
			{
				ApplyGoalData(data, _targetSyncData);
				ApplyTransformSnapping(data, true);
			}
			else
			{
				ExtrapolationData extrapolationData = SetExtrapolation(data, _targetSyncData);
				MoveRateData moveRates = SetMoveRates(data);
				ApplyGoalData(data, _targetSyncData);
				ApplyTransformSnapping(data, false);
				_targetSyncData = new TargetSyncData(data, moveRates, extrapolationData);
			}
		}
	}

	private bool OutOfSequence(TransformSyncData data, ref double lastSequence)
	{
		if (EnumContains.SyncPropertiesContains((SyncProperties)data.SyncProperties, SyncProperties.Sequenced))
		{
			if (data.SequenceId < lastSequence)
			{
				return true;
			}
			lastSequence = data.SequenceId;
		}
		return false;
	}

	private MoveRateData SetMoveRates(TransformSyncData data)
	{
		float num = ReturnSyncInterval() + _interpolationFallbehind;
		MoveRateData result = default(MoveRateData);
		float num2 = Vector3.Distance(TargetTransform.GetPosition(UseLocalSpace), data.Position);
		result.Position = num2 / num;
		num2 = Quaternion.Angle(TargetTransform.GetRotation(UseLocalSpace), data.Rotation);
		result.Rotation = num2 / num;
		num2 = Vector3.Distance(TargetTransform.GetScale(), data.Scale);
		result.Scale = num2 / num;
		return result;
	}

	private ExtrapolationData SetExtrapolation(TransformSyncData data, TargetSyncData previousTargetSyncData)
	{
		if (_extrapolationSpan == 0f || previousTargetSyncData == null)
		{
			return null;
		}
		if (EnumContains.SyncPropertiesContains((SyncProperties)data.SyncProperties, SyncProperties.Settled))
		{
			return null;
		}
		Vector3 vector = data.Position - previousTargetSyncData.GoalData.Position;
		if ((data.Position - TargetTransform.GetPosition(UseLocalSpace)).normalized != vector.normalized)
		{
			return null;
		}
		float num = _extrapolationSpan / ReturnSyncInterval();
		return new ExtrapolationData
		{
			Position = data.Position + vector * num,
			Remaining = ReturnSyncInterval() + _extrapolationSpan,
			TransformOffset = 0f
		};
	}

	private void ApplyTransformSnapping(TransformSyncData targetData, bool snapAll)
	{
		SyncProperties syncProperties = (SyncProperties)targetData.SyncProperties;
		if (snapAll || EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Position))
		{
			if (snapAll || SnapAll(_snapPosition))
			{
				TargetTransform.SetPosition(UseLocalSpace, targetData.Position);
			}
			else
			{
				if (EnumContains.AxesContains(_snapPosition, Axes.X))
				{
					TargetTransform.SetPosition(UseLocalSpace, new Vector3(targetData.Position.x, TargetTransform.GetPosition(UseLocalSpace).y, TargetTransform.GetPosition(UseLocalSpace).z));
				}
				if (EnumContains.AxesContains(_snapPosition, Axes.Y))
				{
					TargetTransform.SetPosition(UseLocalSpace, new Vector3(TargetTransform.GetPosition(UseLocalSpace).x, targetData.Position.y, TargetTransform.GetPosition(UseLocalSpace).z));
				}
				if (EnumContains.AxesContains(_snapPosition, Axes.Z))
				{
					TargetTransform.SetPosition(UseLocalSpace, new Vector3(TargetTransform.GetPosition(UseLocalSpace).x, TargetTransform.GetPosition(UseLocalSpace).y, targetData.Position.z));
				}
			}
		}
		if (snapAll || EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Rotation))
		{
			if (snapAll || SnapAll(_snapRotation))
			{
				TargetTransform.SetRotation(UseLocalSpace, targetData.Rotation);
			}
			else if (_snapRotation != 0)
			{
				Vector3 eulerAngles = TargetTransform.GetRotation(UseLocalSpace).eulerAngles;
				Vector3 eulerAngles2 = targetData.Rotation.eulerAngles;
				if (EnumContains.AxesContains(_snapRotation, Axes.X))
				{
					eulerAngles.x = eulerAngles2.x;
				}
				if (EnumContains.AxesContains(_snapRotation, Axes.Y))
				{
					eulerAngles.y = eulerAngles2.y;
				}
				if (EnumContains.AxesContains(_snapRotation, Axes.Z))
				{
					eulerAngles.z = eulerAngles2.z;
				}
				TargetTransform.SetRotation(UseLocalSpace, Quaternion.Euler(eulerAngles));
			}
		}
		if (!snapAll && !EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Scale))
		{
			return;
		}
		if (snapAll || SnapAll(_snapScale))
		{
			TargetTransform.SetScale(targetData.Scale);
			return;
		}
		if (EnumContains.AxesContains(_snapScale, Axes.X))
		{
			TargetTransform.SetScale(new Vector3(targetData.Scale.x, TargetTransform.GetScale().y, TargetTransform.GetScale().z));
		}
		if (EnumContains.AxesContains(_snapScale, Axes.Y))
		{
			TargetTransform.SetPosition(UseLocalSpace, new Vector3(TargetTransform.GetScale().x, targetData.Scale.y, TargetTransform.GetScale().z));
		}
		if (EnumContains.AxesContains(_snapScale, Axes.Z))
		{
			TargetTransform.SetPosition(UseLocalSpace, new Vector3(TargetTransform.GetScale().x, TargetTransform.GetScale().y, targetData.Scale.z));
		}
	}

	[ClientRpc(channel = 0)]
	private void RpcSendSyncDataReliable(TransformSyncData data)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteTransformSyncData(data);
		SendRPCInternal(typeof(FlexNetworkTransform), "RpcSendSyncDataReliable", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc(channel = 1)]
	private void RpcSendSyncDataUnreliable(TransformSyncData data)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteTransformSyncData(data);
		SendRPCInternal(typeof(FlexNetworkTransform), "RpcSendSyncDataUnreliable", writer, 1, false);
		NetworkWriterPool.Recycle(writer);
	}

	[Client]
	private void ServerDataReceived(TransformSyncData data)
	{
		if (!NetworkClient.active)
		{
			Debug.LogWarning("[Client] function 'System.Void FlexNetworkTransform::ServerDataReceived(FlexNetworkTransformsUtils.TransformSyncData)' called on server");
		}
		else if (!base.isServer && (!base.hasAuthority || (!ClientAuthoritative && (ClientAuthoritative || _synchronizeToOwner))) && !(TargetTransform == null) && !OutOfSequence(data, ref _lastServerSequenceId))
		{
			ExtrapolationData extrapolationData = SetExtrapolation(data, _targetSyncData);
			MoveRateData moveRates = SetMoveRates(data);
			ApplyGoalData(data, _targetSyncData);
			ApplyTransformSnapping(data, false);
			_targetSyncData = new TargetSyncData(data, moveRates, extrapolationData);
		}
	}

	private void ApplyGoalData(TransformSyncData goalData, TargetSyncData targetSyncData)
	{
		byte syncProperties = goalData.SyncProperties;
		if (!EnumContains.SyncPropertiesContains((SyncProperties)syncProperties, SyncProperties.Position))
		{
			if (targetSyncData == null)
			{
				goalData.Position = TargetTransform.GetPosition(UseLocalSpace);
			}
			else
			{
				goalData.Position = targetSyncData.GoalData.Position;
			}
		}
		if (!EnumContains.SyncPropertiesContains((SyncProperties)syncProperties, SyncProperties.Rotation))
		{
			if (targetSyncData == null)
			{
				goalData.Rotation = TargetTransform.GetRotation(UseLocalSpace);
			}
			else
			{
				goalData.Rotation = targetSyncData.GoalData.Rotation;
			}
		}
		if (!EnumContains.SyncPropertiesContains((SyncProperties)syncProperties, SyncProperties.Scale))
		{
			if (targetSyncData == null)
			{
				goalData.Scale = TargetTransform.GetScale();
			}
			else
			{
				goalData.Scale = targetSyncData.GoalData.Scale;
			}
		}
	}

	public void ForceDataRefresh()
	{
		_requestedInitialData = false;
		_serverSettleSent = false;
		_clientSettleSent = false;
		_targetSyncData = null;
	}

	private void OnFrozenChanged(bool oldFrozen, bool newFrozen)
	{
		if (!LevelManager.JustLoadedLevel)
		{
			if (newFrozen && NetworkServer.active)
			{
				NetworkPlayer.ForceOthersToRelease(TargetTransform.gameObject, true);
			}
			if (SelectableManager.SelectedObject == TargetTransform.gameObject)
			{
				SelectableManager.UpdateHighlightCommandBuffer();
			}
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdFreeze(bool frozen)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(frozen);
		SendCommandInternal(typeof(FlexNetworkTransform), "CmdFreeze", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static bool IsFrozen(Transform transform)
	{
		FlexNetworkTransform flex;
		if (FindFlex(transform, out flex) && flex.enabled)
		{
			return flex.frozen;
		}
		return false;
	}

	public static bool FindFlex(Transform transform, out FlexNetworkTransform flex)
	{
		if (transform.GetComponent<FlexNetworkTransform>(out flex))
		{
			return true;
		}
		CompoundObject component;
		if ((bool)transform.parent && transform.parent.GetComponent<CompoundObject>(out component))
		{
			FlexNetworkTransform[] components = component.GetComponents<FlexNetworkTransform>();
			foreach (FlexNetworkTransform flexNetworkTransform in components)
			{
				if (flexNetworkTransform.TargetTransform == transform)
				{
					flex = flexNetworkTransform;
					return true;
				}
			}
		}
		return false;
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSendSyncDataReliable(TransformSyncData data)
	{
		ClientDataReceived(data);
	}

	protected static void InvokeCmdCmdSendSyncDataReliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSendSyncDataReliable called on client.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallCmdSendSyncDataReliable(reader.ReadTransformSyncData());
		}
	}

	private void CallCmdSendSyncDataUnreliable(TransformSyncData data)
	{
		ClientDataReceived(data);
	}

	protected static void InvokeCmdCmdSendSyncDataUnreliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSendSyncDataUnreliable called on client.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallCmdSendSyncDataUnreliable(reader.ReadTransformSyncData());
		}
	}

	private void CallCmdSendProperties(NetworkIdentity localPlayer)
	{
		if (!(TargetTransform == null))
		{
			TargetSendProperties(localPlayer.connectionToClient, TargetTransform.GetPosition(UseLocalSpace), TargetTransform.GetRotation(UseLocalSpace), TargetTransform.GetScale());
		}
	}

	protected static void InvokeCmdCmdSendProperties(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSendProperties called on client.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallCmdSendProperties(reader.ReadNetworkIdentity());
		}
	}

	private void CallTargetSendProperties(NetworkConnection conn, Vector3 pos, Quaternion rot, Vector3 scale)
	{
		TargetTransform.SetPosition(UseLocalSpace, pos);
		TargetTransform.SetRotation(UseLocalSpace, rot);
		TargetTransform.SetScale(scale);
	}

	protected static void InvokeRpcTargetSendProperties(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("TargetRPC TargetSendProperties called on server.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallTargetSendProperties(ClientScene.readyConnection, reader.ReadVector3(), reader.ReadQuaternion(), reader.ReadVector3());
		}
	}

	private void CallRpcSendSyncDataReliable(TransformSyncData data)
	{
		ServerDataReceived(data);
	}

	protected static void InvokeRpcRpcSendSyncDataReliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSendSyncDataReliable called on server.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallRpcSendSyncDataReliable(reader.ReadTransformSyncData());
		}
	}

	private void CallRpcSendSyncDataUnreliable(TransformSyncData data)
	{
		ServerDataReceived(data);
	}

	protected static void InvokeRpcRpcSendSyncDataUnreliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSendSyncDataUnreliable called on server.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallRpcSendSyncDataUnreliable(reader.ReadTransformSyncData());
		}
	}

	public void CallCmdFreeze(bool frozen)
	{
		Networkfrozen = frozen;
		Rigidbody component;
		if (TargetTransform.GetComponent<Rigidbody>(out component))
		{
			component.isKinematic = frozen;
		}
		CompoundObject component2;
		if (base.gameObject.GetComponent<CompoundObject>(out component2))
		{
			component2.Freeze(TargetTransform, frozen);
		}
	}

	protected static void InvokeCmdCmdFreeze(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdFreeze called on client.");
		}
		else
		{
			((FlexNetworkTransform)obj).CallCmdFreeze(reader.ReadBoolean());
		}
	}

	static FlexNetworkTransform()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkTransform), "CmdSendSyncDataReliable", InvokeCmdCmdSendSyncDataReliable, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkTransform), "CmdSendSyncDataUnreliable", InvokeCmdCmdSendSyncDataUnreliable, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkTransform), "CmdSendProperties", InvokeCmdCmdSendProperties, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FlexNetworkTransform), "CmdFreeze", InvokeCmdCmdFreeze, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkTransform), "RpcSendSyncDataReliable", InvokeRpcRpcSendSyncDataReliable);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkTransform), "RpcSendSyncDataUnreliable", InvokeRpcRpcSendSyncDataUnreliable);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FlexNetworkTransform), "TargetSendProperties", InvokeRpcTargetSendProperties);
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(frozen);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(frozen);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = frozen;
			Networkfrozen = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref frozen))
			{
				OnFrozenChanged(flag, frozen);
			}
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool flag2 = frozen;
			Networkfrozen = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref frozen))
			{
				OnFrozenChanged(flag2, frozen);
			}
		}
	}
}
