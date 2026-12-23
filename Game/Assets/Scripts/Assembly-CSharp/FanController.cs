using System;
using System.Collections;
using System.Runtime.InteropServices;
using EmuVR.InputManager;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

[SelectionBase]
public class FanController : NetworkBehaviour, ISelectableMessage
{
	public static FanController Instance;

	public Transform blades;

	public Transform body;

	public Transform lamp;

	public Light lightPoint;

	public Light lightUp;

	public Light lightDown;

	public Projector shadowProjector;

	public Texture shadowOn;

	public Texture shadowOff;

	[NonSerialized]
	public LightSwitch lightSwitch;

	public GameObject discoBall;

	public GameObject discoBallPivot;

	public Light discoBallLight;

	private float rotation;

	private float bladesSpeed = 180f;

	private float bladesMaxSpeed = 180f;

	private Material lampMaterial;

	private WaitForSeconds slowUpdateWait = new WaitForSeconds(60f);

	[SyncVar(hook = "OnLightChanged")]
	private bool lightEnabled;

	[NonSerialized]
	[SyncVar(hook = "OnDimmerChanged")]
	public float dimmer = 1f;

	[SyncVar(hook = "OnSpinningChanged")]
	public bool spinning = true;

	private float lastLightSwitchTime;

	private int lightSwitchCount;

	[SyncVar(hook = "OnDiscoBallChanged")]
	private bool discoBallEnabled;

	public bool LightEnabled
	{
		get
		{
			return lightEnabled;
		}
		set
		{
			CmdSetLightEnabled(value);
		}
	}

	public bool NetworklightEnabled
	{
		get
		{
			return lightEnabled;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref lightEnabled))
			{
				bool oldEnabled = lightEnabled;
				SetSyncVar(value, ref lightEnabled, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnLightChanged(oldEnabled, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	public float Networkdimmer
	{
		get
		{
			return dimmer;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref dimmer))
			{
				float oldDimmer = dimmer;
				SetSyncVar(value, ref dimmer, 2uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(2uL))
				{
					setSyncVarHookGuard(2uL, true);
					OnDimmerChanged(oldDimmer, value);
					setSyncVarHookGuard(2uL, false);
				}
			}
		}
	}

	public bool Networkspinning
	{
		get
		{
			return spinning;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref spinning))
			{
				bool oldSpinning = spinning;
				SetSyncVar(value, ref spinning, 4uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(4uL))
				{
					setSyncVarHookGuard(4uL, true);
					OnSpinningChanged(oldSpinning, value);
					setSyncVarHookGuard(4uL, false);
				}
			}
		}
	}

	public bool NetworkdiscoBallEnabled
	{
		get
		{
			return discoBallEnabled;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref discoBallEnabled))
			{
				bool oldEnabled = discoBallEnabled;
				SetSyncVar(value, ref discoBallEnabled, 8uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(8uL))
				{
					setSyncVarHookGuard(8uL, true);
					OnDiscoBallChanged(oldEnabled, value);
					setSyncVarHookGuard(8uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		Instance = this;
		lampMaterial = lamp.GetComponentInChildren<Renderer>().material;
		shadowProjector.material = new Material(shadowProjector.material);
	}

	public override void OnStartClient()
	{
		base.OnStartClient();
		CmdSyncBlades();
		if (NetworkServer.active)
		{
			StartCoroutine("SlowUpdate");
		}
	}

	private void Update()
	{
		if (spinning && bladesSpeed < bladesMaxSpeed)
		{
			bladesSpeed = Mathf.MoveTowards(bladesSpeed, bladesMaxSpeed, Time.deltaTime * 60f);
		}
		if (!spinning && bladesSpeed > 0f)
		{
			bladesSpeed = Mathf.MoveTowards(bladesSpeed, 0f, Time.deltaTime * 60f);
		}
		if (bladesSpeed > 0f)
		{
			rotation = (rotation + bladesSpeed * Time.deltaTime) % 360f;
		}
		blades.localRotation = Quaternion.Euler(0f, 0f, rotation);
		if (LightEnabled && SelectableManager.SelectedObject == lamp.gameObject && !InputManager.GetButton(Button.UberModifier))
		{
			if (InputManager.GetButtonDown(Button.VolumeUp))
			{
				CmdChangeDimmer(true);
			}
			else if (InputManager.GetButtonDown(Button.VolumeDown))
			{
				CmdChangeDimmer(false);
			}
		}
		if (discoBallEnabled && !discoBall.activeSelf)
		{
			discoBallPivot.transform.localScale = Vector3.one * 0.1f;
			discoBallLight.intensity = 0f;
			discoBall.SetActive(true);
			Analytics.discoBall = true;
		}
		if (discoBall.activeSelf)
		{
			discoBallPivot.transform.Rotate(0f, -0.3f, 0f, Space.Self);
			discoBallLight.transform.Rotate(0f, -0.15f, 0f, Space.Self);
			if (discoBallEnabled)
			{
				if (discoBallPivot.transform.localScale.z < 1f)
				{
					discoBallPivot.transform.localScale = Vector3.Lerp(discoBallPivot.transform.localScale, Vector3.one, 0.08f);
					if (discoBallPivot.transform.localScale.z > 0.99f)
					{
						discoBallPivot.transform.localScale = Vector3.one;
						ReflectionProbeManager.RenderProbeDelayed(true);
					}
					discoBallLight.intensity = discoBallPivot.transform.localScale.z * 2f;
				}
			}
			else
			{
				discoBallPivot.transform.localScale = Vector3.Lerp(discoBallPivot.transform.localScale, Vector3.one * 0.1f, 0.1f);
				discoBallLight.intensity = discoBallPivot.transform.localScale.z * 2f;
				if (discoBallPivot.transform.localScale.z < 0.15f)
				{
					discoBall.SetActive(false);
					discoBallPivot.transform.localScale = Vector3.one * 0.1f;
					ReflectionProbeManager.RenderProbeDelayed(true);
				}
			}
		}
		if (!GameSystem.ControlledSystem && InputManager.GetButton(Button.UberModifier) && (XInput.GetDown(XInput.Button.Y) || Input.GetKeyDown(KeyCode.Alpha1) || OVRInput.GetDown(OVRInput.RawButton.B, OVRInput.Controller.Touch) || SteamVRInput.GetDown(SteamVRInput.TouchButton.B) || SteamVRInput.GetDown(SteamVRInput.Button.RPadLeft)))
		{
			LightEnabled = !LightEnabled;
		}
	}

	private IEnumerator SlowUpdate()
	{
		while (true)
		{
			yield return slowUpdateWait;
			if (Settings.RandomEvents >= 2 && LightEnabled && (TimeManager.Time < 0.17f || TimeManager.Time > 0.8f) && UnityEngine.Random.Range(0f, 1f) <= 0.0024f)
			{
				LightEnabled = false;
				Analytics.blackout = true;
			}
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdSetLightEnabled(bool lightEnabled)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(lightEnabled);
		SendCommandInternal(typeof(FanController), "CmdSetLightEnabled", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnLightChanged(bool oldEnabled, bool newEnabled)
	{
		lightUp.enabled = LightEnabled;
		lightDown.enabled = LightEnabled;
		lightPoint.intensity = (LightEnabled ? Mathf.Lerp(0.02f, 0.2f, dimmer) : 0.02f);
		lampMaterial.SetKeywordEnabled("_EMISSION", LightEnabled);
		lampMaterial.SetColor("_EmissionColor", LightEnabled ? Color.Lerp(Color.white * 0.14f, Color.white, dimmer) : Color.black);
		shadowProjector.material.SetTexture("_ShadowTex", LightEnabled ? shadowOn : shadowOff);
		ReflectionProbeManager.RenderProbeDelayed(true);
		lightSwitch.SetSwitchState(newEnabled);
		if (!LevelManager.JustLoadedLevel)
		{
			lightSwitch.PlaySwitchSound();
		}
	}

	private void OnDimmerChanged(float oldDimmer, float newDimmer)
	{
		lampMaterial.SetColor("_EmissionColor", LightEnabled ? Color.Lerp(Color.white * 0.14f, Color.white, dimmer) : Color.black);
		lightPoint.intensity = (LightEnabled ? Mathf.Lerp(0.02f, 0.2f, dimmer) : 0.02f);
		lightUp.color = Color.Lerp(Color.black, Color.white, dimmer);
		lightDown.color = lightUp.color;
		ReflectionProbeManager.RenderProbeDelayed(true);
		if (!LevelManager.JustLoadedLevel)
		{
			lightSwitch.PlaySwitchSound();
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdChangeDimmer(bool increase)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(increase);
		SendCommandInternal(typeof(FanController), "CmdChangeDimmer", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnSpinningChanged(bool oldSpinning, bool newSpinning)
	{
		if (!LevelManager.JustLoadedLevel)
		{
			lightSwitch.PlaySwitchSound();
		}
		else if (!spinning)
		{
			bladesSpeed = 0f;
		}
		if (base.isServer)
		{
			RpcSyncBlades(rotation, bladesSpeed);
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdSetSpinning(bool spinning)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(spinning);
		SendCommandInternal(typeof(FanController), "CmdSetSpinning", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	private void CmdSyncBlades()
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		SendCommandInternal(typeof(FanController), "CmdSyncBlades", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcSyncBlades(float rotation, float bladesSpeed)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteSingle(rotation);
		writer.WriteSingle(bladesSpeed);
		SendRPCInternal(typeof(FanController), "RpcSyncBlades", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnDiscoBallChanged(bool oldEnabled, bool newEnabled)
	{
		lightSwitch.SetSwitchState(newEnabled);
		if (!LevelManager.JustLoadedLevel)
		{
			lightSwitch.PlaySwitchSound();
			if (newEnabled)
			{
				GameManager.SecretFound();
			}
		}
		else if (newEnabled)
		{
			discoBallPivot.transform.localScale = Vector3.one * 0.99f;
			discoBallLight.intensity = 2f;
			discoBall.SetActive(true);
		}
	}

	public void Action1(GameObject invoker)
	{
		if (invoker == lamp.gameObject || invoker == discoBallPivot)
		{
			LightEnabled = !LightEnabled;
		}
		else if (invoker == body.gameObject)
		{
			CmdSetSpinning(!spinning);
		}
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSetLightEnabled(bool lightEnabled)
	{
		if (lightEnabled && lightSwitchCount < 6)
		{
			if (Time.realtimeSinceStartup - lastLightSwitchTime <= 1.5f)
			{
				lightSwitchCount++;
			}
			else
			{
				lightSwitchCount = 0;
			}
			lastLightSwitchTime = Time.realtimeSinceStartup;
		}
		if (lightSwitchCount >= 6)
		{
			NetworkdiscoBallEnabled = Time.realtimeSinceStartup - lastLightSwitchTime < 4f;
			if (!discoBallEnabled)
			{
				lightSwitchCount = 0;
			}
		}
		else
		{
			NetworklightEnabled = lightEnabled;
		}
	}

	protected static void InvokeCmdCmdSetLightEnabled(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetLightEnabled called on client.");
		}
		else
		{
			((FanController)obj).CallCmdSetLightEnabled(reader.ReadBoolean());
		}
	}

	public void CallCmdChangeDimmer(bool increase)
	{
		Networkdimmer = Mathf.Clamp(Mathf.Round((dimmer + (increase ? 0.2f : (-0.2f))) * 10f) / 10f, 0.2f, 1f);
	}

	protected static void InvokeCmdCmdChangeDimmer(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdChangeDimmer called on client.");
		}
		else
		{
			((FanController)obj).CallCmdChangeDimmer(reader.ReadBoolean());
		}
	}

	private void CallCmdSetSpinning(bool spinning)
	{
		Networkspinning = spinning;
	}

	protected static void InvokeCmdCmdSetSpinning(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetSpinning called on client.");
		}
		else
		{
			((FanController)obj).CallCmdSetSpinning(reader.ReadBoolean());
		}
	}

	private void CallCmdSyncBlades()
	{
		RpcSyncBlades(rotation, bladesSpeed);
	}

	protected static void InvokeCmdCmdSyncBlades(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSyncBlades called on client.");
		}
		else
		{
			((FanController)obj).CallCmdSyncBlades();
		}
	}

	private void CallRpcSyncBlades(float rotation, float bladesSpeed)
	{
		this.rotation = rotation;
		this.bladesSpeed = bladesSpeed;
	}

	protected static void InvokeRpcRpcSyncBlades(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSyncBlades called on server.");
		}
		else
		{
			((FanController)obj).CallRpcSyncBlades(reader.ReadSingle(), reader.ReadSingle());
		}
	}

	static FanController()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(FanController), "CmdSetLightEnabled", InvokeCmdCmdSetLightEnabled, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FanController), "CmdChangeDimmer", InvokeCmdCmdChangeDimmer, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FanController), "CmdSetSpinning", InvokeCmdCmdSetSpinning, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(FanController), "CmdSyncBlades", InvokeCmdCmdSyncBlades, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(FanController), "RpcSyncBlades", InvokeRpcRpcSyncBlades);
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(lightEnabled);
			writer.WriteSingle(dimmer);
			writer.WriteBoolean(spinning);
			writer.WriteBoolean(discoBallEnabled);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(lightEnabled);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteSingle(dimmer);
			result = true;
		}
		if ((base.syncVarDirtyBits & 4L) != 0L)
		{
			writer.WriteBoolean(spinning);
			result = true;
		}
		if ((base.syncVarDirtyBits & 8L) != 0L)
		{
			writer.WriteBoolean(discoBallEnabled);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = lightEnabled;
			NetworklightEnabled = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref lightEnabled))
			{
				OnLightChanged(flag, lightEnabled);
			}
			float num = dimmer;
			Networkdimmer = reader.ReadSingle();
			if (!SyncVarEqual(num, ref dimmer))
			{
				OnDimmerChanged(num, dimmer);
			}
			bool flag2 = spinning;
			Networkspinning = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref spinning))
			{
				OnSpinningChanged(flag2, spinning);
			}
			bool flag3 = discoBallEnabled;
			NetworkdiscoBallEnabled = reader.ReadBoolean();
			if (!SyncVarEqual(flag3, ref discoBallEnabled))
			{
				OnDiscoBallChanged(flag3, discoBallEnabled);
			}
			return;
		}
		long num2 = (long)reader.ReadPackedUInt64();
		if ((num2 & 1L) != 0L)
		{
			bool flag4 = lightEnabled;
			NetworklightEnabled = reader.ReadBoolean();
			if (!SyncVarEqual(flag4, ref lightEnabled))
			{
				OnLightChanged(flag4, lightEnabled);
			}
		}
		if ((num2 & 2L) != 0L)
		{
			float num3 = dimmer;
			Networkdimmer = reader.ReadSingle();
			if (!SyncVarEqual(num3, ref dimmer))
			{
				OnDimmerChanged(num3, dimmer);
			}
		}
		if ((num2 & 4L) != 0L)
		{
			bool flag5 = spinning;
			Networkspinning = reader.ReadBoolean();
			if (!SyncVarEqual(flag5, ref spinning))
			{
				OnSpinningChanged(flag5, spinning);
			}
		}
		if ((num2 & 8L) != 0L)
		{
			bool flag6 = discoBallEnabled;
			NetworkdiscoBallEnabled = reader.ReadBoolean();
			if (!SyncVarEqual(flag6, ref discoBallEnabled))
			{
				OnDiscoBallChanged(flag6, discoBallEnabled);
			}
		}
	}
}
