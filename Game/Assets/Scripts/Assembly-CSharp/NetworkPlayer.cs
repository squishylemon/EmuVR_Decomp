using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using Dissonance;
using Dissonance.Integrations.MirrorIgnorance;
using LiteNetLib;
using Mirror;
using Mirror.LiteNetLib4Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class NetworkPlayer : NetworkBehaviour
{
	private struct GrabData
	{
		public GameObject carriedObject;

		public Rigidbody carriedRigidbody;

		public Vector3 clientPosition;

		public Quaternion clientRotation;

		public Vector3 serverPosition;

		public Quaternion serverRotation;

		public Vector3 lastPosition;

		public Quaternion lastRotation;

		public float lastPositionUpdateTime;
	}

	public static NetworkPlayer Instance;

	private SessionPlayer sessionPlayer;

	private GrabData[] grabData = new GrabData[3];

	private FlexNetworkTransform[] flexes;

	private MirrorIgnorancePlayer ignorancePlayer;

	private static List<CableSocket> socketChildren;

	private static Dictionary<string, AudioClip> audioClips;

	[SerializeField]
	private Transform head;

	[SerializeField]
	private Transform remoteMenu;

	[SerializeField]
	private Transform lightgunGrip;

	[SerializeField]
	private Renderer nameTag;

	[SerializeField]
	private LabelTextRenderer labelTextRenderer;

	[SyncVar]
	private int playerIndex = -1;

	[NonSerialized]
	[SyncVar]
	public int ping;

	[NonSerialized]
	[SyncVar(hook = "OnIsReadyChanged")]
	public bool isReady;

	[SyncVar(hook = "OnMenuVisibleChanged")]
	private bool menuVisible;

	[SyncVar(hook = "OnHueChanged")]
	private float hue = -1f;

	[SyncVar(hook = "OnLightgunModeChanged")]
	private int lightgunMode;

	[SyncVar]
	private Vector3 menuPosition;

	[SyncVar]
	private Quaternion menuRotation;

	[NonSerialized]
	[SyncVar]
	public bool isVoiceEnabled;

	[NonSerialized]
	[SyncVar]
	public bool isDeafened;

	[NonSerialized]
	[SyncVar]
	public bool isMuted;

	[NonSerialized]
	public bool isLocallyMuted;

	[NonSerialized]
	public float voiceAmplitude;

	private float prevVoiceAmplitude;

	private Material playerHeadMaterial;

	private Material playerHandsMaterial;

	private Material menuMaterial;

	private Lightgun lightgun;

	private LightgunController lightgunController;

	private Vector3 nameTagOffset;

	private RenderTexture nameTagTexture;

	private bool shouldSyncIsReady;

	private string prevPlayerName;

	public float Hue
	{
		get
		{
			return hue;
		}
	}

	public Vector3 Scale
	{
		get
		{
			return head.localScale;
		}
	}

	public int NetworkplayerIndex
	{
		get
		{
			return playerIndex;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref playerIndex))
			{
				int num = playerIndex;
				SetSyncVar(value, ref playerIndex, 1uL);
			}
		}
	}

	public int Networkping
	{
		get
		{
			return ping;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref ping))
			{
				int num = ping;
				SetSyncVar(value, ref ping, 2uL);
			}
		}
	}

	public bool NetworkisReady
	{
		get
		{
			return isReady;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isReady))
			{
				bool oldIsReady = isReady;
				SetSyncVar(value, ref isReady, 4uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(4uL))
				{
					setSyncVarHookGuard(4uL, true);
					OnIsReadyChanged(oldIsReady, value);
					setSyncVarHookGuard(4uL, false);
				}
			}
		}
	}

	public bool NetworkmenuVisible
	{
		get
		{
			return menuVisible;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref menuVisible))
			{
				bool oldVisible = menuVisible;
				SetSyncVar(value, ref menuVisible, 8uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(8uL))
				{
					setSyncVarHookGuard(8uL, true);
					OnMenuVisibleChanged(oldVisible, value);
					setSyncVarHookGuard(8uL, false);
				}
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
				float oldHue = hue;
				SetSyncVar(value, ref hue, 16uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(16uL))
				{
					setSyncVarHookGuard(16uL, true);
					OnHueChanged(oldHue, value);
					setSyncVarHookGuard(16uL, false);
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
				SetSyncVar(value, ref lightgunMode, 32uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(32uL))
				{
					setSyncVarHookGuard(32uL, true);
					OnLightgunModeChanged(_, value);
					setSyncVarHookGuard(32uL, false);
				}
			}
		}
	}

	public Vector3 NetworkmenuPosition
	{
		get
		{
			return menuPosition;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref menuPosition))
			{
				Vector3 vector = menuPosition;
				SetSyncVar(value, ref menuPosition, 64uL);
			}
		}
	}

	public Quaternion NetworkmenuRotation
	{
		get
		{
			return menuRotation;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref menuRotation))
			{
				Quaternion quaternion = menuRotation;
				SetSyncVar(value, ref menuRotation, 128uL);
			}
		}
	}

	public bool NetworkisVoiceEnabled
	{
		get
		{
			return isVoiceEnabled;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isVoiceEnabled))
			{
				bool flag = isVoiceEnabled;
				SetSyncVar(value, ref isVoiceEnabled, 256uL);
			}
		}
	}

	public bool NetworkisDeafened
	{
		get
		{
			return isDeafened;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isDeafened))
			{
				bool flag = isDeafened;
				SetSyncVar(value, ref isDeafened, 512uL);
			}
		}
	}

	public bool NetworkisMuted
	{
		get
		{
			return isMuted;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isMuted))
			{
				bool flag = isMuted;
				SetSyncVar(value, ref isMuted, 1024uL);
			}
		}
	}

	private void Awake()
	{
		UnityEngine.Object.DontDestroyOnLoad(base.gameObject);
		ignorancePlayer = GetComponent<MirrorIgnorancePlayer>();
		flexes = GetComponents<FlexNetworkTransform>();
		for (int i = 0; i < 3; i++)
		{
			grabData[i] = default(GrabData);
		}
		nameTagOffset = nameTag.transform.position - head.position;
		Renderer[] componentsInChildren = GetComponentsInChildren<Renderer>(true);
		foreach (Renderer renderer in componentsInChildren)
		{
			if (renderer.sharedMaterial.name == "HandFresnel")
			{
				if (!playerHeadMaterial)
				{
					playerHeadMaterial = UnityEngine.Object.Instantiate(renderer.sharedMaterial);
				}
				renderer.sharedMaterial = playerHeadMaterial;
			}
			else if (renderer.sharedMaterial.name == "HandFresnelOccluded")
			{
				if (!playerHandsMaterial)
				{
					playerHandsMaterial = UnityEngine.Object.Instantiate(renderer.sharedMaterial);
				}
				renderer.sharedMaterial = playerHandsMaterial;
			}
			else if (renderer.sharedMaterial.name == "RemoteMenu")
			{
				if (!menuMaterial)
				{
					menuMaterial = UnityEngine.Object.Instantiate(renderer.sharedMaterial);
				}
				renderer.sharedMaterial = menuMaterial;
			}
		}
	}

	public override void OnStartServer()
	{
		base.OnStartServer();
		sessionPlayer = SessionPlayer.AttachNetworkPlayer(this);
		NetworkplayerIndex = sessionPlayer.playerIndex;
		InvokeRepeating("UpdatePing", 0f, 2f);
		Retroarch.CanPlayLimitedVideos();
	}

	public override void OnStopServer()
	{
		for (int i = 0; i < grabData.Length; i++)
		{
			ServerRelease(i);
		}
		GamesManager.ReloadCrcMatch();
		base.OnStopServer();
	}

	public override void OnStartClient()
	{
		base.OnStartClient();
		sessionPlayer = SessionPlayer.AttachNetworkPlayer(this, playerIndex);
		if (base.isLocalPlayer)
		{
			Instance = this;
			CmdSetPlayerHue(Settings.PlayerHue, base.isServer);
		}
		else
		{
			ShowHead(true);
			isLocallyMuted = VoiceManager.GetLocallyMuted(sessionPlayer.deviceIdentifier);
		}
		if (Application.isEditor)
		{
			base.name = "NetworkPlayer  [ " + (base.isLocalPlayer ? "YOU" : sessionPlayer.playerName) + " ]";
		}
	}

	public void ShowHead(bool show)
	{
		Renderer[] componentsInChildren = head.GetComponentsInChildren<Renderer>();
		foreach (Renderer renderer in componentsInChildren)
		{
			if (renderer.sharedMaterial.name.StartsWith("HandFresnel"))
			{
				renderer.enabled = show;
			}
		}
	}

	public override void OnStopClient()
	{
		base.OnStopClient();
		SetNotReady();
		sessionPlayer.isReadyLobby = false;
		sessionPlayer.readyProgress = 0f;
	}

	[Command]
	private void CmdSetVoice(bool isVoiceEnabled, bool isDeafened, bool isMuted)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(isVoiceEnabled);
		writer.WriteBoolean(isDeafened);
		writer.WriteBoolean(isMuted);
		SendCommandInternal(typeof(NetworkPlayer), "CmdSetVoice", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void Update()
	{
		if (!isReady)
		{
			return;
		}
		if (base.isServer && shouldSyncIsReady && (bool)sessionPlayer)
		{
			shouldSyncIsReady = false;
			sessionPlayer.SetState(true, true);
			if (playerIndex > 0 && sessionPlayer.isLateJoiner == 1)
			{
				NetworkManager.NetworkLog(sessionPlayer.playerName + " has joined the room.", true, sessionPlayer.playerIndex - 100);
				NetworkManager.NetworkLog("You have joined " + NetworkManager.ServerName + ".", true, sessionPlayer.playerIndex);
				sessionPlayer.isLateJoiner = -1;
			}
		}
		if (remoteMenu.gameObject.activeSelf && menuMaterial.color.a > 0f)
		{
			Color color = Color.HSVToRGB(hue, 0.85f, 0.35f);
			color.a = menuMaterial.color.a - Time.deltaTime * 0.075f;
			menuMaterial.color = color;
			if (menuMaterial.color.a <= 0f)
			{
				remoteMenu.gameObject.SetActive(false);
			}
		}
		if (base.isLocalPlayer)
		{
			if (lightgunController == null)
			{
				PlayerVRSetup instance = PlayerVRSetup.Instance;
				lightgunController = (((object)instance != null) ? instance.GetComponentInChildren<LightgunController>() : null);
			}
			else if (lightgunMode != lightgunController.LightgunMode)
			{
				CmdSetLightgunMode(lightgunController.LightgunMode);
			}
			if (!GameManager.isHeadless && (isVoiceEnabled != VoiceManager.IsVoiceEnabled || isDeafened != DissonanceComms.Instance.IsDeafened || isMuted != DissonanceComms.Instance.IsMuted))
			{
				CmdSetVoice(VoiceManager.IsVoiceEnabled, DissonanceComms.Instance.IsDeafened, DissonanceComms.Instance.IsMuted);
			}
			if (SessionPlayer.PlayersCount > 0)
			{
				if (base.isClientOnly && SessionPlayer.PlayersCount > Analytics.maxClientNetplayPlayers)
				{
					Analytics.maxClientNetplayPlayers = SessionPlayer.PlayersCount;
				}
				if (base.isServer && SessionPlayer.PlayersCount > Analytics.maxHostNetplayPlayers)
				{
					Analytics.maxHostNetplayPlayers = SessionPlayer.PlayersCount;
					ServerInfo.UpdateMaxConcurrentPlayers();
				}
			}
		}
		else
		{
			bool flag = Settings.ShowPlayerNames == 2 || (Settings.ShowPlayerNames == 1 && SessionPlayer.PlayersCount >= 3);
			if (flag && !GameManager.isHeadless)
			{
				if (sessionPlayer != null && prevPlayerName != sessionPlayer.playerName)
				{
					prevPlayerName = sessionPlayer.playerName;
					if (!nameTagTexture)
					{
						nameTagTexture = new RenderTexture(512, 256, 0, RenderTextureFormat.R8);
						nameTag.material.SetTexture("_AlphaMask", nameTagTexture);
					}
					LabelTextRendererManager.RenderText(sessionPlayer.playerName, 512, 256, labelTextRenderer, nameTagTexture);
				}
				nameTag.transform.position = head.position + nameTagOffset + Vector3.up * (head.localScale.y - 1f) * 0.15f;
				Quaternion quaternion = Quaternion.LookRotation(PlayerVRSetup.PlayerCamera.transform.position - nameTag.transform.position);
				nameTag.transform.rotation = Quaternion.Euler(0f - quaternion.eulerAngles.x, quaternion.eulerAngles.y + 180f, 0f);
				Vector3 lhs = PlayerVRSetup.PlayerCamera.transform.position - head.transform.position;
				lhs.y = 0f;
				lhs.Normalize();
				Vector3 forward = head.transform.forward;
				forward.y = 0f;
				forward.Normalize();
				float num = Mathf.Clamp(Vector3.Dot(lhs, forward) + 0.25f, 0f, 1f);
				float num2 = Mathf.Clamp01(Vector3.Distance(PlayerVRSetup.PlayerCamera.transform.position, nameTag.transform.position) * 3f - 1.3f);
				nameTag.material.SetFloat("_Alpha", num * num2);
			}
			if (nameTag.gameObject.activeSelf != flag)
			{
				nameTag.gameObject.SetActive(flag);
			}
			if (!GameManager.isHeadless && ignorancePlayer.VoiceState != null && ignorancePlayer.VoiceState.IsLocallyMuted != isLocallyMuted)
			{
				ignorancePlayer.VoiceState.IsLocallyMuted = isLocallyMuted;
			}
		}
		if (!GameManager.isHeadless)
		{
			if (isVoiceEnabled && ignorancePlayer.VoiceState != null && ignorancePlayer.VoiceState.IsSpeaking)
			{
				voiceAmplitude = ignorancePlayer.VoiceState.Amplitude;
			}
			else if (voiceAmplitude > 0f)
			{
				voiceAmplitude = 0f;
			}
			if (prevVoiceAmplitude != voiceAmplitude)
			{
				prevVoiceAmplitude = voiceAmplitude;
				playerHeadMaterial.SetFloat("_Speaking", Mathf.Clamp01(Mathf.Sqrt(voiceAmplitude * 12f)));
			}
		}
	}

	private void FixedUpdate()
	{
		if (base.isServer)
		{
			for (int i = 0; i < grabData.Length; i++)
			{
				if (!grabData[i].carriedRigidbody)
				{
					continue;
				}
				if (i == 0)
				{
					Vector3 vector = grabData[i].clientPosition - grabData[i].carriedRigidbody.worldCenterOfMass;
					grabData[i].carriedRigidbody.velocity = vector / Time.fixedDeltaTime * 0.2f;
					if (grabData[i].clientRotation.w == -999f)
					{
						grabData[i].carriedRigidbody.angularVelocity = Vector3.zero;
					}
					else
					{
						grabData[i].carriedRigidbody.angularVelocity = Utils.RotationDelta(grabData[i].carriedRigidbody.rotation, Quaternion.Lerp(grabData[i].carriedRigidbody.rotation, grabData[i].clientRotation, Time.fixedDeltaTime * 10f));
					}
					if (Vector3.SqrMagnitude(grabData[i].carriedRigidbody.position - grabData[i].serverPosition) > 0.0001f || Quaternion.Angle(grabData[i].carriedRigidbody.rotation, grabData[i].serverRotation) > 0.02f)
					{
						grabData[i].serverPosition = grabData[i].carriedRigidbody.position;
						grabData[i].serverRotation = grabData[i].carriedRigidbody.rotation;
						TargetReconcilePosition(grabData[i].carriedRigidbody.position, grabData[i].carriedRigidbody.rotation);
					}
					continue;
				}
				if (grabData[i].lastPosition != grabData[i].clientPosition)
				{
					grabData[i].lastPosition = grabData[i].clientPosition;
					grabData[i].carriedRigidbody.MovePosition(grabData[i].clientPosition);
				}
				if (grabData[i].lastRotation != grabData[i].clientRotation)
				{
					grabData[i].lastRotation = grabData[i].clientRotation;
					grabData[i].carriedRigidbody.MoveRotation(grabData[i].clientRotation);
				}
				if (grabData[i].carriedRigidbody.useGravity)
				{
					grabData[i].carriedRigidbody.useGravity = false;
				}
			}
		}
		if (base.isLocalPlayer && NetworkManager.IsClientOnly && (bool)ObjectGrabber.carriedObject)
		{
			float num = Time.time - grabData[0].lastPositionUpdateTime;
			if (num > 0.5f)
			{
				float t = 0.001f + 0.22f * Mathf.Pow(Mathf.Min(num - 0.5f, 1f), 2f);
				ObjectGrabber.carriedObject.transform.position = Vector3.Lerp(ObjectGrabber.carriedObject.transform.position, grabData[0].serverPosition, t);
				ObjectGrabber.carriedObject.transform.rotation = Quaternion.Slerp(ObjectGrabber.carriedObject.transform.rotation, grabData[0].serverRotation, t);
				ObjectGrabber.carriedRigidbody.isKinematic = true;
			}
			else
			{
				ObjectGrabber.carriedRigidbody.isKinematic = false;
			}
		}
		if (base.isLocalPlayer && isReady && PlayerVRSetup.PlayerCamera.transform.localPosition != Vector3.zero)
		{
			head.position = PlayerVRSetup.PlayerCamera.transform.position;
			head.rotation = PlayerVRSetup.PlayerCamera.transform.rotation;
			head.localScale = PlayerVRSetup.Instance.transform.localScale;
		}
	}

	public static void SetGrabData(int handType, Vector3 position, Quaternion rotation, bool reliable = false)
	{
		if (reliable)
		{
			Instance.CmdSetGrabDataReliable(handType, position, rotation);
		}
		else if (Vector3.SqrMagnitude(Instance.grabData[handType].lastPosition - position) > ((handType == 0) ? 0.0001f : 1E-05f) || Quaternion.Angle(Instance.grabData[handType].lastRotation, rotation) > ((handType == 0) ? 0.01f : 0.001f))
		{
			Instance.grabData[handType].lastPosition = position;
			Instance.grabData[handType].lastRotation = rotation;
			Instance.grabData[handType].lastPositionUpdateTime = Time.time;
			Instance.CmdSetGrabDataUnreliable(handType, position, rotation);
		}
	}

	[Command]
	private void CmdSetGrabDataReliable(int handType, Vector3 position, Quaternion rotation)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(handType);
		writer.WriteVector3(position);
		writer.WriteQuaternion(rotation);
		SendCommandInternal(typeof(NetworkPlayer), "CmdSetGrabDataReliable", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(channel = 1)]
	private void CmdSetGrabDataUnreliable(int handType, Vector3 position, Quaternion rotation)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(handType);
		writer.WriteVector3(position);
		writer.WriteQuaternion(rotation);
		SendCommandInternal(typeof(NetworkPlayer), "CmdSetGrabDataUnreliable", writer, 1);
		NetworkWriterPool.Recycle(writer);
	}

	[TargetRpc(channel = 1)]
	private void TargetReconcilePosition(Vector3 position, Quaternion rotation)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteVector3(position);
		writer.WriteQuaternion(rotation);
		SendTargetRPCInternal(null, typeof(NetworkPlayer), "TargetReconcilePosition", writer, 1);
		NetworkWriterPool.Recycle(writer);
	}

	public static void Grab(int handType, GameObject carriedObject)
	{
		ValueTuple<GameObject, int> valueTuple = PackNetworkObject(carriedObject);
		GameObject item = valueTuple.Item1;
		int item2 = valueTuple.Item2;
		Instance.CmdGrab(handType, item, item2, Vector3.zero, Vector3.zero, Instance.playerIndex);
	}

	public static void Release(int handType, Vector3 velocity = default(Vector3), Vector3 angularVelocity = default(Vector3))
	{
		Instance.CmdGrab(handType, null, -1, velocity, angularVelocity, Instance.playerIndex);
	}

	[Command]
	private void CmdGrab(int handType, GameObject target, int childIndex, Vector3 velocity, Vector3 angularVelocity, int playerIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(handType);
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		writer.WriteVector3(velocity);
		writer.WriteVector3(angularVelocity);
		writer.WritePackedInt32(playerIndex);
		SendCommandInternal(typeof(NetworkPlayer), "CmdGrab", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	public static void ForceOthersToRelease(GameObject carriedObject, bool everyone = false)
	{
		ValueTuple<GameObject, int> valueTuple = PackNetworkObject(carriedObject);
		GameObject item = valueTuple.Item1;
		int item2 = valueTuple.Item2;
		Instance.RpcForceOthersToRelease(item, item2, everyone ? (-1) : Instance.playerIndex);
	}

	[ClientRpc]
	private void RpcForceOthersToRelease(GameObject target, int childIndex, int playerIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		writer.WritePackedInt32(playerIndex);
		SendRPCInternal(typeof(NetworkPlayer), "RpcForceOthersToRelease", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private void ServerGrab(int handType, GameObject carriedObject)
	{
		if ((bool)carriedObject)
		{
			grabData[handType].carriedObject = carriedObject;
			grabData[handType].carriedRigidbody = carriedObject.GetComponent<Rigidbody>();
			grabData[handType].clientPosition = grabData[handType].carriedRigidbody.position;
			grabData[handType].clientRotation = grabData[handType].carriedRigidbody.rotation;
			if (handType == 0)
			{
				ObjectGrabber.SetupCarriedRigidbody(grabData[handType].carriedRigidbody, true);
				return;
			}
			grabData[handType].carriedRigidbody.useGravity = false;
			grabData[handType].carriedRigidbody.isKinematic = true;
			grabData[handType].carriedRigidbody.collisionDetectionMode = CollisionDetectionMode.ContinuousSpeculative;
		}
	}

	private void ServerRelease(int handType, Vector3 velocity = default(Vector3), Vector3 angularVelocity = default(Vector3))
	{
		if (!grabData[handType].carriedRigidbody)
		{
			return;
		}
		if (handType == 0)
		{
			ObjectGrabber.SetupCarriedRigidbody(grabData[handType].carriedRigidbody, false);
		}
		else
		{
			grabData[handType].carriedRigidbody.useGravity = !grabData[handType].carriedRigidbody.GetComponent<Selectable>().zeroGravity;
			grabData[handType].carriedRigidbody.isKinematic = false;
			DelayedDiscreteCollision.Add(grabData[handType].carriedRigidbody);
			if (FlexNetworkTransform.IsFrozen(grabData[handType].carriedObject.transform))
			{
				grabData[handType].carriedRigidbody.isKinematic = true;
			}
		}
		if (velocity != Vector3.zero)
		{
			grabData[handType].carriedRigidbody.velocity = velocity;
		}
		if (angularVelocity != Vector3.zero)
		{
			grabData[handType].carriedRigidbody.angularVelocity = angularVelocity;
		}
		NearCollisionsDisabler.Remove(grabData[handType].carriedRigidbody.gameObject);
		DetachingCollisionDisabler component = grabData[handType].carriedRigidbody.GetComponent<DetachingCollisionDisabler>();
		if ((object)component != null)
		{
			component.RestoreCollision();
		}
		grabData[handType].carriedObject = null;
		grabData[handType].carriedRigidbody = null;
	}

	public static void DisableCloseCollision(GameObject carriedObject, Vector3 center, float radius)
	{
		ValueTuple<GameObject, int> valueTuple = PackNetworkObject(carriedObject);
		GameObject item = valueTuple.Item1;
		int item2 = valueTuple.Item2;
		NearCollisionsDisabler.Add(carriedObject, center, radius);
		if (NetworkManager.IsClientOnly)
		{
			Instance.CmdDisableCloseCollision(item, item2, center, radius);
		}
	}

	[Command]
	private void CmdDisableCloseCollision(GameObject target, int childIndex, Vector3 center, float radius)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		writer.WriteVector3(center);
		writer.WriteSingle(radius);
		SendCommandInternal(typeof(NetworkPlayer), "CmdDisableCloseCollision", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	public static void SetFlexGrabbed(GameObject grabbedObject, bool grabbing)
	{
		Instance.StartCoroutine(SetFlexGrabbedCoroutine(grabbedObject, grabbing));
	}

	private static IEnumerator SetFlexGrabbedCoroutine(GameObject grabbedObject, bool grabbing)
	{
		int tries = 0;
		while (tries < 100 && (bool)grabbedObject)
		{
			FlexNetworkTransform[] componentsInParent = grabbedObject.GetComponentsInParent<FlexNetworkTransform>(true);
			foreach (FlexNetworkTransform flexNetworkTransform in componentsInParent)
			{
				if (flexNetworkTransform.TargetTransform == grabbedObject.transform)
				{
					flexNetworkTransform.isGrabbed = grabbing;
					tries = 100;
					break;
				}
			}
			tries++;
			yield return null;
		}
	}

	public static bool IsGrabbed(GameObject gameObject)
	{
		if (!NetworkServer.active || gameObject == null)
		{
			return false;
		}
		foreach (SessionPlayer value in SessionPlayer.Players.Values)
		{
			NetworkPlayer networkPlayer = value.networkPlayer;
			GrabData[] array = (((object)networkPlayer != null) ? networkPlayer.grabData : null);
			for (int i = 0; i < array.Length; i++)
			{
				if (array[i].carriedObject == gameObject)
				{
					return true;
				}
			}
		}
		return false;
	}

	public static void ToggleGravity(int handType, GameObject carriedObject)
	{
		ValueTuple<GameObject, int> valueTuple = PackNetworkObject(carriedObject);
		GameObject item = valueTuple.Item1;
		int item2 = valueTuple.Item2;
		Instance.CmdToggleGravity(handType, item, item2);
	}

	[Command]
	private void CmdToggleGravity(int handType, GameObject target, int childIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(handType);
		writer.WriteGameObject(target);
		writer.WritePackedInt32(childIndex);
		SendCommandInternal(typeof(NetworkPlayer), "CmdToggleGravity", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	public static void AttachMedium(GameObject system, GameObject medium, bool attaching = true)
	{
		if (Instance.isServer)
		{
			Instance.RpcAttachMedium(system, medium, attaching);
		}
		else
		{
			Instance.CmdAttachMedium(system, medium, attaching);
		}
		AttachMediumLocal(system, medium, attaching);
	}

	[Command]
	private void CmdAttachMedium(GameObject system, GameObject medium, bool attaching)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(system);
		writer.WriteGameObject(medium);
		writer.WriteBoolean(attaching);
		SendCommandInternal(typeof(NetworkPlayer), "CmdAttachMedium", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc(excludeOwner = true)]
	private void RpcAttachMedium(GameObject system, GameObject medium, bool attaching)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(system);
		writer.WriteGameObject(medium);
		writer.WriteBoolean(attaching);
		SendRPCInternal(typeof(NetworkPlayer), "RpcAttachMedium", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void AttachMediumLocal(GameObject system, GameObject medium, bool attaching = true)
	{
		Socket componentInChildren = system.GetComponentInChildren<Socket>();
		if (attaching)
		{
			componentInChildren.ManualAttach(medium.GetComponentInChildren<Socket>());
		}
		else
		{
			componentInChildren.Detach();
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdAddThrowInserter(GameObject gameObject)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(gameObject);
		SendCommandInternal(typeof(NetworkPlayer), "CmdAddThrowInserter", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void ConnectPlug(CablePlug plug1, CablePlug plug2, bool connecting = true, bool ignoreLocal = false)
	{
		ValueTuple<GameObject, int> valueTuple = PackPlug(plug1);
		ValueTuple<GameObject, int> valueTuple2 = PackPlug(plug2);
		if (Instance.isServer)
		{
			Instance.RpcConnectPlug(valueTuple.Item1, valueTuple.Item2, valueTuple2.Item1, valueTuple2.Item2, connecting);
		}
		else
		{
			Instance.CmdConnectPlug(valueTuple.Item1, valueTuple.Item2, valueTuple2.Item1, valueTuple2.Item2, connecting);
		}
		if (!ignoreLocal)
		{
			ConnectPlugLocal(valueTuple.Item1, valueTuple.Item2, valueTuple2.Item1, valueTuple2.Item2, connecting);
		}
	}

	[Command]
	private void CmdConnectPlug(GameObject plugOwner1, int childIndex1, GameObject plugOwner2, int childIndex2, bool connecting)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(plugOwner1);
		writer.WritePackedInt32(childIndex1);
		writer.WriteGameObject(plugOwner2);
		writer.WritePackedInt32(childIndex2);
		writer.WriteBoolean(connecting);
		SendCommandInternal(typeof(NetworkPlayer), "CmdConnectPlug", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc(excludeOwner = true)]
	private void RpcConnectPlug(GameObject plugOwner1, int childIndex1, GameObject plugOwner2, int childIndex2, bool connecting)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteGameObject(plugOwner1);
		writer.WritePackedInt32(childIndex1);
		writer.WriteGameObject(plugOwner2);
		writer.WritePackedInt32(childIndex2);
		writer.WriteBoolean(connecting);
		SendRPCInternal(typeof(NetworkPlayer), "RpcConnectPlug", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void ConnectPlugLocal(GameObject plugOwner1, int childIndex1, GameObject plugOwner2, int childIndex2, bool connecting = true)
	{
		CablePlug cablePlug = UnpackPlug(plugOwner1, childIndex1);
		if (connecting)
		{
			CablePlug otherPlug = UnpackPlug(plugOwner2, childIndex2);
			cablePlug.ManualConnect(otherPlug);
		}
		else
		{
			cablePlug.ManualDisconnect();
		}
	}

	public void SetNotReady()
	{
		NetworkisReady = false;
		shouldSyncIsReady = false;
		nameTag.gameObject.SetActive(false);
		remoteMenu.gameObject.SetActive(false);
		FlexNetworkTransform[] array = flexes;
		foreach (FlexNetworkTransform flexNetworkTransform in array)
		{
			flexNetworkTransform.enabled = false;
			if ((bool)flexNetworkTransform.TargetTransform)
			{
				flexNetworkTransform.TargetTransform.position = Vector3.one * -100f;
			}
		}
	}

	private void OnIsReadyChanged(bool oldIsReady, bool newIsReady)
	{
		shouldSyncIsReady = isReady;
		FlexNetworkTransform[] array = flexes;
		foreach (FlexNetworkTransform flexNetworkTransform in array)
		{
			if (!isReady)
			{
				flexNetworkTransform.enabled = false;
				if ((bool)flexNetworkTransform.TargetTransform)
				{
					flexNetworkTransform.TargetTransform.position = Vector3.one * -100f;
				}
			}
			else if ((bool)flexNetworkTransform.TargetTransform)
			{
				flexNetworkTransform.ForceDataRefresh();
				flexNetworkTransform.enabled = true;
			}
		}
	}

	[Command]
	public void CmdSetPlayerHue(float hue, bool isServer)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteSingle(hue);
		writer.WriteBoolean(isServer);
		SendCommandInternal(typeof(NetworkPlayer), "CmdSetPlayerHue", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnHueChanged(float oldHue, float newHue)
	{
		if (base.isLocalPlayer)
		{
			PlayerVRSetup.PlayerHue = newHue;
		}
		Color value = Color.HSVToRGB(newHue, 0.47f, 1f);
		playerHeadMaterial.SetColor("_BaseColor", value);
		playerHandsMaterial.SetColor("_BaseColor", value);
		nameTag.material.SetColor("_BaseColor", value);
	}

	public static void ShowMenu(bool show, Vector3 position, Quaternion rotation)
	{
		if (NetworkClient.isConnected)
		{
			NetworkPlayer instance = Instance;
			if ((object)instance != null)
			{
				instance.CmdShowMenu(show, position, rotation);
			}
		}
	}

	[Command]
	private void CmdShowMenu(bool visible, Vector3 position, Quaternion rotation)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(visible);
		writer.WriteVector3(position);
		writer.WriteQuaternion(rotation);
		SendCommandInternal(typeof(NetworkPlayer), "CmdShowMenu", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnMenuVisibleChanged(bool oldVisible, bool newVisible)
	{
		if (!base.isLocalPlayer)
		{
			if (menuVisible)
			{
				remoteMenu.position = menuPosition;
				remoteMenu.rotation = menuRotation;
			}
			Color color = menuMaterial.color;
			color.a = 0.75f;
			menuMaterial.color = color;
			remoteMenu.gameObject.SetActive(menuVisible);
		}
	}

	[Command]
	private void CmdSetLightgunMode(int mode)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(mode);
		SendCommandInternal(typeof(NetworkPlayer), "CmdSetLightgunMode", writer, 0);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnLightgunModeChanged(int _, int lightgunMode)
	{
		NetworklightgunMode = lightgunMode;
		if (base.isLocalPlayer)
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
			UnityEngine.Object.Destroy(((object)obj != null) ? obj.gameObject : null);
			lightgun = Lightgun.Load(lightgunMode, lightgunGrip);
			lightgun.SnapGrip(lightgunGrip);
		}
	}

	public static bool RequestClientScreenshot()
	{
		if (SessionPlayer.PlayersCount < 1)
		{
			return false;
		}
		if (!GameManager.isHeadless)
		{
			ThumbnailCamera.SaveThumbnail("Saved Data\\Cache\\Local\\server_screenshot.jpg");
			return true;
		}
		int num = 0;
		int num2 = int.MaxValue;
		foreach (SessionPlayer value in SessionPlayer.Players.Values)
		{
			if (value.playerIndex > 0)
			{
				NetworkPlayer networkPlayer = value.networkPlayer;
				if ((object)networkPlayer != null && networkPlayer.isReady && value.networkPlayer.ping < num2)
				{
					num = value.playerIndex;
					num2 = value.networkPlayer.ping;
				}
			}
		}
		if (num > 0)
		{
			Instance.RpcRequestClientScreenshot(num);
			return true;
		}
		return false;
	}

	[ClientRpc]
	private void RpcRequestClientScreenshot(int playerIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(playerIndex);
		SendRPCInternal(typeof(NetworkPlayer), "RpcRequestClientScreenshot", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	private void CmdReceiveClientScreenshot(byte[] texture)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBytesAndSize(texture);
		SendCommandInternal(typeof(NetworkPlayer), "CmdReceiveClientScreenshot", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	public void RpcPlayAudioClip(string path, Vector3 position, float volume)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(path);
		writer.WriteVector3(position);
		writer.WriteSingle(volume);
		SendRPCInternal(typeof(NetworkPlayer), "RpcPlayAudioClip", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	[return: TupleElementNames(new string[] { "gameObject", "childIndex" })]
	public static ValueTuple<GameObject, int> PackNetworkObject(GameObject gameObject)
	{
		int item = -1;
		if (!gameObject.GetComponent<NetworkIdentity>() && (bool)gameObject.transform.parent.GetComponent<NetworkIdentity>())
		{
			item = gameObject.transform.GetSiblingIndex();
			gameObject = gameObject.transform.parent.gameObject;
		}
		return new ValueTuple<GameObject, int>(gameObject, item);
	}

	public static GameObject UnpackNetworkObject(GameObject gameObject, int childIndex)
	{
		if (childIndex < 0)
		{
			return gameObject;
		}
		return gameObject.transform.GetChild(childIndex).gameObject;
	}

	[return: TupleElementNames(new string[] { "gameObject", "childIndex" })]
	public static ValueTuple<GameObject, int> PackPlug(CablePlug plug)
	{
		if (!plug)
		{
			return new ValueTuple<GameObject, int>(null, 0);
		}
		plug.socket.ownerObject.GetComponentsInChildren(socketChildren);
		return new ValueTuple<GameObject, int>(plug.socket.ownerObject, socketChildren.IndexOf(plug.socket));
	}

	public static CablePlug UnpackPlug(GameObject gameObject, int childIndex)
	{
		if (!gameObject || childIndex < 0)
		{
			return null;
		}
		gameObject.GetComponentsInChildren(socketChildren);
		List<CableSocket> list = socketChildren;
		if (list == null)
		{
			return null;
		}
		CableSocket cableSocket = list[childIndex];
		if ((object)cableSocket == null)
		{
			return null;
		}
		return cableSocket.plug;
	}

	private void UpdatePing()
	{
		NetPeer[] peers = LiteNetLib4MirrorServer.Peers;
		int? obj;
		if (peers == null)
		{
			obj = null;
		}
		else
		{
			NetPeer obj2 = peers[base.netIdentity.connectionToClient.connectionId];
			obj = ((obj2 != null) ? new int?(obj2.Ping) : ((int?)null)) * 2;
		}
		Networkping = obj ?? 0;
	}

	static NetworkPlayer()
	{
		socketChildren = new List<CableSocket>();
		audioClips = new Dictionary<string, AudioClip>();
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdSetVoice", InvokeCmdCmdSetVoice, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdSetGrabDataReliable", InvokeCmdCmdSetGrabDataReliable, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdSetGrabDataUnreliable", InvokeCmdCmdSetGrabDataUnreliable, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdGrab", InvokeCmdCmdGrab, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdDisableCloseCollision", InvokeCmdCmdDisableCloseCollision, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdToggleGravity", InvokeCmdCmdToggleGravity, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdAttachMedium", InvokeCmdCmdAttachMedium, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdAddThrowInserter", InvokeCmdCmdAddThrowInserter, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdConnectPlug", InvokeCmdCmdConnectPlug, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdSetPlayerHue", InvokeCmdCmdSetPlayerHue, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdShowMenu", InvokeCmdCmdShowMenu, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdSetLightgunMode", InvokeCmdCmdSetLightgunMode, false);
		RemoteCallHelper.RegisterCommandDelegate(typeof(NetworkPlayer), "CmdReceiveClientScreenshot", InvokeCmdCmdReceiveClientScreenshot, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "RpcForceOthersToRelease", InvokeRpcRpcForceOthersToRelease);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "RpcAttachMedium", InvokeRpcRpcAttachMedium);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "RpcConnectPlug", InvokeRpcRpcConnectPlug);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "RpcRequestClientScreenshot", InvokeRpcRpcRequestClientScreenshot);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "RpcPlayAudioClip", InvokeRpcRpcPlayAudioClip);
		RemoteCallHelper.RegisterRpcDelegate(typeof(NetworkPlayer), "TargetReconcilePosition", InvokeRpcTargetReconcilePosition);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSetVoice(bool isVoiceEnabled, bool isDeafened, bool isMuted)
	{
		NetworkisVoiceEnabled = isVoiceEnabled;
		NetworkisDeafened = isDeafened;
		NetworkisMuted = isMuted;
	}

	protected static void InvokeCmdCmdSetVoice(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetVoice called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdSetVoice(reader.ReadBoolean(), reader.ReadBoolean(), reader.ReadBoolean());
		}
	}

	private void CallCmdSetGrabDataReliable(int handType, Vector3 position, Quaternion rotation)
	{
		grabData[handType].clientPosition = position;
		grabData[handType].clientRotation = rotation;
	}

	protected static void InvokeCmdCmdSetGrabDataReliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetGrabDataReliable called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdSetGrabDataReliable(reader.ReadPackedInt32(), reader.ReadVector3(), reader.ReadQuaternion());
		}
	}

	private void CallCmdSetGrabDataUnreliable(int handType, Vector3 position, Quaternion rotation)
	{
		grabData[handType].clientPosition = position;
		grabData[handType].clientRotation = rotation;
	}

	protected static void InvokeCmdCmdSetGrabDataUnreliable(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetGrabDataUnreliable called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdSetGrabDataUnreliable(reader.ReadPackedInt32(), reader.ReadVector3(), reader.ReadQuaternion());
		}
	}

	private void CallTargetReconcilePosition(Vector3 position, Quaternion rotation)
	{
		grabData[0].serverPosition = position;
		grabData[0].serverRotation = rotation;
	}

	protected static void InvokeRpcTargetReconcilePosition(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("TargetRPC TargetReconcilePosition called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallTargetReconcilePosition(reader.ReadVector3(), reader.ReadQuaternion());
		}
	}

	private void CallCmdGrab(int handType, GameObject target, int childIndex, Vector3 velocity, Vector3 angularVelocity, int playerIndex)
	{
		GameObject gameObject = UnpackNetworkObject(target, childIndex);
		if ((bool)target && (bool)gameObject)
		{
			ServerGrab(handType, gameObject);
			RpcForceOthersToRelease(target, childIndex, playerIndex);
		}
		else
		{
			ServerRelease(handType, velocity, angularVelocity);
		}
	}

	protected static void InvokeCmdCmdGrab(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdGrab called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdGrab(reader.ReadPackedInt32(), reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadVector3(), reader.ReadVector3(), reader.ReadPackedInt32());
		}
	}

	private void CallRpcForceOthersToRelease(GameObject target, int childIndex, int playerIndex)
	{
		GameObject gameObject = UnpackNetworkObject(target, childIndex);
		if (Instance.playerIndex != playerIndex && gameObject != null)
		{
			if (gameObject == ObjectGrabber.carriedObject)
			{
				ObjectGrabber.Instance.Release();
			}
			HandGrabber obj = HandGrabber.HandGrabbers[0];
			if ((object)obj != null)
			{
				obj.OffhandGrabbed(gameObject);
			}
			HandGrabber obj2 = HandGrabber.HandGrabbers[1];
			if ((object)obj2 != null)
			{
				obj2.OffhandGrabbed(gameObject);
			}
			Rigidbody component;
			if (NetworkServer.active && FlexNetworkTransform.IsFrozen(gameObject.transform) && gameObject.GetComponent<Rigidbody>(out component))
			{
				component.isKinematic = true;
			}
		}
	}

	protected static void InvokeRpcRpcForceOthersToRelease(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcForceOthersToRelease called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallRpcForceOthersToRelease(reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadPackedInt32());
		}
	}

	private void CallCmdDisableCloseCollision(GameObject target, int childIndex, Vector3 center, float radius)
	{
		NearCollisionsDisabler.Add(UnpackNetworkObject(target, childIndex), center, radius);
	}

	protected static void InvokeCmdCmdDisableCloseCollision(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdDisableCloseCollision called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdDisableCloseCollision(reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadVector3(), reader.ReadSingle());
		}
	}

	private void CallCmdToggleGravity(int handType, GameObject target, int childIndex)
	{
		GameObject gameObject = UnpackNetworkObject(target, childIndex);
		Selectable component;
		if ((bool)target && (bool)gameObject && gameObject.GetComponent<Selectable>(out component))
		{
			component.zeroGravity = !component.zeroGravity;
			component.GetComponent<Rigidbody>().AddForce(component.zeroGravity ? Vector3.up : Vector3.down, ForceMode.VelocityChange);
		}
	}

	protected static void InvokeCmdCmdToggleGravity(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdToggleGravity called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdToggleGravity(reader.ReadPackedInt32(), reader.ReadGameObject(), reader.ReadPackedInt32());
		}
	}

	private void CallCmdAttachMedium(GameObject system, GameObject medium, bool attaching)
	{
		RpcAttachMedium(system, medium, attaching);
		AttachMediumLocal(system, medium, attaching);
	}

	protected static void InvokeCmdCmdAttachMedium(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdAttachMedium called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdAttachMedium(reader.ReadGameObject(), reader.ReadGameObject(), reader.ReadBoolean());
		}
	}

	private void CallRpcAttachMedium(GameObject system, GameObject medium, bool attaching)
	{
		if (!base.isServer)
		{
			AttachMediumLocal(system, medium, attaching);
		}
	}

	protected static void InvokeRpcRpcAttachMedium(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcAttachMedium called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallRpcAttachMedium(reader.ReadGameObject(), reader.ReadGameObject(), reader.ReadBoolean());
		}
	}

	public void CallCmdAddThrowInserter(GameObject gameObject)
	{
		gameObject.AddComponent<ThrowInserter>();
	}

	protected static void InvokeCmdCmdAddThrowInserter(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdAddThrowInserter called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdAddThrowInserter(reader.ReadGameObject());
		}
	}

	private void CallCmdConnectPlug(GameObject plugOwner1, int childIndex1, GameObject plugOwner2, int childIndex2, bool connecting)
	{
		RpcConnectPlug(plugOwner1, childIndex1, plugOwner2, childIndex2, connecting);
		ConnectPlugLocal(plugOwner1, childIndex1, plugOwner2, childIndex2, connecting);
	}

	protected static void InvokeCmdCmdConnectPlug(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdConnectPlug called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdConnectPlug(reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadBoolean());
		}
	}

	private void CallRpcConnectPlug(GameObject plugOwner1, int childIndex1, GameObject plugOwner2, int childIndex2, bool connecting)
	{
		if (!base.isServer)
		{
			ConnectPlugLocal(plugOwner1, childIndex1, plugOwner2, childIndex2, connecting);
		}
	}

	protected static void InvokeRpcRpcConnectPlug(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcConnectPlug called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallRpcConnectPlug(reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadGameObject(), reader.ReadPackedInt32(), reader.ReadBoolean());
		}
	}

	public void CallCmdSetPlayerHue(float hue, bool isServer)
	{
		if (hue < 0f)
		{
			hue = (isServer ? 0.575f : UnityEngine.Random.value);
		}
		Networkhue = hue;
	}

	protected static void InvokeCmdCmdSetPlayerHue(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetPlayerHue called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdSetPlayerHue(reader.ReadSingle(), reader.ReadBoolean());
		}
	}

	private void CallCmdShowMenu(bool visible, Vector3 position, Quaternion rotation)
	{
		NetworkmenuPosition = position;
		NetworkmenuRotation = rotation;
		NetworkmenuVisible = visible;
	}

	protected static void InvokeCmdCmdShowMenu(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdShowMenu called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdShowMenu(reader.ReadBoolean(), reader.ReadVector3(), reader.ReadQuaternion());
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
			((NetworkPlayer)obj).CallCmdSetLightgunMode(reader.ReadPackedInt32());
		}
	}

	private void CallRpcRequestClientScreenshot(int playerIndex)
	{
		if (Instance.playerIndex == playerIndex && playerIndex > 0)
		{
			CmdReceiveClientScreenshot(ThumbnailCamera.SaveThumbnail(null, true).EncodeToJPG(50));
		}
	}

	protected static void InvokeRpcRpcRequestClientScreenshot(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcRequestClientScreenshot called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallRpcRequestClientScreenshot(reader.ReadPackedInt32());
		}
	}

	private void CallCmdReceiveClientScreenshot(byte[] texture)
	{
		File.WriteAllBytes("Saved Data\\Cache\\Local\\server_screenshot.jpg", texture);
	}

	protected static void InvokeCmdCmdReceiveClientScreenshot(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdReceiveClientScreenshot called on client.");
		}
		else
		{
			((NetworkPlayer)obj).CallCmdReceiveClientScreenshot(reader.ReadBytesAndSize());
		}
	}

	public void CallRpcPlayAudioClip(string path, Vector3 position, float volume)
	{
		if (!audioClips.ContainsKey(path) || audioClips[path] == null)
		{
			audioClips[path] = Resources.Load<AudioClip>(path);
		}
		AudioSource.PlayClipAtPoint(audioClips[path], position, volume);
	}

	protected static void InvokeRpcRpcPlayAudioClip(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcPlayAudioClip called on server.");
		}
		else
		{
			((NetworkPlayer)obj).CallRpcPlayAudioClip(reader.ReadString(), reader.ReadVector3(), reader.ReadSingle());
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WritePackedInt32(playerIndex);
			writer.WritePackedInt32(ping);
			writer.WriteBoolean(isReady);
			writer.WriteBoolean(menuVisible);
			writer.WriteSingle(hue);
			writer.WritePackedInt32(lightgunMode);
			writer.WriteVector3(menuPosition);
			writer.WriteQuaternion(menuRotation);
			writer.WriteBoolean(isVoiceEnabled);
			writer.WriteBoolean(isDeafened);
			writer.WriteBoolean(isMuted);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WritePackedInt32(playerIndex);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WritePackedInt32(ping);
			result = true;
		}
		if ((base.syncVarDirtyBits & 4L) != 0L)
		{
			writer.WriteBoolean(isReady);
			result = true;
		}
		if ((base.syncVarDirtyBits & 8L) != 0L)
		{
			writer.WriteBoolean(menuVisible);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x10L) != 0L)
		{
			writer.WriteSingle(hue);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x20L) != 0L)
		{
			writer.WritePackedInt32(lightgunMode);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x40L) != 0L)
		{
			writer.WriteVector3(menuPosition);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x80L) != 0L)
		{
			writer.WriteQuaternion(menuRotation);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x100L) != 0L)
		{
			writer.WriteBoolean(isVoiceEnabled);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x200L) != 0L)
		{
			writer.WriteBoolean(isDeafened);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x400L) != 0L)
		{
			writer.WriteBoolean(isMuted);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			int num = playerIndex;
			NetworkplayerIndex = reader.ReadPackedInt32();
			int num2 = ping;
			Networkping = reader.ReadPackedInt32();
			bool flag = isReady;
			NetworkisReady = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref isReady))
			{
				OnIsReadyChanged(flag, isReady);
			}
			bool flag2 = menuVisible;
			NetworkmenuVisible = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref menuVisible))
			{
				OnMenuVisibleChanged(flag2, menuVisible);
			}
			float num3 = hue;
			Networkhue = reader.ReadSingle();
			if (!SyncVarEqual(num3, ref hue))
			{
				OnHueChanged(num3, hue);
			}
			int num4 = lightgunMode;
			NetworklightgunMode = reader.ReadPackedInt32();
			if (!SyncVarEqual(num4, ref lightgunMode))
			{
				OnLightgunModeChanged(num4, lightgunMode);
			}
			Vector3 vector = menuPosition;
			NetworkmenuPosition = reader.ReadVector3();
			Quaternion quaternion = menuRotation;
			NetworkmenuRotation = reader.ReadQuaternion();
			bool flag3 = isVoiceEnabled;
			NetworkisVoiceEnabled = reader.ReadBoolean();
			bool flag4 = isDeafened;
			NetworkisDeafened = reader.ReadBoolean();
			bool flag5 = isMuted;
			NetworkisMuted = reader.ReadBoolean();
			return;
		}
		long num5 = (long)reader.ReadPackedUInt64();
		if ((num5 & 1L) != 0L)
		{
			int num6 = playerIndex;
			NetworkplayerIndex = reader.ReadPackedInt32();
		}
		if ((num5 & 2L) != 0L)
		{
			int num7 = ping;
			Networkping = reader.ReadPackedInt32();
		}
		if ((num5 & 4L) != 0L)
		{
			bool flag6 = isReady;
			NetworkisReady = reader.ReadBoolean();
			if (!SyncVarEqual(flag6, ref isReady))
			{
				OnIsReadyChanged(flag6, isReady);
			}
		}
		if ((num5 & 8L) != 0L)
		{
			bool flag7 = menuVisible;
			NetworkmenuVisible = reader.ReadBoolean();
			if (!SyncVarEqual(flag7, ref menuVisible))
			{
				OnMenuVisibleChanged(flag7, menuVisible);
			}
		}
		if ((num5 & 0x10L) != 0L)
		{
			float num8 = hue;
			Networkhue = reader.ReadSingle();
			if (!SyncVarEqual(num8, ref hue))
			{
				OnHueChanged(num8, hue);
			}
		}
		if ((num5 & 0x20L) != 0L)
		{
			int num9 = lightgunMode;
			NetworklightgunMode = reader.ReadPackedInt32();
			if (!SyncVarEqual(num9, ref lightgunMode))
			{
				OnLightgunModeChanged(num9, lightgunMode);
			}
		}
		if ((num5 & 0x40L) != 0L)
		{
			Vector3 vector2 = menuPosition;
			NetworkmenuPosition = reader.ReadVector3();
		}
		if ((num5 & 0x80L) != 0L)
		{
			Quaternion quaternion2 = menuRotation;
			NetworkmenuRotation = reader.ReadQuaternion();
		}
		if ((num5 & 0x100L) != 0L)
		{
			bool flag8 = isVoiceEnabled;
			NetworkisVoiceEnabled = reader.ReadBoolean();
		}
		if ((num5 & 0x200L) != 0L)
		{
			bool flag9 = isDeafened;
			NetworkisDeafened = reader.ReadBoolean();
		}
		if ((num5 & 0x400L) != 0L)
		{
			bool flag10 = isMuted;
			NetworkisMuted = reader.ReadBoolean();
		}
	}
}
