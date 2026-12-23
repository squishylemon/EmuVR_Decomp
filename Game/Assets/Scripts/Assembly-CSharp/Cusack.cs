using System.Collections;
using System.Runtime.InteropServices;
using Mirror;
using UnityEngine;

public class Cusack : NetworkBehaviour
{
	public GameObject target;

	[SyncVar(hook = "OnTriggered")]
	private bool triggered;

	private Vector3 originalPosition;

	public bool Networktriggered
	{
		get
		{
			return triggered;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref triggered))
			{
				bool oldTriggered = triggered;
				SetSyncVar(value, ref triggered, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnTriggered(oldTriggered, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		originalPosition = target.transform.position;
	}

	private void OnDisable()
	{
		target.SetActive(false);
		target.transform.position = originalPosition;
	}

	public override void OnStartClient()
	{
		if (base.isClientOnly && triggered)
		{
			StartCoroutine(Trigger());
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (!triggered && !(target == null) && base.enabled && !base.isClientOnly && Settings.RandomEvents >= 1 && other.attachedRigidbody.name.ContainsIgnoreCase("radio"))
		{
			Networktriggered = true;
		}
	}

	private void OnTriggered(bool oldTriggered, bool newTriggered)
	{
		if (!LevelManager.JustLoadedLevel)
		{
			GameManager.SecretFound();
		}
		StartCoroutine(Trigger());
	}

	private IEnumerator Trigger()
	{
		Vector3 position = originalPosition - new Vector3(0f, 1.7f, 0f);
		target.transform.position = position;
		target.SetActive(true);
		while (true)
		{
			target.transform.position = Vector3.Lerp(target.transform.position, originalPosition, 0.03f);
			if (!(Vector3.Distance(target.transform.position, originalPosition) < 0.01f))
			{
				yield return null;
				continue;
			}
			break;
		}
	}

	private void MirrorProcessed()
	{
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(triggered);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(triggered);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = triggered;
			Networktriggered = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref triggered))
			{
				OnTriggered(flag, triggered);
			}
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool flag2 = triggered;
			Networktriggered = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref triggered))
			{
				OnTriggered(flag2, triggered);
			}
		}
	}
}
