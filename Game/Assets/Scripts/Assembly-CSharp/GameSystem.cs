using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using EmuVR.InputManager;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class GameSystem : NetworkBehaviour
{
	private class SocketConnections : SyncDictionary<int, uint>
	{
		protected override void SerializeKey(NetworkWriter writer, int item)
		{
			writer.WritePackedInt32(item);
		}

		protected override int DeserializeKey(NetworkReader reader)
		{
			return reader.ReadPackedInt32();
		}

		protected override void SerializeItem(NetworkWriter writer, uint item)
		{
			writer.WritePackedUInt32(item);
		}

		protected override uint DeserializeItem(NetworkReader reader)
		{
			return reader.ReadPackedUInt32();
		}
	}

	[SerializeField]
	[SyncVar]
	public string systemName;

	[Space]
	[SerializeField]
	private string gamePath;

	private string sharingName;

	private ScreenController screenController;

	private ScreenController embeddedScreenController;

	private Retroarch retroarch;

	private Selectable selectable;

	private CableSocket avCableSocket;

	private LongPressControl longPressControl;

	private WaitForSeconds emptyScreenShutdownWait = new WaitForSeconds(10f);

	[SyncVar]
	private bool isReady;

	[NonSerialized]
	[SyncVar]
	public int portIndex = -1;

	[NonSerialized]
	[SyncVar]
	public bool retroarchIsRunning;

	[NonSerialized]
	[SyncVar]
	public string randomEventUrl;

	private static bool[] portSlots;

	[NonSerialized]
	[SyncVar]
	public float videoTime;

	[SyncVar]
	private bool videoIsPaused;

	private float lastVideoCheckTime = -1f;

	private float lastVideoRetroarchTime;

	private float lastVideoResyncTime;

	private float syncVideoLoadingTime;

	private bool isFFmpegMedia;

	private WaitForSeconds slowUpdateWait = new WaitForSeconds(1f);

	private Game _game;

	[SyncVar]
	private uint gameMediumObjectNetId;

	private GameObject gameMediumObject;

	private GameMedium _gameMedium;

	[Space]
	private GameObject _previousScreen;

	[SerializeField]
	private GameObject _screen;

	private SocketConnections socketConnections = new SocketConnections();

	private CableSocket[] cableSockets;

	private static GameSystem _controlledSystem;

	public GameSystemState SystemState { get; private set; }

	public Socket GameSocket { get; private set; }

	public bool IsConnected
	{
		get
		{
			return screenController != null;
		}
	}

	public bool IsUsingEmbeddedScreen
	{
		get
		{
			ScreenController obj = embeddedScreenController;
			return (((object)obj != null) ? obj.connectedGameSystem : null) == this;
		}
	}

	public bool HasAvCableSocket
	{
		get
		{
			return avCableSocket != null;
		}
	}

	public Retroarch Retroarch
	{
		get
		{
			return retroarch;
		}
	}

	public string GamePath
	{
		get
		{
			return gamePath;
		}
	}

	public bool HasMouseInput
	{
		get
		{
			if (Game != null)
			{
				return Game.mouse;
			}
			return false;
		}
	}

	public bool HasKeyboardInput
	{
		get
		{
			if (Game != null)
			{
				return Game.keyboard;
			}
			return false;
		}
	}

	public bool HasLightgun
	{
		get
		{
			if (Game != null)
			{
				return Game.lightgun > 0;
			}
			return false;
		}
	}

	public LightgunTarget LightgunTarget
	{
		get
		{
			ScreenController obj = screenController;
			if ((object)obj == null)
			{
				return null;
			}
			return obj.lightgunTarget;
		}
	}

	public ScreenController EmbeddedScreen
	{
		get
		{
			return embeddedScreenController;
		}
	}

	public int Port
	{
		get
		{
			return portIndex + NetworkManager.Port + 1;
		}
	}

	public Game Game
	{
		get
		{
			return _game;
		}
		set
		{
			_game = value;
			if ((bool)retroarch)
			{
				retroarch.game = value;
				if (retroarch.isRunning)
				{
					SystemState.Power(false, base.isClientOnly);
				}
			}
			gamePath = ((value == null) ? string.Empty : value.path);
			isFFmpegMedia = GamesManager.IsFFmpegMedia(value);
		}
	}

	public GameMedium GameMedium
	{
		get
		{
			return _gameMedium;
		}
		set
		{
			_gameMedium = value;
			Game = (value ? value.game : null);
			gameMediumObject = (value ? value.gameObject : null);
			if (base.isServer)
			{
				NetworkIdentity component;
				NetworkgameMediumObjectNetId = (((bool)gameMediumObject && gameMediumObject.GetComponent<NetworkIdentity>(out component)) ? component.netId : 0u);
				RandomEvent();
			}
		}
	}

	public GameObject Screen
	{
		get
		{
			return _screen;
		}
		set
		{
			if (!(_screen == value))
			{
				_screen = value;
				if (Application.isPlaying)
				{
					ConnectScreen();
				}
			}
		}
	}

	public static GameSystem ControlledSystem
	{
		get
		{
			return _controlledSystem;
		}
		set
		{
			if ((bool)_controlledSystem && (bool)_controlledSystem.retroarch)
			{
				_controlledSystem.retroarch.InputEnabled = false;
			}
			if (value == null && _controlledSystem != null)
			{
				if (!PlayerVRSetup.VREnabled && (_controlledSystem.HasMouseInput || _controlledSystem.HasLightgun))
				{
					PlayerController.SetLockedCursor(false, false, true);
				}
				if (PlayerVRSetup.VREnabled)
				{
					PlayerController.SetLockedCursor(false, false, true);
					PlayerController.SetLockedCursor(false);
				}
			}
			_controlledSystem = value;
			if ((bool)_controlledSystem)
			{
				if ((bool)_controlledSystem.retroarch)
				{
					_controlledSystem.retroarch.InputEnabled = true;
				}
				CablePlug.ManualSelectedPlugs = null;
				if (_controlledSystem.HasMouseInput || _controlledSystem.HasKeyboardInput)
				{
					WindowManager.ActivateWindow();
				}
				if (_controlledSystem.HasMouseInput || _controlledSystem.HasLightgun)
				{
					PlayerController.SetLockedCursor(true, false, true);
				}
				if (_controlledSystem.HasLightgun)
				{
					Analytics.lightGun = true;
				}
				Game game = _controlledSystem.Game;
				Analytics.SendSystem((game != null) ? game.media : null);
			}
		}
	}

	public static bool ControlledHasMouseInput
	{
		get
		{
			GameSystem controlledSystem = ControlledSystem;
			if ((object)controlledSystem == null)
			{
				return false;
			}
			return controlledSystem.HasMouseInput;
		}
	}

	public static bool ControlledHasKeyboardInput
	{
		get
		{
			GameSystem controlledSystem = ControlledSystem;
			if ((object)controlledSystem == null)
			{
				return false;
			}
			return controlledSystem.HasKeyboardInput;
		}
	}

	public static bool ControlledHasLightgunInput
	{
		get
		{
			GameSystem controlledSystem = ControlledSystem;
			if ((object)controlledSystem == null)
			{
				return false;
			}
			return controlledSystem.HasLightgun;
		}
	}

	public static bool ControlledCanReceiveCommand
	{
		get
		{
			GameSystem controlledSystem = ControlledSystem;
			if ((object)controlledSystem != null)
			{
				ScreenController obj = controlledSystem.screenController;
				if ((((object)obj != null) ? new bool?(obj.receivingTexture) : ((bool?)null)) == true)
				{
					return true;
				}
			}
			GameSystem controlledSystem2 = ControlledSystem;
			if ((object)controlledSystem2 == null)
			{
				return false;
			}
			ScreenController obj2 = controlledSystem2.screenController;
			return (((object)obj2 != null) ? new bool?(obj2.HasScreen) : ((bool?)null)) == false;
		}
	}

	public string NetworksystemName
	{
		get
		{
			return systemName;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref systemName))
			{
				string text = systemName;
				SetSyncVar(value, ref systemName, 1uL);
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
				bool flag = isReady;
				SetSyncVar(value, ref isReady, 2uL);
			}
		}
	}

	public int NetworkportIndex
	{
		get
		{
			return portIndex;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref portIndex))
			{
				int num = portIndex;
				SetSyncVar(value, ref portIndex, 4uL);
			}
		}
	}

	public bool NetworkretroarchIsRunning
	{
		get
		{
			return retroarchIsRunning;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref retroarchIsRunning))
			{
				bool flag = retroarchIsRunning;
				SetSyncVar(value, ref retroarchIsRunning, 8uL);
			}
		}
	}

	public string NetworkrandomEventUrl
	{
		get
		{
			return randomEventUrl;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref randomEventUrl))
			{
				string text = randomEventUrl;
				SetSyncVar(value, ref randomEventUrl, 16uL);
			}
		}
	}

	public float NetworkvideoTime
	{
		get
		{
			return videoTime;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref videoTime))
			{
				float num = videoTime;
				SetSyncVar(value, ref videoTime, 32uL);
			}
		}
	}

	public bool NetworkvideoIsPaused
	{
		get
		{
			return videoIsPaused;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref videoIsPaused))
			{
				bool flag = videoIsPaused;
				SetSyncVar(value, ref videoIsPaused, 64uL);
			}
		}
	}

	public uint NetworkgameMediumObjectNetId
	{
		get
		{
			return gameMediumObjectNetId;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref gameMediumObjectNetId))
			{
				uint num = gameMediumObjectNetId;
				SetSyncVar(value, ref gameMediumObjectNetId, 128uL);
			}
		}
	}

	private void Awake()
	{
		sharingName = Guid.NewGuid().ToString().Substring(0, 5);
		retroarch = base.gameObject.AddComponent<Retroarch>();
		retroarch.sharingName = sharingName;
		selectable = GetComponent<Selectable>() ?? GetComponentInChildren<Selectable>();
		longPressControl = new LongPressControl(this);
		SystemState = GetComponent<GameSystemState>() ?? base.gameObject.AddComponent<GameSystemState>();
		SystemState.gameSystem = this;
		embeddedScreenController = GetComponent<ScreenController>();
		if ((bool)embeddedScreenController)
		{
			Screen = base.gameObject;
		}
		Socket[] componentsInChildren = GetComponentsInChildren<Socket>();
		foreach (Socket socket in componentsInChildren)
		{
			if (socket.socketType == Socket.SocketType.Media && socket.isFemale)
			{
				GameSocket = socket;
				socket.gameSystem = this;
			}
		}
		cableSockets = GetComponentsInChildren<CableSocket>();
		CableSocket[] array = cableSockets;
		foreach (CableSocket cableSocket in array)
		{
			if (cableSocket.isSystem && cableSocket.socketType == CableSocket.SocketType.AV)
			{
				avCableSocket = cableSocket;
				break;
			}
		}
	}

	private void Start()
	{
		if (base.isServer)
		{
			if (!string.IsNullOrEmpty(gamePath))
			{
				GameMedium medium = GamesManager.GetMedium(gamePath);
				if ((bool)medium)
				{
					NetworkServer.Spawn(medium.gameObject);
					NetworkPlayer.AttachMediumLocal(base.gameObject, medium.gameObject);
				}
			}
			ManualConnectScreenCable();
			NetworkisReady = true;
		}
		else
		{
			StartCoroutine(SlowUpdate());
		}
		StartCoroutine(LateStart());
	}

	private IEnumerator LateStart()
	{
		if (base.isServer)
		{
			yield break;
		}
		yield return null;
		while (!GamesManager.IsReady || !isReady)
		{
			yield return null;
		}
		if (gameMediumObjectNetId != 0)
		{
			NetworkIdentity value;
			while (!NetworkIdentity.spawned.TryGetValue(gameMediumObjectNetId, out value))
			{
				yield return null;
			}
			gameMediumObject = value.gameObject;
			GameMedium medium = gameMediumObject.GetComponent<GameMedium>();
			while (string.IsNullOrEmpty(medium.game.path))
			{
				yield return null;
			}
			NetworkPlayer.AttachMediumLocal(base.gameObject, gameMediumObject);
		}
		foreach (KeyValuePair<int, uint> socketConnection in socketConnections)
		{
			if (cableSockets == null || socketConnection.Key > cableSockets.Length - 1)
			{
				continue;
			}
			NetworkIdentity value2;
			while (!NetworkIdentity.spawned.TryGetValue(socketConnection.Value, out value2))
			{
				yield return null;
			}
			CableSocket cableSocket = cableSockets[socketConnection.Key];
			if (!cableSocket.plug.HasCable && value2.gameObject != null)
			{
				CableSocket[] componentsInChildren = value2.gameObject.GetComponentsInChildren<CableSocket>();
				cableSocket.ManualConnect((componentsInChildren != null) ? componentsInChildren.FirstOrDefault((CableSocket socket) => !socket.isSystem) : null);
			}
		}
		for (int i = 0; i < 3; i++)
		{
			yield return null;
		}
		if (base.isClientOnly && SystemState.IsOn)
		{
			SystemState.Power(true, true);
		}
	}

	private void Update()
	{
		if (base.isServer && retroarch.HasStoppedAfterTolerance && SystemState.IsOn)
		{
			SystemState.Power(false);
		}
		if (ControlledSystem == this)
		{
			Button button = Button.DisengageSystem;
			if (((Settings.AltPsDetach == 1 || Settings.AltPsDetach == 3) && Game.media == "PlayStation") || ((Settings.AltPsDetach == 2 || Settings.AltPsDetach == 3) && (Game.media == "PlayStation 2 (CD)" || Game.media == "PlayStation 2 (DVD)")))
			{
				button = Button.DisengageSystemAlt;
			}
			if (InputManager.GetButtonDown(button))
			{
				EmptyControlledSystem();
			}
		}
		GameObject gameObject = SelectableManager.SelectedObject ?? ObjectGrabber.carriedObject;
		if (ControlledSystem == null && ((gameObject == base.gameObject && (embeddedScreenController == null || embeddedScreenController.connectedGameSystem == null)) || (gameObject == gameMediumObject && gameMediumObject != null) || (gameObject == Screen && Screen != null)))
		{
			if (longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.Begin))
			{
				if (retroarch.isRunning)
				{
					longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.StartTimer);
				}
				else if ((bool)Screen)
				{
					SystemState.Power(true, SystemState.IsOn);
				}
			}
			if (longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.Triggered))
			{
				SystemState.Power(false);
			}
			if (longPressControl.GetLongPress(Button.EngageSystem, LongPressMode.Canceled) && retroarch.isRunning && (bool)Screen)
			{
				if (SelectableManager.SelectedObject == Screen || ObjectGrabber.carriedObject == Screen)
				{
					if (!screenController.tvOn)
					{
						screenController.TVToggle(true);
					}
					else
					{
						ControlledSystem = this;
					}
				}
				else
				{
					ControlledSystem = this;
				}
			}
		}
		if (PlayerController.ToggleTVPressed && ControlledSystem == null && (selectable.Selected || ObjectGrabber.carriedObject == base.gameObject || (gameMediumObject != null && SelectableManager.SelectedObject == gameMediumObject)))
		{
			SystemState.ToggleOpen();
		}
		if (NetworkServer.active && retroarchIsRunning != ((bool)retroarch && retroarch.isRunning))
		{
			NetworkretroarchIsRunning = (bool)retroarch && retroarch.isRunning;
			if (!retroarchIsRunning)
			{
				RandomEvent(true);
			}
		}
		if (isFFmpegMedia && retroarch.isRunning)
		{
			if (ControlledSystem == this && string.IsNullOrEmpty(randomEventUrl))
			{
				if (InputManager.GetButtonDown(Button.EngageSystem) || InputManager.GetButtonDown(Button.ActionLeft) || InputManager.GetButtonDown(Button.ActionRight))
				{
					string cmd = "VIDEO PAUSE " + (videoIsPaused ? "0" : "1");
					if (base.isServer)
					{
						RpcSendVideoCommand(cmd);
					}
					else if (base.isClientOnly)
					{
						retroarch.SendCommand(cmd);
					}
					CmdSendVideoCommand(cmd);
				}
				if (InputManager.GetButtonDown(Button.LLeft))
				{
					CmdSendVideoCommand("VIDEO SEEK_FRAMES -10");
				}
				else if (InputManager.GetButtonDown(Button.LRight))
				{
					CmdSendVideoCommand("VIDEO SEEK_FRAMES 10");
				}
				else if (InputManager.GetButtonDown(Button.LUp))
				{
					CmdSendVideoCommand("VIDEO SEEK_FRAMES 60");
				}
				else if (InputManager.GetButtonDown(Button.LDown))
				{
					CmdSendVideoCommand("VIDEO SEEK_FRAMES -60");
				}
			}
			if (Time.realtimeSinceStartup - lastVideoCheckTime > 0.3f)
			{
				float num = (float)retroarch.videoTime * 0.001f;
				if (base.isServer)
				{
					NetworkvideoIsPaused = videoTime == num && videoTime > 0f;
					NetworkvideoTime = num;
				}
				else if (base.isClientOnly)
				{
					if (videoIsPaused != (lastVideoRetroarchTime == num))
					{
						retroarch.SendCommand("VIDEO PAUSE " + (videoIsPaused ? "1" : "0"));
					}
					if (lastVideoCheckTime < 0f)
					{
						lastVideoResyncTime = Time.realtimeSinceStartup;
					}
					if (lastVideoRetroarchTime == num)
					{
						syncVideoLoadingTime = Time.realtimeSinceStartup - lastVideoResyncTime + 0.2f;
					}
					float num2 = Time.realtimeSinceStartup - lastVideoResyncTime;
					if (Mathf.Abs(videoTime - num) > Mathf.Min(syncVideoLoadingTime, 2f) && num2 > 3f && num2 > syncVideoLoadingTime + 0.3f && lastVideoRetroarchTime != num)
					{
						retroarch.SendCommand("VIDEO SEEK " + (videoTime + syncVideoLoadingTime));
						lastVideoResyncTime = Time.realtimeSinceStartup;
					}
					lastVideoRetroarchTime = num;
				}
				lastVideoCheckTime = Time.realtimeSinceStartup;
			}
		}
		else if (lastVideoCheckTime > 0f)
		{
			lastVideoCheckTime = -1f;
			NetworkvideoTime = 0f;
		}
		if (embeddedScreenController != null && embeddedScreenController.connectedGameSystem == null && Screen == null)
		{
			CableSocket[] componentsInChildren = GetComponentsInChildren<CableSocket>();
			if (componentsInChildren != null)
			{
				CableSocket cableSocket = componentsInChildren.FirstOrDefault((CableSocket socket) => socket.socketType == CableSocket.SocketType.AV && !socket.isSystem && socket.plug.HasCable);
				if ((object)cableSocket != null)
				{
					cableSocket.plug.ManualDisconnect();
				}
			}
			Screen = base.gameObject;
		}
		if (base.isServer && IsUsingEmbeddedScreen && embeddedScreenController.tvOn != SystemState.IsOn)
		{
			embeddedScreenController.TVToggle(SystemState.IsOn);
		}
	}

	private IEnumerator SlowUpdate()
	{
		while (true)
		{
			if (isFFmpegMedia && retroarch.isRunning != retroarchIsRunning)
			{
				float startTime = Time.realtimeSinceStartup;
				while (retroarch.isRunning != retroarchIsRunning && Time.realtimeSinceStartup - startTime < 1f)
				{
					yield return null;
				}
				if (retroarch.isRunning != retroarchIsRunning)
				{
					if (retroarchIsRunning)
					{
						retroarch.OpenInternal(false);
					}
					else
					{
						retroarch.Close();
					}
				}
			}
			yield return slowUpdateWait;
		}
	}

	public bool Power(bool on)
	{
		bool flag = false;
		if (!on)
		{
			EmptyControlledSystem();
			retroarch.Close();
			flag = true;
		}
		else if (retroarch.HasGame)
		{
			retroarch.Open();
			flag = true;
		}
		if ((on & flag) && screenController != null && screenController.tvOn != base.enabled && !IsUsingEmbeddedScreen && !base.isClientOnly)
		{
			screenController.TVToggle(true);
		}
		return flag;
	}

	public void ResetSystem()
	{
		retroarch.SendReset();
	}

	public void EmptyControlledSystem()
	{
		if (ControlledSystem == this)
		{
			ControlledSystem = null;
		}
	}

	public void OnLostRetroarch()
	{
		if (base.isServer && SystemState.IsOn)
		{
			SystemState.Power(false);
		}
	}

	private void DrawCable()
	{
		if (Screen != null && Screen != base.gameObject)
		{
			Debug.DrawLine(Screen.transform.position, base.transform.position, Color.magenta);
		}
	}

	private void ConnectScreen()
	{
		if (_previousScreen != Screen)
		{
			if ((bool)_previousScreen)
			{
				screenController.connectedGameSystem = null;
				screenController.retroarch = null;
				screenController.SharingName = "EmuVR dummy";
				screenController.EnableOffTexture();
			}
			EmptyControlledSystem();
			_previousScreen = Screen;
		}
		if ((bool)Screen)
		{
			screenController = Screen.GetComponent<ScreenController>();
			if ((bool)screenController && !string.IsNullOrEmpty(sharingName))
			{
				screenController.SharingName = "EmuVR " + sharingName;
				screenController.retroarch = retroarch;
			}
			Retroarch obj = retroarch;
			if ((object)obj != null && obj.isRunning && !screenController.tvOn)
			{
				screenController.TVToggle(true);
			}
			screenController.connectedGameSystem = this;
		}
		else
		{
			if ((bool)screenController)
			{
				screenController.retroarch = null;
			}
			screenController = null;
			if ((bool)retroarch && retroarch.isRunning)
			{
				retroarch.SendCommand("PAN 0 0 0 0", true, true);
			}
			StopCoroutine("DelayedStopSystem");
			StartCoroutine("DelayedStopSystem");
		}
	}

	public void ResetPanning()
	{
		ScreenController obj = screenController;
		if ((object)obj != null)
		{
			obj.ResetPanning();
		}
	}

	private IEnumerator DelayedStopSystem()
	{
		yield return emptyScreenShutdownWait;
		if (Screen == null && (bool)retroarch && retroarch.isRunning)
		{
			SystemState.Power(false);
		}
	}

	private void ManualConnectScreenCable()
	{
		if (Screen != null && Screen != base.gameObject && avCableSocket != null && !avCableSocket.plug.HasCable)
		{
			CableSocket cableSocket = avCableSocket;
			CableSocket[] componentsInChildren = Screen.GetComponentsInChildren<CableSocket>();
			cableSocket.ManualConnect((componentsInChildren != null) ? componentsInChildren.FirstOrDefault((CableSocket socket) => socket.socketType == CableSocket.SocketType.AV && !socket.isSystem) : null);
		}
	}

	public void SyncSocket(CableSocket socket, bool connected)
	{
		GameObject connectedObject = socket.ConnectedObject;
		int num = cableSockets.IndexOf(socket);
		if (num > -1 && (bool)connectedObject)
		{
			NetworkIdentity component;
			uint num2 = (connectedObject.GetComponent<NetworkIdentity>(out component) ? component.netId : 0u);
			if ((num2 != 0) & connected)
			{
				socketConnections[num] = num2;
			}
			else
			{
				socketConnections.Remove(num);
			}
		}
	}

	public void SetStartingGame(string path)
	{
		gamePath = path;
	}

	public void GetAvailablePort()
	{
		if (portIndex >= 0)
		{
			ReleasePort();
		}
		for (int i = 0; i < portSlots.Length; i++)
		{
			if (!portSlots[i])
			{
				portSlots[i] = true;
				NetworkportIndex = i;
				break;
			}
		}
	}

	public void ReleasePort()
	{
		if (base.isServer && portIndex >= 0)
		{
			portSlots[portIndex] = false;
			NetworkportIndex = -1;
		}
	}

	private void RandomEvent(bool reset = false)
	{
		if (!base.isServer)
		{
			return;
		}
		if ((Game == null) | reset)
		{
			NetworkrandomEventUrl = null;
		}
		else
		{
			if (Settings.RandomEvents < 2 || Settings.RandomGameChance < UnityEngine.Random.Range(1E-07f, 1f))
			{
				return;
			}
			if (Game.path.EndsWithIgnoreCase(".mp4") || Game.path.EndsWithIgnoreCase(".mkv"))
			{
				float num = UnityEngine.Random.Range(0f, 1f);
				if (num <= 0.2f)
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/sp1.mp4";
				}
				else if (num <= 0.4f)
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/sp2.mp4";
				}
				else if (num <= 0.6f)
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/sp3.mp4";
				}
				else if (num <= 0.85f)
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/r1.mp4";
				}
				else
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/r2.mp4";
				}
			}
			else if (Game.media == "PlayStation")
			{
				if (UnityEngine.Random.Range(0, 2) == 0)
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/p1.mp4";
				}
				else
				{
					NetworkrandomEventUrl = "https://download.emuvr.net/ee/p2.mp4";
				}
			}
		}
	}

	private void OnApplicationFocus(bool focus)
	{
		if (ControlledHasMouseInput || ControlledHasKeyboardInput)
		{
			ControlledSystem = null;
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdSendVideoCommand(string cmd)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(cmd);
		SendCommandInternal(typeof(GameSystem), "CmdSendVideoCommand", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc(excludeOwner = true)]
	private void RpcSendVideoCommand(string cmd)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(cmd);
		SendRPCInternal(typeof(GameSystem), "RpcSendVideoCommand", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public GameSystem()
	{
		InitSyncObject(socketConnections);
	}

	static GameSystem()
	{
		portSlots = new bool[100];
		RemoteCallHelper.RegisterCommandDelegate(typeof(GameSystem), "CmdSendVideoCommand", InvokeCmdCmdSendVideoCommand, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(GameSystem), "RpcSendVideoCommand", InvokeRpcRpcSendVideoCommand);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdSendVideoCommand(string cmd)
	{
		retroarch.SendCommand(cmd);
	}

	protected static void InvokeCmdCmdSendVideoCommand(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSendVideoCommand called on client.");
		}
		else
		{
			((GameSystem)obj).CallCmdSendVideoCommand(reader.ReadString());
		}
	}

	private void CallRpcSendVideoCommand(string cmd)
	{
		retroarch.SendCommand(cmd);
	}

	protected static void InvokeRpcRpcSendVideoCommand(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSendVideoCommand called on server.");
		}
		else
		{
			((GameSystem)obj).CallRpcSendVideoCommand(reader.ReadString());
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteString(systemName);
			writer.WriteBoolean(isReady);
			writer.WritePackedInt32(portIndex);
			writer.WriteBoolean(retroarchIsRunning);
			writer.WriteString(randomEventUrl);
			writer.WriteSingle(videoTime);
			writer.WriteBoolean(videoIsPaused);
			writer.WritePackedUInt32(gameMediumObjectNetId);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteString(systemName);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteBoolean(isReady);
			result = true;
		}
		if ((base.syncVarDirtyBits & 4L) != 0L)
		{
			writer.WritePackedInt32(portIndex);
			result = true;
		}
		if ((base.syncVarDirtyBits & 8L) != 0L)
		{
			writer.WriteBoolean(retroarchIsRunning);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x10L) != 0L)
		{
			writer.WriteString(randomEventUrl);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x20L) != 0L)
		{
			writer.WriteSingle(videoTime);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x40L) != 0L)
		{
			writer.WriteBoolean(videoIsPaused);
			result = true;
		}
		if ((base.syncVarDirtyBits & 0x80L) != 0L)
		{
			writer.WritePackedUInt32(gameMediumObjectNetId);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			string text = systemName;
			NetworksystemName = reader.ReadString();
			bool flag = isReady;
			NetworkisReady = reader.ReadBoolean();
			int num = portIndex;
			NetworkportIndex = reader.ReadPackedInt32();
			bool flag2 = retroarchIsRunning;
			NetworkretroarchIsRunning = reader.ReadBoolean();
			string text2 = randomEventUrl;
			NetworkrandomEventUrl = reader.ReadString();
			float num2 = videoTime;
			NetworkvideoTime = reader.ReadSingle();
			bool flag3 = videoIsPaused;
			NetworkvideoIsPaused = reader.ReadBoolean();
			uint num3 = gameMediumObjectNetId;
			NetworkgameMediumObjectNetId = reader.ReadPackedUInt32();
			return;
		}
		long num4 = (long)reader.ReadPackedUInt64();
		if ((num4 & 1L) != 0L)
		{
			string text3 = systemName;
			NetworksystemName = reader.ReadString();
		}
		if ((num4 & 2L) != 0L)
		{
			bool flag4 = isReady;
			NetworkisReady = reader.ReadBoolean();
		}
		if ((num4 & 4L) != 0L)
		{
			int num5 = portIndex;
			NetworkportIndex = reader.ReadPackedInt32();
		}
		if ((num4 & 8L) != 0L)
		{
			bool flag5 = retroarchIsRunning;
			NetworkretroarchIsRunning = reader.ReadBoolean();
		}
		if ((num4 & 0x10L) != 0L)
		{
			string text4 = randomEventUrl;
			NetworkrandomEventUrl = reader.ReadString();
		}
		if ((num4 & 0x20L) != 0L)
		{
			float num6 = videoTime;
			NetworkvideoTime = reader.ReadSingle();
		}
		if ((num4 & 0x40L) != 0L)
		{
			bool flag6 = videoIsPaused;
			NetworkvideoIsPaused = reader.ReadBoolean();
		}
		if ((num4 & 0x80L) != 0L)
		{
			uint num7 = gameMediumObjectNetId;
			NetworkgameMediumObjectNetId = reader.ReadPackedUInt32();
		}
	}
}
