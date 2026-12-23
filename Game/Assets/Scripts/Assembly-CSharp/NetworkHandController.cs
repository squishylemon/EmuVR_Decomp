using System.Collections;
using System.Runtime.InteropServices;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

[SelectionBase]
public class NetworkHandController : NetworkBehaviour
{
	[SerializeField]
	private HandType handType;

	[SerializeField]
	private Transform hand;

	[SerializeField]
	private Rigidbody collidersRigidbody;

	[SerializeField]
	private FlexNetworkTransform flex;

	[SerializeField]
	private FlexNetworkAnimator networkAnimator;

	[SerializeField]
	private FlexNetworkTransform lightGunFlex;

	[SerializeField]
	private Transform lightgunGrip;

	private NetworkPlayer networkPlayer;

	private HandController handController;

	private HandGrabber handGrabber;

	private Collider[] colliders;

	private Lightgun lightgun;

	private LightgunController lightgunController;

	private bool collisionEnabled;

	[SyncVar]
	private bool isColliding;

	[SyncVar(hook = "OnVREnabledChanged")]
	private bool VREnabled = true;

	[SyncVar(hook = "OnShowHandChanged")]
	private bool showHand;

	[SyncVar(hook = "OnLightgunModeChanged")]
	private int lightgunMode;

	public bool NetworkisColliding
	{
		get
		{
			return isColliding;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isColliding))
			{
				bool flag = isColliding;
				SetSyncVar(value, ref isColliding, 1uL);
			}
		}
	}

	public bool NetworkVREnabled
	{
		get
		{
			return VREnabled;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref VREnabled))
			{
				bool vREnabled = VREnabled;
				SetSyncVar(value, ref VREnabled, 2uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(2uL))
				{
					setSyncVarHookGuard(2uL, true);
					OnVREnabledChanged(vREnabled, value);
					setSyncVarHookGuard(2uL, false);
				}
			}
		}
	}

	public bool NetworkshowHand
	{
		get
		{
			return showHand;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref showHand))
			{
				bool _ = showHand;
				SetSyncVar(value, ref showHand, 4uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(4uL))
				{
					setSyncVarHookGuard(4uL, true);
					OnShowHandChanged(_, value);
					setSyncVarHookGuard(4uL, false);
				}
			}
		}
	}

	public int NetworklightgunMode
	{
		get
		{
			return lightgunMode;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref lightgunMode))
			{
				int _ = lightgunMode;
				SetSyncVar(value, ref lightgunMode, 8uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(8uL))
				{
					setSyncVarHookGuard(8uL, true);
					OnLightgunModeChanged(_, value);
					setSyncVarHookGuard(8uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		networkPlayer = GetComponent<NetworkPlayer>();
		colliders = collidersRigidbody.GetComponentsInChildren<Collider>(true);
	}

	public override void OnStartAuthority()
	{
		CmdSetVREnabled(PlayerVRSetup.VREnabled);
	}

	private void Update()
	{
		if ((!base.hasAuthority && !VREnabled) || !networkPlayer.isReady)
		{
			return;
		}
		if (hand.parent.localScale.y != networkPlayer.Scale.y)
		{
			hand.parent.localScale = networkPlayer.Scale;
		}
		if (base.hasAuthority && PlayerVRSetup.VREnabled)
		{
			if (handController == null)
			{
				handController = HandController.HandControllers[(int)handType];
				handGrabber = HandGrabber.HandGrabbers[(int)handType];
				networkAnimator.animator = handController.Animator;
				lightgunController = handController.GetComponentInChildren<LightgunController>(true);
			}
			else if (flex.TargetTransform == null)
			{
				flex.TargetTransform = networkAnimator.animator.transform;
			}
			if (hand.position != networkAnimator.animator.transform.position)
			{
				hand.position = networkAnimator.animator.transform.position;
			}
			if (hand.rotation != networkAnimator.animator.transform.rotation)
			{
				hand.rotation = networkAnimator.animator.transform.rotation;
			}
			int num = lightgunController.LightgunMode;
			if (num > 0 && lightGunFlex.TargetTransform != lightgunController.LightgunGrip)
			{
				lightGunFlex.TargetTransform = lightgunController.LightgunGrip;
			}
			if (num != lightgunMode)
			{
				CmdSetLightgunMode(num);
			}
			bool flag = num == 0 && !ActiveInputManager.ShouldHideHand && handGrabber.GrabbedObject == null;
			if (showHand != flag)
			{
				CmdSetShowHand(flag);
			}
			if (!base.isServer && isColliding != handController.IsColliding)
			{
				CmdSetIsColliding(handController.IsColliding);
			}
		}
		if (!base.isServer || collisionEnabled == isColliding)
		{
			return;
		}
		collisionEnabled = isColliding;
		if (collisionEnabled)
		{
			StopCoroutine("DisableColliders");
			Collider[] array = colliders;
			foreach (Collider obj in array)
			{
				obj.enabled = true;
				obj.isTrigger = false;
			}
		}
		else
		{
			StartCoroutine("DisableColliders");
		}
	}

	private void FixedUpdate()
	{
		if (base.isServer && VREnabled && (bool)collidersRigidbody && networkPlayer.isReady)
		{
			collidersRigidbody.MovePosition(hand.position);
			collidersRigidbody.MoveRotation(hand.rotation);
		}
	}

	[Command]
	private void CmdSetIsColliding(bool isColliding)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(isColliding);
		SendCommandInternal(typeof(NetworkHandController), "CmdSetIsColliding", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private IEnumerator DisableColliders()
	{
		Collider[] array;
		for (int i = 0; i < 2; i++)
		{
			array = colliders;
			foreach (Collider obj in array)
			{
				obj.isTrigger = !obj.isTrigger;
			}
			yield return new WaitForFixedUpdate();
		}
		array = colliders;
		foreach (Collider obj2 in array)
		{
			obj2.enabled = false;
			obj2.isTrigger = false;
		}
	}

	[Command]
	private void CmdSetVREnabled(bool VREnabled)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(VREnabled);
		SendCommandInternal(typeof(NetworkHandController), "CmdSetVREnabled", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnVREnabledChanged(bool _, bool enabled)
	{
		if (!enabled)
		{
			Object.Destroy(collidersRigidbody);
			networkAnimator.enabled = false;
			flex.enabled = false;
			flex.TargetTransform = null;
			lightGunFlex.enabled = false;
			lightGunFlex.TargetTransform = null;
		}
	}

	[Command]
	private void CmdSetShowHand(bool showHand)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(showHand);
		SendCommandInternal(typeof(NetworkHandController), "CmdSetShowHand", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnShowHandChanged(bool _, bool showHand)
	{
		networkAnimator.enabled = showHand;
		if (base.hasAuthority)
		{
			return;
		}
		foreach (Transform item in hand)
		{
			item.gameObject.SetActive(showHand);
		}
	}

	[Command]
	private void CmdSetLightgunMode(int mode)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(mode);
		SendCommandInternal(typeof(NetworkHandController), "CmdSetLightgunMode", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnLightgunModeChanged(int _, int lightgunMode)
	{
		NetworklightgunMode = lightgunMode;
		if (base.hasAuthority)
		{
			return;
		}
		if (lightgunMode == 0 && (bool)lightgun)
		{
			lightgun.gameObject.SetActive(false);
		}
		if (lightgunMode > 0)
		{
			if ((bool)lightgun && lightgun.id == lightgunMode)
			{
				lightgun.gameObject.SetActive(true);
				return;
			}
			Lightgun obj = lightgun;
			Object.Destroy(((object)obj != null) ? obj.gameObject : null);
			lightgun = Lightgun.Load(lightgunMode, lightGunFlex.TargetTransform);
			lightgun.SnapGrip(lightGunFlex.TargetTransform);
			lightGunFlex.TargetTransform.position = lightgunGrip.position;
			lightGunFlex.TargetTransform.rotation = lightgunGrip.rotation;
		}
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSetIsColliding(bool isColliding)
	{
		NetworkisColliding = isColliding;
	}

	protected static void InvokeCmdCmdSetIsColliding(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetIsColliding called on client.");
		}
		else
		{
			((NetworkHandController)obj).CallCmdSetIsColliding(reader.ReadBoolean());
		}
	}

	private void CallCmdSetVREnabled(bool VREnabled)
	{
		NetworkVREnabled = VREnabled;
	}

	protected static void InvokeCmdCmdSetVREnabled(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetVREnabled called on client.");
		}
		else
		{
			((NetworkHandController)obj).CallCmdSetVREnabled(reader.ReadBoolean());
		}
	}

	private void CallCmdSetShowHand(bool showHand)
	{
		NetworkshowHand = showHand;
	}

	protected static void InvokeCmdCmdSetShowHand(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetShowHand called on client.");
		}
		else
		{
			((NetworkHandController)obj).CallCmdSetShowHand(reader.ReadBoolean());
		}
	}

	private void CallCmdSetLightgunMode(int mode)
	{
		NetworklightgunMode = mode;
	}

	protected static void InvokeCmdCmdSetLightgunMode(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetLightgunMode called on client.");
		}
		else
		{
			((NetworkHandController)obj).CallCmdSetLightgunMode(reader.ReadPackedInt32());
		}
	}

	static NetworkHandController()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkHandController), "CmdSetIsColliding", InvokeCmdCmdSetIsColliding, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkHandController), "CmdSetVREnabled", InvokeCmdCmdSetVREnabled, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkHandController), "CmdSetShowHand", InvokeCmdCmdSetShowHand, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkHandController), "CmdSetLightgunMode", InvokeCmdCmdSetLightgunMode, false);
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(isColliding);
			writer.WriteBoolean(VREnabled);
			writer.WriteBoolean(showHand);
			writer.WritePackedInt32(lightgunMode);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(isColliding);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteBoolean(VREnabled);
			result = true;
		}
		if ((base.syncVarDirtyBits & 4L) != 0L)
		{
			writer.WriteBoolean(showHand);
			result = true;
		}
		if ((base.syncVarDirtyBits & 8L) != 0L)
		{
			writer.WritePackedInt32(lightgunMode);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = isColliding;
			NetworkisColliding = reader.ReadBoolean();
			bool vREnabled = VREnabled;
			NetworkVREnabled = reader.ReadBoolean();
			if (!SyncVarEqual(vREnabled, ref VREnabled))
			{
				OnVREnabledChanged(vREnabled, VREnabled);
			}
			bool flag2 = showHand;
			NetworkshowHand = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref showHand))
			{
				OnShowHandChanged(flag2, showHand);
			}
			int num = lightgunMode;
			NetworklightgunMode = reader.ReadPackedInt32();
			if (!SyncVarEqual(num, ref lightgunMode))
			{
				OnLightgunModeChanged(num, lightgunMode);
			}
			return;
		}
		long num2 = (long)reader.ReadPackedUInt64();
		if ((num2 & 1L) != 0L)
		{
			bool flag3 = isColliding;
			NetworkisColliding = reader.ReadBoolean();
		}
		if ((num2 & 2L) != 0L)
		{
			bool vREnabled2 = VREnabled;
			NetworkVREnabled = reader.ReadBoolean();
			if (!SyncVarEqual(vREnabled2, ref VREnabled))
			{
				OnVREnabledChanged(vREnabled2, VREnabled);
			}
		}
		if ((num2 & 4L) != 0L)
		{
			bool flag4 = showHand;
			NetworkshowHand = reader.ReadBoolean();
			if (!SyncVarEqual(flag4, ref showHand))
			{
				OnShowHandChanged(flag4, showHand);
			}
		}
		if ((num2 & 8L) != 0L)
		{
			int num3 = lightgunMode;
			NetworklightgunMode = reader.ReadPackedInt32();
			if (!SyncVarEqual(num3, ref lightgunMode))
			{
				OnLightgunModeChanged(num3, lightgunMode);
			}
		}
	}
}
