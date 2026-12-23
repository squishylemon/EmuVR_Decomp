using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.NetworkInformation;
using System.Net.Sockets;
using System.Numerics;
using System.Text.RegularExpressions;
using System.Threading;
using Dissonance;
using Dissonance.Audio.Capture;
using Dissonance.Config;
using Dissonance.Integrations.MirrorIgnorance;
using Mirror;
using Mirror.LiteNetLib4Mirror;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Networking;
using UnityEngine.UI;

public class NetplayMenu : MonoBehaviour
{
	private const string CODE_ELEMENTS = "AEIOUBCDFGLMPSTY";

	private const string CODE_ELEMENTS_V6 = "E6FKAMUSO2BGYN1LIR3HDP45CWZ7QVJTX089";

	public static NetplayMenu Instance;

	public static bool IsFocusingInputField = false;

	public static string roomAddress;

	public static string ipAddress;

	public static bool isExternal;

	private static string logFilePath;

	private static KeyCode[] keyCodes;

	private static Dictionary<Button, Text> buttonTextList = new Dictionary<Button, Text>();

	[SerializeField]
	private InputField nickname;

	[SerializeField]
	private Dropdown showPlayerNames;

	[SerializeField]
	private Slider color;

	[SerializeField]
	private Button resetColor;

	[SerializeField]
	private Image colorHandle;

	[SerializeField]
	private Button host;

	[SerializeField]
	private Text hostAddressLabel;

	[SerializeField]
	private Text hostAddress;

	[SerializeField]
	private Button copyHostAddress;

	[SerializeField]
	private InputField hostPassword;

	[SerializeField]
	private Button connect;

	[SerializeField]
	private InputField connectAddress;

	[SerializeField]
	private Button pasteConnectAddress;

	[SerializeField]
	private InputField connectPassword;

	[SerializeField]
	private Text status;

	[SerializeField]
	private Text playerCount;

	[SerializeField]
	private GameObject lobbyPlayerPrefab;

	[SerializeField]
	private Transform playersContainer;

	[SerializeField]
	private GameObject bannedLobbyPlayerPrefab;

	[SerializeField]
	private Transform bansContainer;

	[SerializeField]
	private Button bansButton;

	[SerializeField]
	private Transform logPanel;

	[SerializeField]
	private ScrollRect logScrollRect;

	[SerializeField]
	private Text logText;

	[SerializeField]
	private Transform quickVoiceSettings;

	[SerializeField]
	private Transform voiceSettingsPanel;

	[SerializeField]
	private Transform voiceDisabledPanel;

	[SerializeField]
	private Toggle quickEnableVoice;

	[SerializeField]
	private Toggle quickMute;

	[SerializeField]
	private Toggle enableVoice;

	[SerializeField]
	private Toggle mute;

	[SerializeField]
	private Dropdown inputDevice;

	[SerializeField]
	private Dropdown voiceSensibility;

	[SerializeField]
	private Slider micVolume;

	[SerializeField]
	private Text micVolumeText;

	[SerializeField]
	private Slider voiceVolume;

	[SerializeField]
	private Text voiceVolumeText;

	[SerializeField]
	private Slider micAmplitude;

	[SerializeField]
	private Slider ducking;

	[SerializeField]
	private Text duckingText;

	[SerializeField]
	private Slider falloff;

	[SerializeField]
	private Text falloffText;

	private Text hostText;

	private Text connectText;

	private static List<string> nullMicNames = new List<string> { "null", "(null)", "default", "(default)", "none default", "none (default)", "(use system default)", "none", "(none)" };

	private void Awake()
	{
		Instance = this;
		logFilePath = Path.GetFullPath("Retroarch/temp_cache/" + DateTime.Now.ToString("yyyy-MM-dd") + "_netplay.log");
		keyCodes = (KeyCode[])Enum.GetValues(typeof(KeyCode));
		nickname.text = Settings.PlayerName;
		nickname.onEndEdit.AddListener(OnNicknameChanged);
		showPlayerNames.value = Settings.ShowPlayerNames;
		showPlayerNames.onValueChanged.AddListener(OnShowPlayerNamesChanged);
		color.onValueChanged.AddListener(OnColorChanged);
		OnColorChanged(Settings.PlayerHue);
		resetColor.onClick.AddListener(OnClickResetColor);
		host.onClick.AddListener(OnClickHost);
		copyHostAddress.onClick.AddListener(OnCopyHostAddress);
		hostPassword.onEndEdit.AddListener(OnHostPasswordChanged);
		hostPassword.text = Settings.HostPassword ?? "";
		NetworkManager.Password = hostPassword.text.ToLower();
		connect.onClick.AddListener(OnClickConnect);
		connectAddress.text = Settings.LastAddress;
		pasteConnectAddress.onClick.AddListener(OnClickPasteConnectAddress);
		hostText = host.GetComponentInChildren<Text>();
		connectText = connect.GetComponentInChildren<Text>();
		logText.text = string.Empty;
		quickEnableVoice.onValueChanged.AddListener(delegate
		{
			OnEnableVoiceChanged(quickEnableVoice);
		});
		quickMute.onValueChanged.AddListener(delegate
		{
			OnMutedChanged(quickMute);
		});
		enableVoice.onValueChanged.AddListener(delegate
		{
			OnEnableVoiceChanged(enableVoice);
		});
		mute.onValueChanged.AddListener(delegate
		{
			OnMutedChanged(mute);
		});
		inputDevice.onValueChanged.AddListener(delegate
		{
			OnInputDeviceChanged();
		});
		RefreshMicrophoneDevices();
		voiceSensibility.value = Settings.VoiceSensitivity;
		voiceSensibility.onValueChanged.AddListener(delegate
		{
			OnVoiceSensibilityChanged();
		});
		OnVoiceSensibilityChanged();
		micVolume.onValueChanged.AddListener(delegate
		{
			OnMicVolumeChanged();
		});
		voiceVolume.onValueChanged.AddListener(delegate
		{
			OnVoiceVolumeChanged();
		});
		voiceVolume.gameObject.AddComponent<DragEventHandler>().onDragEnded.AddListener(() =>
		{
			OnDelayedVoiceVolumeChanged();
		});
		ducking.onValueChanged.AddListener(delegate
		{
			OnDuckingChanged();
		});
		falloff.onValueChanged.AddListener(delegate
		{
			OnFalloffChanged();
		});
		ducking.value = Settings.Ducking;
		falloff.value = Settings.VoiceFalloff;
		CoroutineManager.Start(LoadExternalIP());
	}

	private void OnEnable()
	{
		Canvas.ForceUpdateCanvases();
		Instance.logScrollRect.verticalNormalizedPosition = 0f;
		PopulateBansList();
		RefreshMicrophoneDevices();
	}

	private void Update()
	{
		if (NetworkServer.active)
		{
			SetText(hostText, NetworkManager.Listening ? "Stop Hosting" : "Host");
			SetText(connect, "Connect");
			SetText(status, NetworkManager.Listening ? "Hosting" : "Offline");
		}
		else if (NetworkClient.active && !NetworkClient.isLocalClient)
		{
			SetText(hostText, "Host");
			SetText(connect, NetworkClient.isConnected ? "Disconnect" : "Cancel Connection Attempt");
			if (Time.frameCount % 30 == 0 || status.text == "Offline")
			{
				SetText(status, NetworkClient.isConnected ? ("Connected to " + NetworkManager.ServerName) : ("Connecting to " + connectAddress.text.DefaultIfEmpty("localhost")));
			}
		}
		else
		{
			SetText(hostText, "Host");
			SetText(connect, "Connect");
			SetText(status, "Offline");
		}
		bool flag = NetworkServer.active || !NetworkClient.active || NetworkClient.isLocalClient;
		if (host.interactable != flag)
		{
			host.interactable = flag;
			hostAddressLabel.color = hostAddressLabel.color.ChangeAlpha(flag ? 1f : 0.35f);
			hostAddress.color = hostAddress.color.ChangeAlpha(flag ? 1f : 0.35f);
			SettingsMenu.SetInteractable(copyHostAddress, flag);
			SettingsMenu.SetInteractable(hostPassword, flag);
		}
		if (connect.interactable == NetworkManager.Listening)
		{
			connect.interactable = !NetworkManager.Listening;
		}
		if (pasteConnectAddress.interactable != (!NetworkManager.Listening && NetworkClient.isConnected))
		{
			pasteConnectAddress.interactable = !NetworkManager.Listening && NetworkClient.isConnected;
		}
		bool flag2 = !NetworkManager.Listening && NetworkClient.isLocalClient;
		if (connectAddress.interactable != flag2)
		{
			SettingsMenu.SetInteractable(connectAddress, flag2);
			SettingsMenu.SetInteractable(connectPassword, flag2);
		}
		SetText(pasteConnectAddress, (NetworkClient.isLocalClient || !NetworkClient.isConnected) ? "Paste" : "Copy");
		if (NetworkManager.Listening || (NetworkClient.isConnected && !NetworkClient.isLocalClient && SessionPlayer.PlayersCount > 0))
		{
			if (Time.frameCount % 30 == 0 || string.IsNullOrEmpty(playerCount.text))
			{
				SetText(playerCount, string.Format("{0} player{1}", SessionPlayer.PlayersCount, (SessionPlayer.PlayersCount > 1) ? "s" : ""));
			}
		}
		else
		{
			SetText(playerCount, string.Empty);
		}
		if (playersContainer.gameObject.activeSelf == string.IsNullOrEmpty(playerCount.text))
		{
			playersContainer.gameObject.SetActive(!string.IsNullOrEmpty(playerCount.text));
		}
		if (LobbyPlayer.LobbyPlayers.Count < SessionPlayer.PlayersCount)
		{
			foreach (SessionPlayer player in SessionPlayer.Players.Values)
			{
				if ((!NetworkManager.ServerIsHeadless || player.playerIndex != 0) && !LobbyPlayer.LobbyPlayers.Exists((LobbyPlayer p) => p.sessionPlayer == player))
				{
					LobbyPlayer component = UnityEngine.Object.Instantiate(lobbyPlayerPrefab, playersContainer).GetComponent<LobbyPlayer>();
					component.sessionPlayer = player;
					component.gameObject.SetActive(true);
					LobbyPlayer.LobbyPlayers.Add(component);
				}
			}
			foreach (LobbyPlayer item in LobbyPlayer.LobbyPlayers.OrderBy((LobbyPlayer p) => p.sessionPlayer.playerIndex))
			{
				item.transform.SetAsLastSibling();
			}
		}
		IsFocusingInputField = nickname.isFocused || hostPassword.isFocused || connectAddress.isFocused || connectPassword.isFocused;
		if (IsFocusingInputField && Input.anyKeyDown)
		{
			ProcessInputField();
		}
		if (voiceSettingsPanel.gameObject.activeInHierarchy)
		{
			enableVoice.isOn = VoiceManager.IsVoiceEnabled;
			mute.isOn = VoiceManager.IsMuted;
			micVolume.value = VoiceManager.MicVolume;
			voiceVolume.value = VoiceManager.VoiceVolume;
			MirrorIgnorancePlayer instance = MirrorIgnorancePlayer.Instance;
			float? obj;
			if ((object)instance == null)
			{
				obj = null;
			}
			else
			{
				VoicePlayerState voiceState = instance.VoiceState;
				obj = ((voiceState != null) ? new float?(voiceState.Amplitude) : ((float?)null));
			}
			float num = obj ?? 0f;
			if (num > 0f)
			{
				num = Mathf.Clamp01(Mathf.Sqrt(num * 4f));
				if (num < 0.2f)
				{
					num = 0f;
				}
			}
			if (micAmplitude.value < num)
			{
				micAmplitude.value = num;
			}
			else if (micAmplitude.value > 0f)
			{
				micAmplitude.value = Mathf.MoveTowards(micAmplitude.value, num, Time.deltaTime);
			}
		}
		else
		{
			quickEnableVoice.isOn = VoiceManager.IsVoiceEnabled;
			quickMute.isOn = VoiceManager.IsMuted;
			if (micAmplitude.value > 0f)
			{
				micAmplitude.value = 0f;
			}
		}
	}

	private void OnDisable()
	{
		IsFocusingInputField = false;
		bansButton.gameObject.SetActive(false);
	}

	private void OnNicknameChanged(string text)
	{
		text = text.Trim();
		nickname.text = text;
		Settings.PlayerName = text;
		SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
		if (localPlayer != null)
		{
			localPlayer.SetState(NetworkServer.active, false, -1f, -1, text);
		}
		if (NetworkServer.active && !NetworkManager.ServerIsHeadless)
		{
			SessionPlayer localPlayer2 = SessionPlayer.LocalPlayer;
			if (localPlayer2 != null && localPlayer2.playerIndex == 0)
			{
				NetworkManager.ServerName = text.DefaultIfEmpty("Player 1") + "'s Room";
			}
		}
	}

	private void OnShowPlayerNamesChanged(int showPlayerNames)
	{
		Settings.ShowPlayerNames = showPlayerNames;
	}

	private void OnColorChanged(float hue)
	{
		if (hue >= 0f)
		{
			color.value = hue;
		}
		colorHandle.enabled = hue >= 0f;
		colorHandle.color = Color.HSVToRGB(hue, 0.75f, 0.75f);
		Settings.PlayerHue = hue;
		PlayerVRSetup.PlayerHue = hue;
		if ((bool)NetworkPlayer.Instance)
		{
			NetworkPlayer.Instance.CmdSetPlayerHue(hue, NetworkServer.active);
		}
	}

	private void OnClickResetColor()
	{
		OnColorChanged(-1f);
	}

	private void OnClickHost()
	{
		NetworkManager.Password = hostPassword.text.ToLower();
		if (NetworkManager.Listening)
		{
			NetworkManager.StopListen();
		}
		else
		{
			NetworkManager.StartListen();
		}
	}

	private void OnCopyHostAddress()
	{
		GUIUtility.systemCopyBuffer = hostAddress.text;
		NetworkLog("Address copied to your clipboard: " + hostAddress.text);
	}

	private void OnHostPasswordChanged(string text)
	{
		NetworkManager.Password = text.ToLower();
		Settings.HostPassword = text;
	}

	private void OnClickConnect()
	{
		if (NetworkManager.Listening)
		{
			return;
		}
		if (NetworkClient.active && !NetworkClient.isLocalClient)
		{
			if (NetworkClient.isConnected)
			{
				NetworkLog(NetworkPlayer.Instance ? "You left the server." : "You've disconnected.");
			}
			else
			{
				NetworkLog("Connection Attempt Cancelled.");
			}
			NetworkManager.Instance.StopClient();
			PropManager.ReloadLocalProps();
		}
		else
		{
			StopCoroutine("ConnectCoroutine");
			StartCoroutine("ConnectCoroutine");
		}
	}

	private IEnumerator ConnectCoroutine()
	{
		string text = connectAddress.text.Replace(" ", "").Trim();
		string[] array = (text.Contains(":::") ? text.Split(new string[1] { ":::" }, StringSplitOptions.None) : ((text.Count((char x) => x == ':') != 1) ? new string[1] { text } : text.Split(':')));
		string address = CodeToIpv6(CodeToIp(array[0]));
		ushort port = (ushort)((array.Length != 2) ? 4700u : ((uint)Settings.ParseInt(array[1], 4700, 1025, 65534)));
		bool dnsIsValid = true;
		bool dnsValidationIsDone = false;
		new Thread(() =>
		{
			try
			{
				Dns.GetHostAddresses(address);
				dnsValidationIsDone = true;
			}
			catch (Exception)
			{
				dnsIsValid = false;
				dnsValidationIsDone = true;
			}
		}).Start();
		while (!dnsValidationIsDone)
		{
			yield return null;
		}
		if (!dnsIsValid)
		{
			NetworkLog("Could not resolve address.");
			yield break;
		}
		if (!Application.isEditor)
		{
			Settings.LastAddress = connectAddress.text.Trim();
		}
		NetworkManager.Password = connectPassword.text.ToLower();
		NetworkManager.Instance.networkAddress = address.DefaultIfEmpty("localhost");
		LiteNetLib4MirrorTransport.Singleton.port = port;
		NetworkManager.Instance.TryConnection();
	}

	private void OnClickPasteConnectAddress()
	{
		if (NetworkClient.isLocalClient)
		{
			connectAddress.text = GUIUtility.systemCopyBuffer.Trim();
			return;
		}
		GUIUtility.systemCopyBuffer = connectAddress.text;
		NetworkLog("Current host's address copied to your clipboard: " + connectAddress.text.DefaultIfEmpty("localhost"));
	}

	public void OnHoverCounter(bool hover)
	{
		bansButton.gameObject.SetActive(hover && NetworkServer.active && NetworkManager.GetBannedList().Count > 0);
	}

	public void ToggleBansPanel()
	{
		if (!bansContainer.parent.parent.parent.gameObject.activeSelf)
		{
			bansContainer.parent.parent.parent.gameObject.SetActive(true);
			playerCount.transform.parent.gameObject.SetActive(false);
			playersContainer.parent.parent.parent.gameObject.SetActive(false);
			PopulateBansList();
		}
		else
		{
			bansContainer.parent.parent.parent.gameObject.SetActive(false);
			playerCount.transform.parent.gameObject.SetActive(true);
			playersContainer.parent.parent.parent.gameObject.SetActive(true);
		}
	}

	public static void PopulateBansList()
	{
		if (!Instance.bansContainer.parent.parent.parent.gameObject.activeSelf)
		{
			return;
		}
		for (int num = Instance.bansContainer.childCount - 1; num >= 1; num--)
		{
			UnityEngine.Object.Destroy(Instance.bansContainer.GetChild(num).gameObject);
		}
		List<Text> list = new List<Text>();
		foreach (string[] banned in NetworkManager.GetBannedList())
		{
			GameObject obj = UnityEngine.Object.Instantiate(Instance.bannedLobbyPlayerPrefab, Instance.bansContainer);
			obj.GetComponentsInChildren(true, list);
			list[0].text = banned[0];
			list[1].text = banned[1];
			list[2].text = banned[2];
			list[3].text = banned[3];
			obj.GetComponentInChildren<Button>().onClick.AddListener(() =>
			{
				NetworkManager.UnbanPlayer(banned[0], banned[2], banned[3]);
			});
		}
	}

	public static void NetworkLog(string text)
	{
		if ((bool)Instance)
		{
			if (text.Contains(" has joined ") || text.Contains(" have joined "))
			{
				DoorAudio.Play(DoorAudio.Sound.Joined);
			}
			else if (text.Contains(" connecting...") || text.Contains(" connecting to "))
			{
				DoorAudio.Play(DoorAudio.Sound.Joining);
			}
			else if (text.Contains(" left.") || text.Contains("You left "))
			{
				DoorAudio.Play(DoorAudio.Sound.Left);
			}
			else if (text.Contains(" disconnected."))
			{
				DoorAudio.Play(DoorAudio.Sound.Aborted);
			}
			string text2 = DateTime.Now.ToString("[HH:mm:ss]  ");
			Instance.logText.text = Instance.logText.text + ((!string.IsNullOrEmpty(Instance.logText.text)) ? "<size=4>\n\n</size>" : "") + "<color=#22BB22>" + text2 + "</color>" + text;
			Canvas.ForceUpdateCanvases();
			Instance.logScrollRect.verticalNormalizedPosition = 0f;
			try
			{
				File.AppendAllText(logFilePath, text2 + text.Replace("\n", " ") + "\r\n");
			}
			catch (Exception)
			{
				Debug.Log("Could not write netplay_log.txt");
			}
			if (GameManager.isHeadless)
			{
				HeadlessManager.Log(text2 + text);
			}
		}
	}

	private IEnumerator LoadExternalIP()
	{
		ipAddress = string.Empty;
		isExternal = false;
		for (int i = 0; i < 20; i++)
		{
			using (UnityWebRequest www = UnityWebRequest.Get(Settings.IPv6Host ? "https://api64.ipify.org" : "https://api.ipify.org/"))
			{
				www.SendWebRequest();
				while (!www.isDone)
				{
					yield return null;
				}
				if (!www.isNetworkError && (ValidateIP(www.downloadHandler.text) || ValidateIPv6(www.downloadHandler.text)))
				{
					ipAddress = www.downloadHandler.text;
				}
			}
			if (!string.IsNullOrWhiteSpace(ipAddress))
			{
				isExternal = true;
				break;
			}
		}
		if (ipAddress.Contains(":"))
		{
			NetworkInterface[] allNetworkInterfaces = NetworkInterface.GetAllNetworkInterfaces();
			foreach (NetworkInterface networkInterface in allNetworkInterfaces)
			{
				if (networkInterface.OperationalStatus != OperationalStatus.Up)
				{
					continue;
				}
				string value = null;
				foreach (UnicastIPAddressInformation unicastAddress in networkInterface.GetIPProperties().UnicastAddresses)
				{
					string text = unicastAddress.Address.ToString();
					if (text == ipAddress && !string.IsNullOrEmpty(value))
					{
						ipAddress = value;
						break;
					}
					value = text;
				}
			}
		}
		if (string.IsNullOrWhiteSpace(ipAddress))
		{
			IPAddress[] addressList = Dns.GetHostEntry(Dns.GetHostName()).AddressList;
			foreach (IPAddress iPAddress in addressList)
			{
				if (iPAddress.AddressFamily == AddressFamily.InterNetwork)
				{
					ipAddress = iPAddress.ToString();
					break;
				}
			}
			if (!string.IsNullOrWhiteSpace(ipAddress))
			{
				if (ipAddress != "127.0.0.1" && !ipAddress.EqualsIgnoreCase("localhost"))
				{
					NetworkLog("Could not detect external IP address. Check your internet connection. Displaying local network IP.");
				}
				else
				{
					NetworkLog("Could not detect external or local network IP address. Check your network connection.");
				}
			}
		}
		if (string.IsNullOrWhiteSpace(ipAddress))
		{
			ipAddress = "[Error]";
			NetworkLog("Could not detect external or local network IP address. Check your network connection.");
		}
		string text2 = ((!isExternal) ? ipAddress : (ipAddress.Contains(":") ? Ipv6ToCode(ipAddress) : IpToCode(ipAddress)));
		hostAddress.text = text2 + ((Settings.ServerPort == 4700 || ipAddress == "[Error]") ? "" : ((text2.Contains(":") ? ":::" : ":") + Settings.ServerPort));
		roomAddress = hostAddress.text;
	}

	public static bool ValidateIP(string ip)
	{
		return Regex.IsMatch(ip, "^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$");
	}

	public static bool ValidateIPv6(string ip)
	{
		return Regex.IsMatch(ip, "^(?i)(?<ipv6>(?:[\\da-f]{0,4}:){1,7}(?:(?<ipv4>(?:(?:25[0-5]|2[0-4]\\d|1?\\d\\d?)\\.){3}(?:25[0-5]|2[0-4]\\d|1?\\d\\d?))|[\\da-f]{0,4}))$");
	}

	public static string IpToCode(string ip)
	{
		if (!ValidateIP(ip))
		{
			return ip;
		}
		IPAddress address;
		if (!IPAddress.TryParse(ip, out address))
		{
			return ip;
		}
		long num = (uint)IPAddress.NetworkToHostOrder((int)IPAddress.Parse(ip).Address);
		byte[] array = new byte[8];
		for (int i = 0; i < array.Length; i++)
		{
			array[i] = (byte)((num >> i * 4) % 16);
		}
		char[] array2 = new char[8];
		for (int j = 0; j < array.Length; j++)
		{
			array2[j] = "AEIOUBCDFGLMPSTY"[array[j]];
		}
		return new string(array2);
	}

	public static string Ipv6ToCode(string ip, string region = null)
	{
		if (!ValidateIPv6(ip))
		{
			return ip;
		}
		IPAddress address;
		if (!IPAddress.TryParse(ip, out address) || address.AddressFamily != AddressFamily.InterNetworkV6)
		{
			return ip;
		}
		BigInteger bigInteger = new BigInteger(address.GetAddressBytes().Reverse().ToArray());
		ushort[] array = new ushort[26];
		for (int i = 0; i < array.Length; i++)
		{
			array[i] = (ushort)((bigInteger >> i * 5) % 32);
		}
		char[] array2 = new char[array.Length];
		for (int j = 0; j < array2.Length; j++)
		{
			array2[j] = "E6FKAMUSO2BGYN1LIR3HDP45CWZ7QVJTX089"[array[j]];
		}
		return Regex.Replace(new string(array2), "E{3,}", (Match match) =>
		{
			string text = new string('0', match.Length / 10);
			string text2 = ((match.Length % 10 > 0) ? (match.Length % 10).ToString() : "");
			return "X" + text + text2;
		});
	}

	public static string CodeToIp(string code)
	{
		if (code.Length != 8 || code.ToUpper().IndexOfAny("AEIOUBCDFGLMPSTY".ToCharArray()) == -1)
		{
			return code;
		}
		ulong num = 0uL;
		char[] array = code.ToUpper().ToCharArray();
		for (int i = 0; i < array.Length; i++)
		{
			num |= (ulong)((long)"AEIOUBCDFGLMPSTY".IndexOf(array[i]) << i * 4);
		}
		IPAddress address;
		if (IPAddress.TryParse(num.ToString(), out address))
		{
			return address.ToString();
		}
		return code;
	}

	public static string CodeToIpv6(string code)
	{
		string text = code.ToUpper();
		if (text.IndexOfAny("E6FKAMUSO2BGYN1LIR3HDP45CWZ7QVJTX089".ToCharArray()) == -1)
		{
			return code;
		}
		text = Regex.Replace(text, "X0*\\d", (Match m) =>
		{
			string text2 = m.Value.Substring(1);
			int num2 = text2.TakeWhile((char c) => c == '0').Count();
			int num3 = ((num2 < text2.Length) ? int.Parse(text2.Substring(num2)) : 0);
			return new string('E', num2 * 10 + num3);
		});
		if (text.Length != 26)
		{
			return code;
		}
		BigInteger zero = BigInteger.Zero;
		char[] array = text.ToCharArray();
		for (int num = 0; num < array.Length; num++)
		{
			zero |= new BigInteger("E6FKAMUSO2BGYN1LIR3HDP45CWZ7QVJTX089".IndexOf(array[num])) << num * 5;
		}
		try
		{
			IPAddress iPAddress = new IPAddress(zero.ToByteArray().Reverse().ToArray());
			if (iPAddress.AddressFamily == AddressFamily.InterNetworkV6)
			{
				return iPAddress.ToString();
			}
		}
		catch (Exception)
		{
		}
		return code;
	}

	private void SetText(Text text, string value)
	{
		if (text.text != value)
		{
			text.text = value;
		}
	}

	private void SetText(Button button, string value)
	{
		if (!buttonTextList.ContainsKey(button))
		{
			buttonTextList.Add(button, button.GetComponentInChildren<Text>());
		}
		Text text = buttonTextList[button];
		if (text.text != value)
		{
			text.text = value;
		}
	}

	private void ProcessInputField()
	{
		for (int i = 0; i < 300; i++)
		{
			KeyCode keyCode = keyCodes[i];
			if (!Input.GetKeyDown(keyCode))
			{
				continue;
			}
			InputField inputField = null;
			if (nickname.isFocused)
			{
				inputField = nickname;
			}
			else if (hostPassword.isFocused)
			{
				inputField = hostPassword;
			}
			else if (connectAddress.isFocused)
			{
				inputField = connectAddress;
			}
			else if (connectPassword.isFocused)
			{
				inputField = connectPassword;
			}
			Event obj = Event.KeyboardEvent("");
			obj.shift = Input.GetKey(KeyCode.LeftShift) || Input.GetKey(KeyCode.RightShift);
			obj.control = Input.GetKey(KeyCode.LeftControl) || Input.GetKey(KeyCode.RightControl);
			int num = (int)keyCode;
			if (keyCode == KeyCode.Space || keyCode == KeyCode.Minus || keyCode == KeyCode.KeypadMinus || keyCode == KeyCode.Period || keyCode == KeyCode.KeypadPeriod || keyCode == KeyCode.Semicolon || (keyCode >= KeyCode.Alpha0 && keyCode <= KeyCode.Alpha9) || (keyCode >= KeyCode.Keypad0 && keyCode <= KeyCode.Keypad9) || (keyCode >= KeyCode.A && keyCode <= KeyCode.Z))
			{
				if (keyCode >= KeyCode.A && keyCode <= KeyCode.Z && (obj.shift || WindowManager.IsCapsLockOn()))
				{
					num -= 32;
				}
				else if (keyCode == KeyCode.Minus && obj.shift)
				{
					num = 95;
				}
				else if (keyCode == KeyCode.Semicolon)
				{
					num = 58;
				}
				if (keyCode == KeyCode.KeypadMinus)
				{
					num = 45;
				}
				switch (keyCode)
				{
				case KeyCode.KeypadPeriod:
					num = 46;
					break;
				case KeyCode.Keypad0:
				case KeyCode.Keypad1:
				case KeyCode.Keypad2:
				case KeyCode.Keypad3:
				case KeyCode.Keypad4:
				case KeyCode.Keypad5:
				case KeyCode.Keypad6:
				case KeyCode.Keypad7:
				case KeyCode.Keypad8:
				case KeyCode.Keypad9:
					num -= 208;
					break;
				}
				obj.character = (char)num;
			}
			if (keyCode == KeyCode.Return || keyCode == KeyCode.KeypadEnter || keyCode == KeyCode.Escape || keyCode == KeyCode.Tab)
			{
				EventSystem.current.SetSelectedGameObject(null);
				break;
			}
			obj.keyCode = keyCode;
			inputField.ProcessEvent(obj);
			inputField.ForceLabelUpdate();
			break;
		}
	}

	public void ToggleVoiceChatSettings()
	{
		bool flag = !voiceSettingsPanel.gameObject.activeSelf;
		voiceSettingsPanel.gameObject.SetActive(flag);
		quickVoiceSettings.gameObject.SetActive(!flag);
		logPanel.gameObject.SetActive(!flag);
		OnEnable();
	}

	public void ToggleVoiceChatMenus(bool show)
	{
		if (show == voiceDisabledPanel.gameObject.activeSelf)
		{
			voiceDisabledPanel.gameObject.SetActive(!show);
			quickVoiceSettings.gameObject.SetActive(show);
			voiceSettingsPanel.gameObject.SetActive(false);
			logPanel.gameObject.SetActive(true);
			OnEnable();
		}
	}

	public void OnEnableVoiceChanged(Toggle toggle)
	{
		if (VoiceManager.IsVoiceEnabled != toggle.isOn)
		{
			VoiceManager.IsVoiceEnabled = toggle.isOn;
		}
		if (VoiceManager.IsVoiceEnabled && VoiceManager.VoiceVolume < 0.1f)
		{
			VoiceManager.VoiceVolume = 0.3f;
		}
	}

	public void OnMutedChanged(Toggle toggle)
	{
		if (VoiceManager.IsMuted != toggle.isOn)
		{
			VoiceManager.SetMuted(toggle.isOn);
		}
	}

	private void OnInputDeviceChanged()
	{
		string value = inputDevice.options[inputDevice.value].text;
		if (value == "(System Default)")
		{
			value = null;
		}
		if (Settings.MicDevice != value)
		{
			Settings.MicDevice = value;
		}
		CoroutineManager.Instance.Invoke(() =>
		{
			if (DissonanceComms.Instance.MicrophoneName != value)
			{
				DissonanceComms.Instance.MicrophoneName = value;
			}
		}, 0.5f);
	}

	private void RefreshMicrophoneDevices()
	{
		int value = 0;
		inputDevice.options.Clear();
		inputDevice.options.Add(new Dropdown.OptionData("(System Default)"));
		for (int i = 0; i < Microphone.devices.Length; i++)
		{
			if (!nullMicNames.Contains(Microphone.devices[i].ToLowerInvariant()))
			{
				inputDevice.options.Add(new Dropdown.OptionData(Microphone.devices[i]));
				if (Microphone.devices[i] == Settings.MicDevice)
				{
					value = i + 1;
				}
			}
		}
		inputDevice.value = value;
	}

	private void OnVoiceSensibilityChanged()
	{
		VoiceSettings.Instance.VadSensitivity = (VadSensitivityLevels)voiceSensibility.value;
		if (Settings.VoiceSensitivity != voiceSensibility.value)
		{
			Settings.VoiceSensitivity = voiceSensibility.value;
		}
	}

	private void OnMicVolumeChanged()
	{
		float num = Mathf.Round(micVolume.value / 0.05f) * 0.05f;
		micVolume.value = num;
		VoiceManager.MicVolume = num;
		micVolumeText.text = (num * 100f).ToString("f0") + "%";
	}

	private void OnVoiceVolumeChanged()
	{
		float num = Mathf.Round(voiceVolume.value / 0.05f) * 0.05f;
		voiceVolume.value = num;
		VoiceManager.VoiceVolume = num;
		voiceVolumeText.text = (num * 100f).ToString("f0") + "%";
	}

	private void OnDelayedVoiceVolumeChanged()
	{
		if (voiceVolume.value < 0.1f && VoiceManager.IsVoiceEnabled)
		{
			VoiceManager.VoiceVolume = 0f;
			VoiceManager.IsVoiceEnabled = false;
		}
	}

	private void OnDuckingChanged()
	{
		float num = Mathf.Round(ducking.value / 0.05f) * 0.05f;
		ducking.value = num;
		duckingText.text = (num * 100f).ToString("f0") + "%";
		if (Settings.Ducking != num)
		{
			Settings.Ducking = num;
		}
	}

	private void OnFalloffChanged()
	{
		float num = Mathf.Round(falloff.value / 0.1f) * 0.1f;
		falloff.value = num;
		falloffText.text = num.ToString("f1") + "m";
		if (Settings.VoiceFalloff != num)
		{
			Settings.VoiceFalloff = num;
		}
	}
}
