using System;
using System.Collections;
using System.Runtime.InteropServices;
using EmuVR.InputManager;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class TimeManager : NetworkBehaviour
{
	private static TimeManager _instance;

	private float velocity;

	private float direction;

	private bool _prevRealTime;

	[SyncVar(hook = "SetRealTime")]
	private bool _realTime;

	public static float LastRealTime;

	private static float lastCustomTime;

	private static float timeZoneOffset;

	private float _prevTime;

	[SyncVar]
	private float _time;

	private static int _lastUpdateFrame;

	private static TimeSpan _timeSpan;

	public static TimeManager Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = Utils.FindObjectOfType<TimeManager>();
			}
			return _instance;
		}
	}

	public static bool RealTime
	{
		get
		{
			return Instance._realTime;
		}
		set
		{
			if (Instance.netId != 0)
			{
				Instance.CmdSetRealTime(value);
			}
			else
			{
				Instance.SetRealTime(Instance._prevRealTime, value);
			}
		}
	}

	public static float Time
	{
		get
		{
			return Instance._time;
		}
		set
		{
			Instance.Network_time = value;
		}
	}

	public static TimeSpan TimeSpan
	{
		get
		{
			if (_lastUpdateFrame != UnityEngine.Time.frameCount)
			{
				_lastUpdateFrame = UnityEngine.Time.frameCount;
				_timeSpan = TimeSpan.FromDays(Time);
			}
			return _timeSpan;
		}
	}

	public bool Network_realTime
	{
		get
		{
			return _realTime;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref _realTime))
			{
				bool realTime = _realTime;
				SetSyncVar(value, ref _realTime, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					SetRealTime(realTime, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	public float Network_time
	{
		get
		{
			return _time;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref _time))
			{
				float time = _time;
				SetSyncVar(value, ref _time, 2uL);
			}
		}
	}

	private void Awake()
	{
		RealTime = Settings.UseSystemClock;
		_prevRealTime = RealTime;
		float time = Settings.Time;
		float num = Time;
		if (Settings.TimeZone > -99f)
		{
			timeZoneOffset = (Settings.TimeZone - (float)TimeZoneInfo.Local.BaseUtcOffset.TotalHours) / 24f;
		}
		if (!Application.isEditor)
		{
			num = (new float[4] { 0.55f, 0.872f, 0.245f, 0.35f })[UnityEngine.Random.Range(0, 4)];
		}
		if (time >= 0f)
		{
			num = time;
		}
		_prevTime = num;
		lastCustomTime = num;
		if (RealTime)
		{
			Time = Utils.Mod((float)DateTime.Now.TimeOfDay.TotalDays + timeZoneOffset, 1f);
		}
		else
		{
			Time = num;
		}
		PlayerVRSetup.Instance.StartCoroutine(SlowUpdate());
	}

	private void Update()
	{
		if (!GameSystem.ControlledSystem && InputManager.GetButton(Button.UberModifier))
		{
			if (InputManager.GetButton(Button.LLeft) || XInput.Get(XInput.Button.LThumbstickLeft))
			{
				FlowTime(-1f);
			}
			else if (InputManager.GetButton(Button.LRight) || XInput.Get(XInput.Button.LThumbstickRight))
			{
				FlowTime(1f);
			}
		}
		if (!base.isServer)
		{
			return;
		}
		if (RealTime)
		{
			Time = Utils.Mod((float)DateTime.Now.TimeOfDay.TotalDays + timeZoneOffset, 1f);
			if (direction == 0f)
			{
				return;
			}
			lastCustomTime = Time;
			RealTime = false;
		}
		if (direction != 0f || velocity != 0f)
		{
			float num = ((direction == 0f) ? 0f : Mathf.Sign(direction));
			velocity = Mathf.Lerp(velocity, num * 0.005f, ((num == 0f) ? 6f : 0.3f) * UnityEngine.Time.deltaTime);
		}
		if (Mathf.Abs(velocity) < 1E-05f && velocity != 0f)
		{
			velocity = 0f;
		}
		if (velocity != 0f)
		{
			Time = Mathf.Repeat(Time + velocity, 1f);
		}
		if (Mathf.Abs(direction) > 1f)
		{
			direction -= Mathf.Sign(direction);
		}
		else if (direction != 0f)
		{
			direction = 0f;
		}
	}

	private IEnumerator SlowUpdate()
	{
		WaitForSecondsRealtime wait = new WaitForSecondsRealtime(1f);
		while (true)
		{
			yield return wait;
			if (base.isServer && !LevelSerializer.WillLoadLevel())
			{
				if (_prevRealTime != RealTime)
				{
					Settings.UseSystemClock = RealTime;
					_prevRealTime = RealTime;
				}
				if (!RealTime && _prevTime != Time)
				{
					Settings.Time = Time;
					_prevTime = Time;
				}
			}
		}
	}

	public static void FlowTime(float direction)
	{
		if (NetworkManager.IsClientOnly)
		{
			direction *= 5f;
		}
		Instance.CmdFlowTime(direction);
	}

	[Command(channel = 1, ignoreAuthority = true)]
	private void CmdFlowTime(float direction)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteSingle(direction);
		SendCommandInternal(typeof(TimeManager), "CmdFlowTime", writer, 1, true);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	private void CmdSetRealTime(bool enabled)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(enabled);
		SendCommandInternal(typeof(TimeManager), "CmdSetRealTime", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void SetRealTime(bool oldEnabled, bool newEnabled)
	{
		if (newEnabled)
		{
			lastCustomTime = Time;
		}
		else
		{
			Time = lastCustomTime;
		}
		velocity = 0f;
		LastRealTime = -5f;
		Network_realTime = newEnabled;
	}

	static TimeManager()
	{
		LastRealTime = -5f;
		_lastUpdateFrame = -1;
		RemoteCallHelper.RegisterCommandDelegate(typeof(TimeManager), "CmdFlowTime", InvokeCmdCmdFlowTime, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(TimeManager), "CmdSetRealTime", InvokeCmdCmdSetRealTime, true);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdFlowTime(float direction)
	{
		this.direction = direction;
	}

	protected static void InvokeCmdCmdFlowTime(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdFlowTime called on client.");
		}
		else
		{
			((TimeManager)obj).CallCmdFlowTime(reader.ReadSingle());
		}
	}

	private void CallCmdSetRealTime(bool enabled)
	{
		Instance.Network_realTime = enabled;
	}

	protected static void InvokeCmdCmdSetRealTime(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetRealTime called on client.");
		}
		else
		{
			((TimeManager)obj).CallCmdSetRealTime(reader.ReadBoolean());
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(_realTime);
			writer.WriteSingle(_time);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(_realTime);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteSingle(_time);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool realTime = _realTime;
			Network_realTime = reader.ReadBoolean();
			if (!SyncVarEqual(realTime, ref _realTime))
			{
				SetRealTime(realTime, _realTime);
			}
			float time = _time;
			Network_time = reader.ReadSingle();
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool realTime2 = _realTime;
			Network_realTime = reader.ReadBoolean();
			if (!SyncVarEqual(realTime2, ref _realTime))
			{
				SetRealTime(realTime2, _realTime);
			}
		}
		if ((num & 2L) != 0L)
		{
			float time2 = _time;
			Network_time = reader.ReadSingle();
		}
	}
}
