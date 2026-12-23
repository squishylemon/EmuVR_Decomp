using System;
using System.Collections;
using System.Collections.Generic;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;
using UnityEngine.Serialization;

public class GameSystemState : NetworkBehaviour
{
	private enum Layer
	{
		Power = 0,
		Reset = 1,
		Remove = 2,
		Lid = 3,
		Insertion = 4
	}

	private enum State
	{
		On = 0,
		Off = 1,
		Reset = 2,
		Open = 3,
		Remove = 4,
		Insert = 5,
		RemoveSkip = 6,
		InsertSkip = 7,
		Idle = 8
	}

	private const float SPINDLE_MAX_VELOCITY = 40f;

	[NonSerialized]
	public GameSystem gameSystem;

	[NonSerialized]
	public bool startOpen;

	public AnimationClip onAnimation;

	public AnimationClip offAnimation;

	public AnimationClip resetAnimation;

	public AnimationClip openAnimation;

	public AnimationClip closeAnimation;

	public AnimationClip insertAnimation;

	public AnimationClip removeAnimation;

	[Space]
	[SerializeField]
	private GameObject powerIndicatorObject;

	[SerializeField]
	private Renderer powerEmissiveRenderer;

	[Space]
	[SerializeField]
	private GameObject discSpindle;

	[SerializeField]
	private Vector3 spindleAxis = Vector3.forward;

	[SerializeField]
	private float spindleSpeed = 1f;

	[Space]
	[FormerlySerializedAs("needsMediatoClose")]
	[SerializeField]
	private bool needsMediaToClose;

	[SerializeField]
	private bool canPlayWhileOpen;

	[SerializeField]
	private bool canInsertWhileClosed;

	[SerializeField]
	private bool hideMediaWhileClosed;

	[SerializeField]
	private bool buttonSoundOnClose;

	private Animator animator;

	private GameSystemSFX gameSystemSFX;

	private GameMedium gameMedium;

	private List<Renderer> renderers = new List<Renderer>();

	private List<Renderer> mediaRenderers = new List<Renderer>();

	private bool isOn;

	private bool isOpen = true;

	private bool isOpening;

	private bool isClosing;

	private bool isInserted = true;

	private bool wasOn;

	private float spindleEasing;

	private float spindleVelocity;

	private int spindleAcceleration;

	private Quaternion initialSpindleRotation;

	private AnimatorStateInfo powerState;

	private AnimatorStateInfo lidState;

	private AnimatorStateInfo insertionState;

	private int[] animatorIDs;

	public bool IsOn
	{
		get
		{
			return isOn;
		}
	}

	public bool IsOpenOrOpening
	{
		get
		{
			if (!isOpen)
			{
				return isOpening;
			}
			return true;
		}
	}

	public bool IsSocketAvailable { get; private set; }

	public bool HasMedia
	{
		get
		{
			return gameSystem.GameMedium != null;
		}
	}

	public bool HasSpindle
	{
		get
		{
			return discSpindle != null;
		}
	}

	private void Awake()
	{
		animator = GetComponentInChildren<Animator>() ?? base.gameObject.AddComponent<Animator>();
		AnimatorOverrideController animatorOverrideController = new AnimatorOverrideController(Resources.Load<RuntimeAnimatorController>("Animations/GameSystemState/GameSystemAnimator"));
		animatorOverrideController.name = "Override";
		animatorOverrideController["On_Empty"] = onAnimation;
		animatorOverrideController["Off_Empty"] = offAnimation;
		animatorOverrideController["Reset_Empty"] = resetAnimation;
		animatorOverrideController["Remove_Empty"] = removeAnimation;
		animatorOverrideController["Open_Empty"] = openAnimation;
		animatorOverrideController["Close_Empty"] = closeAnimation;
		animatorOverrideController["Insert_Empty"] = insertAnimation;
		animator.runtimeAnimatorController = animatorOverrideController;
		animatorIDs = new int[Enum.GetValues(typeof(State)).Length];
		for (int i = 0; i < animatorIDs.Length; i++)
		{
			animatorIDs[i] = Animator.StringToHash(Enum.GetName(typeof(State), i));
		}
		if ((bool)discSpindle)
		{
			initialSpindleRotation = discSpindle.transform.localRotation;
		}
		spindleSpeed = Mathf.Clamp(spindleSpeed, 0.001f, 2f);
		gameSystemSFX = GetComponent<GameSystemSFX>() ?? base.gameObject.AddComponent<GameSystemSFX>();
		base.gameObject.SetActive(false);
		base.gameObject.AddComponent<NetworkAnimator>().animator = animator;
		base.netIdentity.CreateNetworkBehavioursCache();
		base.gameObject.SetActive(true);
	}

	private void Start()
	{
		SetPowerLight(isOn);
		wasOn = isOn;
		if (startOpen || (base.isServer && needsMediaToClose && string.IsNullOrEmpty(gameSystem.GamePath)))
		{
			isOpen = false;
			animator.SetBool(animatorIDs[3], true);
			animator.Play(animatorIDs[3], animator.GetLayerIndex("Lid"), 1f);
		}
	}

	private void Update()
	{
		powerState = animator.GetCurrentAnimatorStateInfo(0);
		lidState = animator.GetCurrentAnimatorStateInfo(3);
		insertionState = animator.GetCurrentAnimatorStateInfo(4);
		isOn = powerState.shortNameHash == animatorIDs[0];
		if (isOn != wasOn)
		{
			SetPowerLight(isOn);
			wasOn = isOn;
		}
		bool flag = isOpen;
		bool flag2 = !isOpen && !isOpening && !isClosing;
		isOpen = false;
		isOpening = false;
		isClosing = false;
		if (openAnimation != null || closeAnimation != null)
		{
			if (lidState.shortNameHash == animatorIDs[3])
			{
				if (lidState.normalizedTime < 1f && openAnimation != null)
				{
					isOpening = true;
				}
				else
				{
					isOpen = true;
				}
			}
			else if (lidState.normalizedTime < 1f && closeAnimation != null)
			{
				isClosing = true;
			}
		}
		else
		{
			isOpen = true;
		}
		if (isOpen && !flag)
		{
			animator.SetTrigger(animatorIDs[HasMedia ? 7 : 6]);
		}
		if (hideMediaWhileClosed)
		{
			bool flag3 = !isOpen && !isOpening && !isClosing;
			if (gameMedium != gameSystem.GameMedium)
			{
				if ((bool)gameMedium)
				{
					ShowMedia(true);
					mediaRenderers.Clear();
				}
				if ((bool)gameSystem.GameMedium)
				{
					gameSystem.GameMedium.GetComponentsInChildren(true, renderers);
					foreach (Renderer renderer in renderers)
					{
						if (renderer.enabled && renderer.name != "Desync")
						{
							mediaRenderers.Add(renderer);
						}
					}
					if ((gameMedium == null) & flag3)
					{
						ShowMedia(false);
					}
				}
				gameMedium = gameSystem.GameMedium;
			}
			if (flag3 != flag2)
			{
				ShowMedia(!flag3);
			}
		}
		if (spindleAcceleration != 0)
		{
			spindleEasing += Time.deltaTime * (float)spindleAcceleration * -0.45f;
			spindleVelocity = Mathf.Lerp(40f * spindleSpeed, 0f, Mathf.Sin(spindleEasing * (float)Math.PI * 0.5f));
			if (spindleEasing <= 0f || spindleEasing >= 1f)
			{
				spindleVelocity = ((spindleAcceleration > 0) ? (40f * spindleSpeed) : 0f);
				spindleAcceleration = 0;
			}
		}
		if ((bool)discSpindle && spindleVelocity > 0f && HasMedia)
		{
			discSpindle.transform.Rotate(spindleAxis, spindleVelocity * Time.deltaTime * 60f, Space.Self);
		}
		isInserted = insertAnimation == null || insertionState.normalizedTime >= 1f;
		bool flag4 = isInserted && (isOpen || canInsertWhileClosed);
		if (IsSocketAvailable != flag4)
		{
			IsSocketAvailable = flag4;
			if (!IsSocketAvailable && PlayerVRSetup.VREnabled && (bool)gameSystem.GameMedium)
			{
				SelectableManager.RemoveHovered(gameSystem.GameMedium.gameObject);
			}
		}
	}

	public void SetPowerLight(bool enabled)
	{
		if (powerIndicatorObject != null)
		{
			powerIndicatorObject.SetActive(enabled);
		}
		if (powerEmissiveRenderer != null)
		{
			MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
			powerEmissiveRenderer.GetPropertyBlock(materialPropertyBlock);
			materialPropertyBlock.SetColor("_EmissionColor", enabled ? Color.white : Color.black);
			powerEmissiveRenderer.SetPropertyBlock(materialPropertyBlock);
		}
	}

	private void StartSpindle()
	{
		if ((bool)discSpindle)
		{
			spindleAcceleration = 10;
			spindleEasing = 1f;
		}
	}

	public void StopSpindle()
	{
		if ((bool)discSpindle && (spindleAcceleration != 0 || spindleVelocity != 0f))
		{
			spindleAcceleration = -1;
			spindleEasing = 0f;
		}
	}

	public void CancelSpindle()
	{
		if ((bool)discSpindle)
		{
			spindleAcceleration = 0;
			spindleVelocity = 0f;
			discSpindle.transform.localRotation = initialSpindleRotation;
		}
	}

	public void OnGestureMessage(FingerGestureMessage message)
	{
		if (message.Validate(GestureActionType.TogglePower))
		{
			message.success = TogglePower();
		}
		else if (message.Validate(GestureActionType.PowerOn))
		{
			message.success = Power(message.forward);
		}
		else if (message.Validate(GestureActionType.PowerOff))
		{
			message.success = Power(false);
		}
		else if (message.Validate(GestureActionType.Reset))
		{
			ResetSystem();
		}
		else if (message.Validate(GestureActionType.ToggleOpen))
		{
			message.success = ToggleOpen();
		}
		else if (message.Validate(GestureActionType.Open))
		{
			message.success = Open(message.forward);
		}
		else if (message.Validate(GestureActionType.Close))
		{
			message.success = Open(false);
		}
		else if (message.Validate(GestureActionType.Remove))
		{
			Remove();
		}
		else if (message.Validate(GestureActionType.Insert))
		{
			Insert();
		}
	}

	public bool TogglePower()
	{
		return Power(!isOn);
	}

	public bool Power(bool on, bool forceClient = false)
	{
		if (base.isClientOnly & forceClient)
		{
			gameSystem.Power(on);
			return true;
		}
		if (on && (isOpening || isClosing))
		{
			return false;
		}
		CmdPower(on);
		return on != isOn;
	}

	[Command(ignoreAuthority = true)]
	private void CmdPower(bool on)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(on);
		SendCommandInternal(typeof(GameSystemState), "CmdPower", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcPower(bool on, int portIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(on);
		writer.WritePackedInt32(portIndex);
		SendRPCInternal(typeof(GameSystemState), "RpcPower", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private void InternalPower(bool on)
	{
		if (on == isOn || (on && !gameSystem.IsConnected) || !isInserted || !gameSystem.Power(on))
		{
			return;
		}
		if (on)
		{
			if (!canPlayWhileOpen)
			{
				Open(false, true);
			}
			StartSpindle();
		}
		else
		{
			StopSpindle();
		}
		gameSystemSFX.PlaySound(GameSystemSFX.Sounds.powerButton);
		animator.SetBool(animatorIDs[0], on);
	}

	public IEnumerator RestartDelayed()
	{
		Power(false);
		yield return new WaitForSecondsRealtime(1f);
		Power(true);
	}

	public void ResetSystem()
	{
		animator.SetTrigger(animatorIDs[2]);
		gameSystem.ResetSystem();
		gameSystemSFX.PlaySound(GameSystemSFX.Sounds.resetButton);
	}

	public bool ToggleOpen()
	{
		return Open(!isOpen);
	}

	public bool Open(bool open, bool ignoreLidState = false)
	{
		if (isOpening || isClosing || (insertAnimation != null && !isInserted) || (openAnimation == null && closeAnimation == null) || open == isOpen || (needsMediaToClose && !open && !HasMedia) || (openAnimation != null && !open && !ignoreLidState && lidState.normalizedTime < 1.2f))
		{
			return false;
		}
		if (open && isOn && !canPlayWhileOpen)
		{
			Power(false);
		}
		CmdOpen(open);
		return open != isOpen;
	}

	[Command(ignoreAuthority = true)]
	private void CmdOpen(bool open)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(open);
		SendCommandInternal(typeof(GameSystemState), "CmdOpen", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcOpen(bool open)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(open);
		SendRPCInternal(typeof(GameSystemState), "RpcOpen", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	public void Remove()
	{
		animator.SetTrigger(animatorIDs[4]);
		gameSystemSFX.PlaySound(GameSystemSFX.Sounds.remove);
	}

	public void Insert()
	{
		if (LevelManager.JustLoadedLevel)
		{
			if (openAnimation == null && closeAnimation == null)
			{
				animator.SetTrigger(animatorIDs[HasMedia ? 7 : 6]);
			}
		}
		else
		{
			animator.SetTrigger(animatorIDs[5]);
			gameSystemSFX.PlaySound(GameSystemSFX.Sounds.insert);
		}
	}

	private void ShowMedia(bool show)
	{
		foreach (Renderer mediaRenderer in mediaRenderers)
		{
			mediaRenderer.enabled = show;
		}
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdPower(bool on)
	{
		if (on)
		{
			gameSystem.GetAvailablePort();
		}
		RpcPower(on, gameSystem.portIndex);
		InternalPower(on);
	}

	protected static void InvokeCmdCmdPower(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdPower called on client.");
		}
		else
		{
			((GameSystemState)obj).CallCmdPower(reader.ReadBoolean());
		}
	}

	private void CallRpcPower(bool on, int portIndex)
	{
		if (base.isClientOnly)
		{
			if (on)
			{
				gameSystem.NetworkportIndex = portIndex;
			}
			InternalPower(on);
		}
	}

	protected static void InvokeRpcRpcPower(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcPower called on server.");
		}
		else
		{
			((GameSystemState)obj).CallRpcPower(reader.ReadBoolean(), reader.ReadPackedInt32());
		}
	}

	private void CallCmdOpen(bool open)
	{
		RpcOpen(open);
	}

	protected static void InvokeCmdCmdOpen(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdOpen called on client.");
		}
		else
		{
			((GameSystemState)obj).CallCmdOpen(reader.ReadBoolean());
		}
	}

	private void CallRpcOpen(bool open)
	{
		animator.SetBool(animatorIDs[3], open);
		animator.SetTrigger(animatorIDs[8]);
		if (open)
		{
			gameSystemSFX.PlaySound(GameSystemSFX.Sounds.open);
		}
		else
		{
			gameSystemSFX.PlaySound(GameSystemSFX.Sounds.close);
		}
		if (open || buttonSoundOnClose)
		{
			gameSystemSFX.PlaySound(GameSystemSFX.Sounds.ejectButton);
		}
	}

	protected static void InvokeRpcRpcOpen(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcOpen called on server.");
		}
		else
		{
			((GameSystemState)obj).CallRpcOpen(reader.ReadBoolean());
		}
	}

	static GameSystemState()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(GameSystemState), "CmdPower", InvokeCmdCmdPower, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(GameSystemState), "CmdOpen", InvokeCmdCmdOpen, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(GameSystemState), "RpcPower", InvokeRpcRpcPower);
		RemoteCallHelper.RegisterRpcDelegate(typeof(GameSystemState), "RpcOpen", InvokeRpcRpcOpen);
	}
}
