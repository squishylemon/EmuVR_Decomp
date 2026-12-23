using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class Candle : LightEmitter, ISelectableMessage, ISwitchable
{
	private static Color emissiveEnabled;

	private static Color emissiveDisabled;

	[SerializeField]
	private Transform flame;

	[SerializeField]
	private AnimationCurve scaleCurve;

	private Renderer renderer;

	private Vector3 direction;

	private Vector3 velocity;

	[SyncVar(hook = "OnSwitched")]
	private bool switched;

	public bool Switched
	{
		get
		{
			return switched;
		}
		set
		{
			CmdSwitch(value);
		}
	}

	public bool Networkswitched
	{
		get
		{
			return switched;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref switched))
			{
				bool oldSwitched = switched;
				SetSyncVar(value, ref switched, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnSwitched(oldSwitched, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	private new void Awake()
	{
		base.Awake();
		renderer = GetComponent<Renderer>();
		direction = flame.position;
		OnSwitched(Switched, Switched);
	}

	private void Update()
	{
		if (!PlayerVRSetup.VREnabled && Switched)
		{
			light.intensity = Random.Range(0.35f, 0.4f);
		}
	}

	private void FixedUpdate()
	{
		if (Switched)
		{
			UpdateFlame();
		}
	}

	private void UpdateFlame()
	{
		direction = Vector3.SmoothDamp(direction, flame.position, ref velocity, 0.3f);
		flame.rotation = Quaternion.LookRotation(direction - flame.position - new Vector3(0f, -0.2f, 0f));
		float time = Vector3.Dot(flame.forward, base.transform.up) * 0.5f + 0.5f;
		float num = scaleCurve.Evaluate(time);
		float num2 = (1f + num) * 0.5f;
		flame.localScale = new Vector3(num2, num2, num);
	}

	[Command(ignoreAuthority = true)]
	private void CmdSwitch(bool newSwitched)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(newSwitched);
		SendCommandInternal(typeof(Candle), "CmdSwitch", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnSwitched(bool oldSwitched, bool newSwitched)
	{
		SetLightEnabled(newSwitched);
		direction = flame.position - (base.transform.up - base.transform.forward) * 0.2f;
		UpdateFlame();
		flame.gameObject.SetActive(newSwitched);
		MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
		renderer.GetPropertyBlock(materialPropertyBlock);
		materialPropertyBlock.SetColor("_EmissionColor", newSwitched ? emissiveEnabled : emissiveDisabled);
		renderer.SetPropertyBlock(materialPropertyBlock);
	}

	public void Action1()
	{
		Switched = !Switched;
	}

	static Candle()
	{
		emissiveEnabled = Color.white * 1.3f;
		emissiveDisabled = Color.black;
		RemoteCallHelper.RegisterCommandDelegate(typeof(Candle), "CmdSwitch", InvokeCmdCmdSwitch, true);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSwitch(bool newSwitched)
	{
		Networkswitched = newSwitched;
	}

	protected static void InvokeCmdCmdSwitch(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSwitch called on client.");
		}
		else
		{
			((Candle)obj).CallCmdSwitch(reader.ReadBoolean());
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(switched);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(switched);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = switched;
			Networkswitched = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref switched))
			{
				OnSwitched(flag, switched);
			}
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool flag2 = switched;
			Networkswitched = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref switched))
			{
				OnSwitched(flag2, switched);
			}
		}
	}
}
