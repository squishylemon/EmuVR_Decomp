using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Mirror;
using UnityEngine;

public class NetworkCable : NetworkBehaviour
{
	private static int globalIndex;

	private static Dictionary<int, CablePlug> plugData = new Dictionary<int, CablePlug>();

	private static GameObject _prefab;

	[SerializeField]
	private LineRenderer lineRenderer;

	[SerializeField]
	private Transform start;

	[SerializeField]
	private Transform end;

	private CablePlug startPlug;

	private CablePlug endPlug;

	private Vector3[] hintControlPoints = new Vector3[4];

	private Vector3[] previousHintControlPoints = new Vector3[2];

	[NonSerialized]
	[SyncVar]
	public int index;

	[NonSerialized]
	[SyncVar(hook = "OnHueChanged")]
	public float hue;

	public static GameObject Prefab
	{
		get
		{
			if (_prefab == null)
			{
				_prefab = Resources.Load<GameObject>("Prefabs/NetworkCable");
			}
			return _prefab;
		}
	}

	public int Networkindex
	{
		get
		{
			return index;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref index))
			{
				int num = index;
				SetSyncVar(value, ref index, 1uL);
			}
		}
	}

	public float Networkhue
	{
		get
		{
			return hue;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref hue))
			{
				float _ = hue;
				SetSyncVar(value, ref hue, 2uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(2uL))
				{
					setSyncVarHookGuard(2uL, true);
					OnHueChanged(_, value);
					setSyncVarHookGuard(2uL, false);
				}
			}
		}
	}

	public static void Create(CablePlug startPlug)
	{
		if (!NetworkManager.IsClientOnly)
		{
			NetworkCable component = UnityEngine.Object.Instantiate(Prefab).GetComponent<NetworkCable>();
			component.startPlug = startPlug;
			component.endPlug = startPlug.OtherPlug;
			component.Networkhue = PlayerVRSetup.PlayerHue;
			NetworkServer.Spawn(component.gameObject, ClientScene.localPlayer.connectionToClient);
		}
		else
		{
			plugData.Add(++globalIndex, startPlug);
			NetworkSpawner.Instance.CmdSpawnNetworkCable(globalIndex, PlayerVRSetup.PlayerHue, ClientScene.localPlayer);
		}
	}

	public override void OnStartAuthority()
	{
		if (!base.isServer)
		{
			CablePlug value;
			if (plugData.TryGetValue(index, out value))
			{
				startPlug = value;
				endPlug = value.OtherPlug;
				plugData.Remove(index);
			}
			else
			{
				UnityEngine.Object.Destroy(base.gameObject);
			}
		}
	}

	public override void OnStartClient()
	{
		lineRenderer.enabled = !base.hasAuthority;
	}

	private void Update()
	{
		if (base.hasAuthority)
		{
			if (startPlug == null || endPlug == null || (startPlug.isPlugged && endPlug.isPlugged))
			{
				base.gameObject.SetActive(false);
				NetworkSpawner.Destroy(base.gameObject);
				return;
			}
			start.position = startPlug.transform.position;
			start.rotation = startPlug.transform.rotation;
			end.position = endPlug.transform.position;
			end.rotation = endPlug.transform.rotation;
			return;
		}
		hintControlPoints[0] = start.position - start.forward * 0.05f;
		hintControlPoints[3] = end.position - end.forward * 0.05f;
		hintControlPoints[1] = start.position + start.forward * 0.15f;
		hintControlPoints[2] = end.position + end.forward * 0.15f;
		if (previousHintControlPoints[0] != hintControlPoints[0] || previousHintControlPoints[1] != hintControlPoints[3])
		{
			previousHintControlPoints[0] = hintControlPoints[0];
			previousHintControlPoints[1] = hintControlPoints[3];
			for (int i = 0; i < lineRenderer.positionCount; i++)
			{
				lineRenderer.SetPosition(i, GetPathPoint((float)i / (float)lineRenderer.positionCount));
			}
		}
	}

	public Vector3 GetPathPoint(float t)
	{
		float num = 1f - t;
		float num2 = num * num * num;
		float num3 = 3f * t * num * num;
		float num4 = 3f * t * t * num;
		float num5 = t * t * t;
		return hintControlPoints[0] * num2 + hintControlPoints[1] * num3 + hintControlPoints[2] * num4 + hintControlPoints[3] * num5;
	}

	private void OnHueChanged(float _, float hue)
	{
		Gradient colorGradient = lineRenderer.colorGradient;
		GradientColorKey[] colorKeys = new GradientColorKey[2]
		{
			new GradientColorKey(Color.HSVToRGB(hue, 0.88f, 0.25f), colorGradient.colorKeys[0].time),
			new GradientColorKey(Color.HSVToRGB((hue + 0.1f) % 1f, 0.88f, 0.25f), colorGradient.colorKeys[1].time)
		};
		colorGradient.SetKeys(colorKeys, colorGradient.alphaKeys);
		lineRenderer.colorGradient = colorGradient;
	}

	private void MirrorProcessed()
	{
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WritePackedInt32(index);
			writer.WriteSingle(hue);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WritePackedInt32(index);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteSingle(hue);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			int num = index;
			Networkindex = reader.ReadPackedInt32();
			float num2 = hue;
			Networkhue = reader.ReadSingle();
			if (!SyncVarEqual(num2, ref hue))
			{
				OnHueChanged(num2, hue);
			}
			return;
		}
		long num3 = (long)reader.ReadPackedUInt64();
		if ((num3 & 1L) != 0L)
		{
			int num4 = index;
			Networkindex = reader.ReadPackedInt32();
		}
		if ((num3 & 2L) != 0L)
		{
			float num5 = hue;
			Networkhue = reader.ReadSingle();
			if (!SyncVarEqual(num5, ref hue))
			{
				OnHueChanged(num5, hue);
			}
		}
	}
}
