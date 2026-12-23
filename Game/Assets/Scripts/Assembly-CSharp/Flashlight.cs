using System.Collections;
using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class Flashlight : LightEmitter, ISelectableMessage, ISwitchable
{
	[SerializeField]
	private Transform button;

	[SerializeField]
	private Transform buttonOnPosition;

	[SerializeField]
	private float buttonAnimationTime = 0.1f;

	[SerializeField]
	private AudioSource audioSource;

	private Vector3 offPosition;

	private Vector3 onPosition;

	private Quaternion offRotation;

	private Quaternion onRotation;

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
		if ((bool)button && (bool)buttonOnPosition)
		{
			offPosition = button.localPosition;
			offRotation = button.localRotation;
			onPosition = buttonOnPosition.localPosition;
			onRotation = buttonOnPosition.localRotation;
		}
		OnSwitched(Switched, Switched);
	}

	public void Switch()
	{
		CmdSwitch(!switched);
	}

	[Command(ignoreAuthority = true)]
	public void CmdSwitch(bool enabled)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(enabled);
		SendCommandInternal(typeof(Flashlight), "CmdSwitch", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnSwitched(bool oldSwitched, bool newSwitched)
	{
		Networkswitched = newSwitched;
		SetLightEnabled(newSwitched);
		if ((bool)button && (bool)buttonOnPosition)
		{
			StopAllCoroutines();
			StartCoroutine(AnimateButton());
		}
		if (oldSwitched != newSwitched && !LevelManager.JustLoadedLevel && (bool)audioSource)
		{
			audioSource.Play();
		}
	}

	public void Action1()
	{
		Switch();
	}

	public void OnGestureMessage(FingerGestureMessage message)
	{
		if (message.Validate(GestureActionType.PowerOn))
		{
			if (switched != message.forward)
			{
				CmdSwitch(message.forward);
			}
			else
			{
				message.Fail();
			}
		}
	}

	private IEnumerator AnimateButton()
	{
		Vector3 startPosition = (switched ? offPosition : onPosition);
		Vector3 endPosition = ((!switched) ? offPosition : onPosition);
		Quaternion startRotation = (switched ? offRotation : onRotation);
		Quaternion endRotation = ((!switched) ? offRotation : onRotation);
		float t = (LevelManager.JustLoadedLevel ? 1 : 0);
		while (true)
		{
			t += Time.deltaTime / Mathf.Max(buttonAnimationTime, 0.01f);
			button.localPosition = Vector3.Lerp(startPosition, endPosition, t);
			button.localRotation = Quaternion.Lerp(startRotation, endRotation, t);
			if (t >= 1f)
			{
				break;
			}
			yield return null;
		}
	}

	private void MirrorProcessed()
	{
	}

	public void CallCmdSwitch(bool enabled)
	{
		Networkswitched = enabled;
	}

	protected static void InvokeCmdCmdSwitch(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSwitch called on client.");
		}
		else
		{
			((Flashlight)obj).CallCmdSwitch(reader.ReadBoolean());
		}
	}

	static Flashlight()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(Flashlight), "CmdSwitch", InvokeCmdCmdSwitch, true);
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
