using System;
using System.Globalization;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using EmuVR.InputManager;
using Mirror;
using UnityEngine;

public class Settings
{
	[Flags]
	public enum DebugMode
	{
		None = 0,
		Stats = 1,
		Retroarch = 2
	}

	private static int _season = 0;

	private static int _randomEvents = -1;

	private static float _retroarchVolume = 1f;

	private static float _retroarchDirectionalAudio = 1f;

	private static bool _disableRiftHeadphones;

	private static float _menuDistance = 0.3f;

	private static int _UGCSorting = 3;

	private static bool _showClock = true;

	private static Resolution _fullScreenResolution;

	private static Resolution _windowedScreenResolution;

	private static int _screenLightColorUpdate = 1;

	private static int _screenLightBounceQuality = 2;

	private static int _screenLightShadowQuality = 3;

	private static bool _hideHUD;

	private static int _customTextureQuality = 0;

	private static bool _teleportMode = false;

	private static bool _instantaneousAcceleration;

	private static bool _smoothRotation = false;

	private static int _snapRotationValue;

	private static float _smoothRotationSpeed;

	private static bool _invertCameraY;

	private static int _runKeyMode = 0;

	private static int _runButtonMode = 3;

	private static bool _altHandPhysics;

	private static bool _throwInsert;

	private static float _playerScale;

	private static ViveTouchMode _viveTouchMode = ViveTouchMode.PressAndTouch;

	private static float _gunAlignment = 0f;

	private static int _gunGripTrigger = 0;

	private static int _gunGripAction = 0;

	private static int _gunPointUp = 0;

	private static int _gunPointDown = 0;

	private static bool _gunVibration = true;

	private static bool _gunOneHanded;

	private static int _gunRecoil = 3;

	private static int _maxSaveSlots = 0;

	private static int _autoLoadLevel;

	private static int _newSlotSettings = 13;

	private static int _showPlayerNames;

	private static bool _syncInventoryLabels = true;

	private static string _bannedPlayers = string.Empty;

	public static int ServerPort = 4700;

	public static int NetplayLimitVideos = -1;

	public static int NetplayAllowInfoRequest = 0;

	public static int HeadlessKillGamesTime = 0;

	public static string HeadlessReloadRoomTime;

	public static string HeadlessCmdPassword;

	public static string HeadlessWebhookURL;

	public static int HeadlessWebhookMinPlayers;

	public static int HeadlessKeepAlive = 1;

	public static bool HeadlessDebug = true;

	public static bool IPv6Host = false;

	public static bool ServerAllowSnapshot = true;

	private static string _micDevice = null;

	private static float _ducking;

	private static float _voiceFalloff;

	public static CultureInfo DefaultCulture;

	public static bool NoFilePermission = false;

	public static int VSync = 0;

	public static int RealTimeReflections = 0;

	public static int RATTL = 6;

	public static int RATolerance = 3;

	public static bool RAPriority = true;

	public static bool DisableSteamVRTouch = false;

	public static bool ClearCache = false;

	public static bool IgnoreAnalytics = false;

	public static float RandomGameChance = 0.05f;

	public static string Nose = null;

	public static string NoseOffset = null;

	public static int AltPsDetach = 0;

	public static bool StrictLabels = false;

	public static bool SortMatchingGames = true;

	public static int InstantPopulateThreshold = 500;

	public static int LabelsDelayThreshold = int.MaxValue;

	public static float TimeZone = -99f;

	public static bool CPUShare = false;

	public static int UGCUnloadTime = 60;

	private static DebugMode _debug = DebugMode.None;

	private static bool inited = false;

	private static string _settingsPath;

	public static bool UseSystemClock
	{
		get
		{
			return ParseBool(ReadKey("use_system_clock"));
		}
		set
		{
			WriteKey("use_system_clock", value.ToString().ToLower());
		}
	}

	public static float Time
	{
		get
		{
			return ParseFloat(ReadKey("time"), -1f, 0f);
		}
		set
		{
			WriteKey("time", value.ToString());
		}
	}

	public static int Season
	{
		get
		{
			return _season;
		}
		set
		{
			_season = value;
			WriteKey("season", value.ToString());
		}
	}

	public static int StartSpawn
	{
		get
		{
			return ParseInt(ReadKey("start_spawn"), 3, 0, 3);
		}
		set
		{
			WriteKey("start_spawn", value.ToString());
		}
	}

	public static bool StartSpawnObjects
	{
		get
		{
			return ParseBool(ReadKey("start_spawn_objects"), true);
		}
		set
		{
			WriteKey("start_spawn_objects", value.ToString().ToLower());
		}
	}

	public static int RandomEvents
	{
		get
		{
			return _randomEvents;
		}
		set
		{
			_randomEvents = value;
			WriteKey("random_events", value.ToString());
		}
	}

	public static float RetroarchVolume
	{
		get
		{
			return _retroarchVolume;
		}
		set
		{
			_retroarchVolume = value;
			WriteKey(VRSetting("retroarch_volume"), value.ToString());
		}
	}

	public static float RetroarchDirectionalAudio
	{
		get
		{
			return _retroarchDirectionalAudio;
		}
		set
		{
			_retroarchDirectionalAudio = value;
			WriteKey(VRSetting("retroarch_directional_audio"), value.ToString());
		}
	}

	public static bool DisableRiftHeadphones
	{
		get
		{
			return _disableRiftHeadphones;
		}
		set
		{
			_disableRiftHeadphones = value;
			WriteKey("disable_rift_headphones", value.ToString().ToLower());
		}
	}

	public static float MenuDistance
	{
		get
		{
			return _menuDistance;
		}
		set
		{
			_menuDistance = value;
			WriteKey("menu_distance_vr", value.ToString());
		}
	}

	public static int UGCSorting
	{
		get
		{
			return _UGCSorting;
		}
		set
		{
			_UGCSorting = value;
			WriteKey("ugc_objects_inventory_sorting", value.ToString());
		}
	}

	public static bool ShowClock
	{
		get
		{
			return _showClock;
		}
		set
		{
			_showClock = value;
			WriteKey("show_clock", value.ToString().ToLower());
		}
	}

	public static bool LightUnderDoor
	{
		get
		{
			return ParseBool(ReadKey("light_under_door"), true);
		}
		set
		{
			WriteKey("light_under_door", value.ToString().ToLower());
		}
	}

	public static bool HideBaseboard
	{
		get
		{
			return ParseBool(ReadKey("hide_baseboard"));
		}
		set
		{
			WriteKey("hide_baseboard", value.ToString().ToLower());
		}
	}

	public static bool SMAA
	{
		get
		{
			return ParseBool(ReadKey(VRSetting("smaa")), !PlayerVRSetup.VREnabled);
		}
		set
		{
			WriteKey(VRSetting("smaa"), value.ToString().ToLower());
		}
	}

	public static float SSAA
	{
		get
		{
			return ParseFloat(ReadKey(VRSetting("ssaa")), 1f, 0.7f, 2f);
		}
		set
		{
			WriteKey(VRSetting("ssaa"), value.ToString());
		}
	}

	public static Resolution FullScreenResolution
	{
		get
		{
			return _fullScreenResolution;
		}
		set
		{
			_fullScreenResolution = value;
			WriteKey("fs_res", GraphicSettingsManager.ResolutionToString(value, true));
		}
	}

	public static Resolution WindowedScreenResolution
	{
		get
		{
			return _windowedScreenResolution;
		}
		set
		{
			_windowedScreenResolution = value;
			WriteKey("win_res", GraphicSettingsManager.ResolutionToString(value, false));
		}
	}

	public static int AO
	{
		get
		{
			return ParseInt(ReadKey(VRSetting("ao")), (!PlayerVRSetup.VREnabled) ? 2 : 0, 0, 4);
		}
		set
		{
			WriteKey(VRSetting("ao"), value.ToString());
		}
	}

	public static int SSR
	{
		get
		{
			return ParseInt(ReadKey(VRSetting("ssr")), 0, 0, 7);
		}
		set
		{
			WriteKey(VRSetting("ssr"), value.ToString());
		}
	}

	public static float Bloom
	{
		get
		{
			return ParseFloat(ReadKey(VRSetting("bloom")), 1f, 0f, 2f);
		}
		set
		{
			WriteKey(VRSetting("bloom"), value.ToString());
		}
	}

	public static int ScreenLightColorUpdate
	{
		get
		{
			return _screenLightColorUpdate;
		}
		set
		{
			_screenLightColorUpdate = value;
			WriteKey(VRSetting("screen_light_color_update"), value.ToString());
		}
	}

	public static int ScreenLightBounceQuality
	{
		get
		{
			return _screenLightBounceQuality;
		}
		set
		{
			_screenLightBounceQuality = value;
			WriteKey(VRSetting("screen_light_bounce_quality"), value.ToString());
			ScreenController.RefreshLightsQuality();
		}
	}

	public static int ScreenLightShadowQuality
	{
		get
		{
			return _screenLightShadowQuality;
		}
		set
		{
			_screenLightShadowQuality = value;
			WriteKey(VRSetting("screen_light_shadow_quality"), value.ToString());
			ScreenController.RefreshLightsQuality();
		}
	}

	public static float ScreenScratchesIntensity
	{
		get
		{
			return ParseFloat(ReadKey("screen_scratches"), 1f, 0f, 1f);
		}
		set
		{
			WriteKey("screen_scratches", value.ToString());
		}
	}

	public static bool HideHUD
	{
		get
		{
			return _hideHUD;
		}
		set
		{
			_hideHUD = value;
			SelectableManager.UpdateHighlightCommandBuffer();
		}
	}

	public static int CustomTextureQuality
	{
		get
		{
			return _customTextureQuality;
		}
		set
		{
			WriteKey("custom_texture_quality", value.ToString());
		}
	}

	public static int CustomTextureMaxResolution
	{
		get
		{
			if (CustomTextureQuality > 0)
			{
				if (CustomTextureQuality != 1)
				{
					return 2048;
				}
				return 1024;
			}
			return 512;
		}
	}

	public static bool TeleportMode
	{
		get
		{
			if (_teleportMode)
			{
				return PlayerVRSetup.VREnabled;
			}
			return false;
		}
		set
		{
			_teleportMode = value;
			WriteKey("teleport_mode", value.ToString().ToLower());
		}
	}

	public static bool TeleportModeUI
	{
		get
		{
			return _teleportMode;
		}
	}

	public static bool InstantaneousAcceleration
	{
		get
		{
			return _instantaneousAcceleration;
		}
		set
		{
			_instantaneousAcceleration = value;
			WriteKey("instantaneous_acceleration", value.ToString().ToLower());
		}
	}

	public static bool SmoothRotation
	{
		get
		{
			return _smoothRotation;
		}
		set
		{
			_smoothRotation = value;
			WriteKey("smooth_rotation", value.ToString().ToLower());
		}
	}

	public static int SnapRotationValue
	{
		get
		{
			return _snapRotationValue;
		}
		set
		{
			_snapRotationValue = value;
			WriteKey("snap_rotation_value", value.ToString());
		}
	}

	public static float SmoothRotationSpeed
	{
		get
		{
			return _smoothRotationSpeed;
		}
		set
		{
			_smoothRotationSpeed = value;
			WriteKey("smooth_rotation_speed", value.ToString());
		}
	}

	public static bool InvertCameraY
	{
		get
		{
			return _invertCameraY;
		}
		set
		{
			_invertCameraY = value;
			WriteKey("invert_camera_y", value.ToString().ToLower());
		}
	}

	public static int RunKeyMode
	{
		get
		{
			return _runKeyMode;
		}
		set
		{
			_runKeyMode = value;
			WriteKey("run_key_mode", value.ToString());
		}
	}

	public static int RunButtonMode
	{
		get
		{
			return _runButtonMode;
		}
		set
		{
			_runButtonMode = value;
			WriteKey("run_button_mode", value.ToString());
		}
	}

	public static bool AltHandPhysics
	{
		get
		{
			if (_altHandPhysics)
			{
				return NetworkServer.active;
			}
			return false;
		}
		set
		{
			_altHandPhysics = value;
			WriteKey("alt_hand_physics", value.ToString().ToLower());
		}
	}

	public static bool ThrowInsert
	{
		get
		{
			return _throwInsert;
		}
		set
		{
			_throwInsert = value;
			WriteKey("throw_insert", value.ToString().ToLower());
		}
	}

	public static float PlayerScale
	{
		get
		{
			return _playerScale;
		}
		set
		{
			_playerScale = value;
			WriteKey("player_scale", value.ToString());
		}
	}

	public static ViveTouchMode ViveTouchMode
	{
		get
		{
			return _viveTouchMode;
		}
		set
		{
			_viveTouchMode = value;
			int num = (int)value;
			WriteKey("vive_touch_mode", num.ToString());
		}
	}

	public static bool StartMouseLocked
	{
		get
		{
			return ParseBool(ReadKey("start_mouse_locked"));
		}
		set
		{
			WriteKey("start_mouse_locked", value.ToString().ToLower());
		}
	}

	public static float GunAlignment
	{
		get
		{
			return _gunAlignment;
		}
		set
		{
			_gunAlignment = value;
			WriteKey("gun_alignment", value.ToString());
		}
	}

	public static int GunGripTrigger
	{
		get
		{
			return _gunGripTrigger;
		}
		set
		{
			_gunGripTrigger = value;
			WriteKey("gun_grip_trigger", value.ToString());
		}
	}

	public static int GunGripAction
	{
		get
		{
			return _gunGripAction;
		}
		set
		{
			_gunGripAction = value;
			WriteKey("gun_grip_action", value.ToString());
		}
	}

	public static int GunPointUp
	{
		get
		{
			return _gunPointUp;
		}
		set
		{
			_gunPointUp = value;
			WriteKey("gun_point_up", value.ToString());
		}
	}

	public static int GunPointDown
	{
		get
		{
			return _gunPointDown;
		}
		set
		{
			_gunPointDown = value;
			WriteKey("gun_point_down", value.ToString());
		}
	}

	public static bool GunVibration
	{
		get
		{
			return _gunVibration;
		}
		set
		{
			_gunVibration = value;
			WriteKey("gun_vibration", value.ToString().ToLower());
		}
	}

	public static bool GunOneHanded
	{
		get
		{
			return _gunOneHanded;
		}
		set
		{
			_gunOneHanded = value;
			WriteKey("gun_one_handed", value.ToString().ToLower());
		}
	}

	public static int GunRecoil
	{
		get
		{
			return _gunRecoil;
		}
		set
		{
			_gunRecoil = value;
			WriteKey("gun_recoil", value.ToString());
		}
	}

	public static int MaxSaveSlots
	{
		get
		{
			if (_maxSaveSlots < 1)
			{
				_maxSaveSlots = ParseInt(ReadKey("max_save_slots"), 34, 14, 200);
			}
			return _maxSaveSlots;
		}
	}

	public static int AutoLoadLevel
	{
		get
		{
			return _autoLoadLevel;
		}
		set
		{
			_autoLoadLevel = value;
			WriteKey("auto_load_level", value.ToString());
		}
	}

	public static int NewSlotSettings
	{
		get
		{
			return _newSlotSettings;
		}
		set
		{
			_newSlotSettings = value;
			WriteKey("new_slot_settings", value.ToString());
		}
	}

	public static string LastAddress
	{
		get
		{
			return ReadKey("last_address");
		}
		set
		{
			WriteKey("last_address", value);
		}
	}

	public static string HostPassword
	{
		get
		{
			return ReadKey("host_password");
		}
		set
		{
			WriteKey("host_password", value);
		}
	}

	public static string PlayerName
	{
		get
		{
			string text = ReadKey("name");
			if (text == null)
			{
				return null;
			}
			return text.Trim();
		}
		set
		{
			WriteKey("name", value);
		}
	}

	public static float PlayerHue
	{
		get
		{
			return ParseFloat(ReadKey("color"), -1f, 0f, 1f);
		}
		set
		{
			WriteKey("color", (value >= 0f) ? value.ToString() : "");
		}
	}

	public static int ShowPlayerNames
	{
		get
		{
			return _showPlayerNames;
		}
		set
		{
			_showPlayerNames = value;
			WriteKey("show_player_names", value.ToString());
		}
	}

	public static bool SyncInventoryLabels
	{
		get
		{
			return _syncInventoryLabels;
		}
		set
		{
			_syncInventoryLabels = value;
			WriteKey("sync_inventory_labels", value.ToString().ToLower());
		}
	}

	public static string BannedPlayers
	{
		get
		{
			return _bannedPlayers;
		}
		set
		{
			_bannedPlayers = value;
			WriteKey("banned_players", value);
		}
	}

	public static string ServerName
	{
		get
		{
			string text = ReadKey("server_name");
			if (text == null)
			{
				return null;
			}
			return text.Trim();
		}
	}

	public static int MaxPlayers
	{
		get
		{
			return ParseInt(ReadKey("max_players"), 99, 2, 99);
		}
	}

	public static string CRCWhitelistURL
	{
		get
		{
			return ReadKey("crc_whitelist_url") ?? "http://www.emuvr.net/data/corecrc.txt";
		}
	}

	public static string NetplayLimitSystems
	{
		get
		{
			string text = ReadKey("netplay_limit_systems");
			return ((text != null) ? text.ToLower() : null) ?? string.Empty;
		}
	}

	public static bool VoiceEnabled
	{
		get
		{
			return ParseBool(ReadKey(VRSetting("voice_enabled")), PlayerVRSetup.VREnabled);
		}
		set
		{
			WriteKey(VRSetting("voice_enabled"), value.ToString().ToLower());
		}
	}

	public static string MicDevice
	{
		get
		{
			return _micDevice;
		}
		set
		{
			_micDevice = value;
			WriteKey(VRSetting("mic_device"), value);
		}
	}

	public static int VoiceSensitivity
	{
		get
		{
			return ParseInt(ReadKey(VRSetting("voice_sensitivity")), 1, 0, 3);
		}
		set
		{
			WriteKey(VRSetting("voice_sensitivity"), value.ToString());
		}
	}

	public static float MicVolume
	{
		get
		{
			return ParseFloat(ReadKey(VRSetting("mic_volume")), 1f, 0f, 1f);
		}
		set
		{
			WriteKey(VRSetting("mic_volume"), value.ToString());
		}
	}

	public static float VoiceVolume
	{
		get
		{
			return ParseFloat(ReadKey(VRSetting("voice_volume")), 1f, 0f, 1f);
		}
		set
		{
			WriteKey(VRSetting("voice_volume"), value.ToString());
		}
	}

	public static bool Muted
	{
		get
		{
			return ParseBool(VRSetting(ReadKey("muted")));
		}
		set
		{
			WriteKey(VRSetting("muted"), value.ToString().ToLower());
		}
	}

	public static string MutedPlayers
	{
		get
		{
			return ReadKey("muted_players") ?? string.Empty;
		}
		set
		{
			WriteKey("muted_players", value);
		}
	}

	public static float Ducking
	{
		get
		{
			return _ducking;
		}
		set
		{
			_ducking = value;
			WriteKey(VRSetting("ducking"), value.ToString());
		}
	}

	public static float VoiceFalloff
	{
		get
		{
			return _voiceFalloff;
		}
		set
		{
			_voiceFalloff = value;
			WriteKey(VRSetting("voice_falloff"), value.ToString());
		}
	}

	private static string SettingsPath
	{
		get
		{
			if (string.IsNullOrEmpty(_settingsPath))
			{
				_settingsPath = Path.GetFullPath("Saved Data/settings.ini");
			}
			return _settingsPath;
		}
	}

	public static void StaticInit()
	{
		DefaultCulture = Thread.CurrentThread.CurrentCulture;
		Thread.CurrentThread.CurrentCulture = CultureInfo.InvariantCulture;
		if (!inited)
		{
			inited = true;
			WriteDefaults();
		}
	}

	private static void WriteDefaults()
	{
		Directory.CreateDirectory(Application.dataPath + "\\..\\Saved Data");
		try
		{
			using (StreamWriter streamWriter = new StreamWriter(SettingsPath, true))
			{
				streamWriter.Write("");
			}
		}
		catch (Exception)
		{
			NoFilePermission = true;
		}
		_season = ParseInt(ReadKey("season"), 0, 0, 5);
		_randomEvents = ParseInt(ReadKey("random_events"));
		_retroarchVolume = ParseFloat(ReadKey(VRSetting("retroarch_volume")), 1f, 0f, 2f);
		_retroarchDirectionalAudio = ParseFloat(ReadKey(VRSetting("retroarch_directional_audio")), 1f, 0f, 1f);
		_disableRiftHeadphones = ParseBool(ReadKey("disable_rift_headphones"));
		_menuDistance = ParseFloat(ReadKey("menu_distance_vr"), 0.3f, 0f, 1f);
		_UGCSorting = ParseInt(ReadKey("ugc_objects_inventory_sorting"), 3, 0, 3);
		_showClock = ParseBool(ReadKey("show_clock"), true);
		_fullScreenResolution = GraphicSettingsManager.ParseResolution(ReadKey("fs_res"), true);
		_windowedScreenResolution = GraphicSettingsManager.ParseResolution(ReadKey("win_res"), false);
		_screenLightColorUpdate = ParseInt(ReadKey(VRSetting("screen_light_color_update")), 1, 0, 2);
		_screenLightBounceQuality = ParseInt(ReadKey(VRSetting("screen_light_bounce_quality")), 2, 0, 2);
		_screenLightShadowQuality = ParseInt(ReadKey(VRSetting("screen_light_shadow_quality")), 3, 0, 4);
		_customTextureQuality = ParseInt(ReadKey("custom_texture_quality"), 0, 0, 2);
		QualitySettings.pixelLightCount = ParseInt(ReadKey(VRSetting("transparent_lights")), 2, 1, 8);
		QualitySettings.streamingMipmapsActive = ParseBool(ReadKey("streaming_mipmaps"), true);
		_teleportMode = ParseBool(ReadKey("teleport_mode"));
		_instantaneousAcceleration = ParseBool(ReadKey(VRSetting("instantaneous_acceleration")));
		_smoothRotation = ParseBool(ReadKey("smooth_rotation"));
		_snapRotationValue = ParseInt(ReadKey("snap_rotation_value"), 45, 0, 355);
		_smoothRotationSpeed = ParseFloat(ReadKey("smooth_rotation_speed"), 3f, 1f, 5f);
		_invertCameraY = ParseBool(ReadKey("invert_camera_y"));
		_runKeyMode = ParseInt(ReadKey("run_key_mode"), 0, 0, 4);
		_runButtonMode = ParseInt(ReadKey("run_button_mode"), 3, 0, 4);
		_altHandPhysics = ParseBool(ReadKey("alt_hand_physics"));
		_throwInsert = ParseBool(ReadKey("throw_insert"));
		_playerScale = ParseFloat(ReadKey("player_scale"), 1f, 0.2f, 1.5f);
		_viveTouchMode = (ViveTouchMode)ParseInt(ReadKey("vive_touch_mode"), 0, 0, 2);
		_gunAlignment = ParseFloat(ReadKey("gun_alignment"), 0f);
		_gunGripTrigger = ParseInt(ReadKey("gun_grip_trigger"), 0);
		_gunGripAction = ParseInt(ReadKey("gun_grip_action"), 0);
		_gunPointUp = ParseInt(ReadKey("gun_point_up"), 0);
		_gunPointDown = ParseInt(ReadKey("gun_point_down"), 0);
		_gunVibration = ParseBool(ReadKey("gun_vibration"), true);
		_gunOneHanded = ParseBool(ReadKey("gun_one_handed"), true);
		_gunRecoil = ParseInt(ReadKey("gun_recoil"), 3, 0, 10);
		_autoLoadLevel = ParseInt(ReadKey("auto_load_level"), 0, 0, MaxSaveSlots + 1);
		_newSlotSettings = ParseInt(ReadKey("new_slot_settings"), 13, 0);
		_showPlayerNames = ParseInt(ReadKey("show_player_names"), 1, 0, 2);
		_syncInventoryLabels = ParseBool(ReadKey("sync_inventory_labels"), true);
		_bannedPlayers = ReadKey("banned_players") ?? string.Empty;
		ServerPort = ParseInt(ReadKey("server_port"), 4700, 1025, 65534);
		NetplayLimitVideos = ParseInt(ReadKey("netplay_limit_videos"), -1, 0, 9999);
		NetplayAllowInfoRequest = ParseInt(ReadKey("netplay_allow_info_request"), 0, 0, 2);
		HeadlessKillGamesTime = ParseInt(ReadKey("headless_kill_games_time"), 0, 0);
		HeadlessReloadRoomTime = ReadKey("headless_reload_room_time");
		HeadlessCmdPassword = ReadKey("headless_cmd_password");
		HeadlessWebhookURL = ReadKey("headless_webhook");
		HeadlessWebhookMinPlayers = ParseInt(ReadKey("headless_webhook_min_players"), 2);
		HeadlessKeepAlive = ParseInt(ReadKey("headless_keep_alive"), 1);
		HeadlessDebug = ParseBool(ReadKey("headless_debug"));
		IPv6Host = ParseBool(ReadKey("ipv6_host"));
		ServerAllowSnapshot = ParseBool(ReadKey("server_allow_snapshot"), true);
		_micDevice = ReadKey(VRSetting("mic_device"));
		_ducking = ParseFloat(ReadKey(VRSetting("ducking")), 0.5f, 0f, 1f);
		_voiceFalloff = ParseFloat(ReadKey(VRSetting("voice_falloff")), PlayerVRSetup.VREnabled ? 1.1f : 2f, 0f, 4f);
		VSync = ParseInt(ReadKey("vsync"), VSync);
		RealTimeReflections = ParseInt(ReadKey(VRSetting("real_time_reflections")), 0, 0, 3);
		RATTL = ParseInt(ReadKey("ra_ttl"), 6, 0, 300);
		RATolerance = ParseInt(ReadKey("ra_tolerance"), 3, 2, 60);
		RAPriority = ParseBool(ReadKey("ra_priority"), true);
		DisableSteamVRTouch = ParseBool(ReadKey("disable_steamvr_touch"));
		ClearCache = ParseBool(ReadKey("clear_cache"));
		IgnoreAnalytics = ParseBool(ReadKey("ignore_analytics"));
		RandomGameChance = ParseFloat(ReadKey("random_game_chance"), 0.05f, 0f, 1f);
		Nose = ReadKey("nose");
		NoseOffset = ReadKey("nose_offset");
		AltPsDetach = ParseInt(ReadKey("alt_ps_detach"), 0, 0, 3);
		StrictLabels = ParseBool(ReadKey("strict_labels"));
		SortMatchingGames = ParseBool(ReadKey("sort_matching_games"), true);
		InstantPopulateThreshold = ParseInt(ReadKey("instant_populate_threshold"), 500, 20, 100000);
		LabelsDelayThreshold = ParseInt(ReadKey("labels_delay_threshold"), int.MaxValue, 20);
		TimeZone = ParseFloat(ReadKey("time_zone"), -99f, -14f, 14f);
		CPUShare = ParseBool(ReadKey("cpu_share"));
		UGCUnloadTime = ParseInt(ReadKey("ugc_unload_time"), 60, 1);
		_debug = (DebugMode)Math.Max(0, ParseInt(ReadKey("debug")));
	}

	public static int ParseInt(string value, int def = -1, int min = int.MinValue, int max = int.MaxValue)
	{
		int result;
		if (int.TryParse(value, out result) && result >= min && result <= max)
		{
			return result;
		}
		return def;
	}

	public static float ParseFloat(string value, float def = -1f, float min = float.NegativeInfinity, float max = float.PositiveInfinity)
	{
		float result;
		if (float.TryParse(value, NumberStyles.Float, CultureInfo.InvariantCulture, out result) && result >= min && result <= max)
		{
			return result;
		}
		return def;
	}

	private static bool ParseBool(string value, bool def = false)
	{
		if (!string.IsNullOrEmpty(value))
		{
			if (value.EqualsIgnoreCase("true"))
			{
				return true;
			}
			if (value.EqualsIgnoreCase("false"))
			{
				return false;
			}
		}
		return def;
	}

	public static string ReadKey(string key)
	{
		if (!File.Exists(SettingsPath))
		{
			return null;
		}
		try
		{
			Match match = Regex.Match(File.ReadAllText(SettingsPath, Encoding.UTF8), "^" + key + " *= *\"(.*)\"\\r?$", RegexOptions.IgnoreCase | RegexOptions.Multiline);
			if (match.Groups.Count > 1)
			{
				return match.Groups[1].ToString();
			}
		}
		catch (Exception)
		{
		}
		return null;
	}

	public static void WriteKey(string key, string value)
	{
		try
		{
			value = (string.IsNullOrEmpty(value) ? string.Empty : (key + " = \"" + value + "\""));
			if (!File.Exists(SettingsPath))
			{
				File.WriteAllText(SettingsPath, "");
			}
			string text = File.ReadAllText(SettingsPath, Encoding.UTF8);
			string pattern = "^" + key + " *= *\"(.*)\"\\r?$";
			text = ((Regex.Match(text, pattern, RegexOptions.IgnoreCase | RegexOptions.Multiline).Groups.Count <= 1) ? (text + "\r\n" + value) : Regex.Replace(text, pattern, value, RegexOptions.IgnoreCase | RegexOptions.Multiline));
			text = text.Replace("\r", "§").Replace("\n", "§").Replace("§§", "§")
				.Replace("§§", "§")
				.Trim('§')
				.Replace("§", "\r\n");
			File.WriteAllText(SettingsPath, text);
		}
		catch (Exception)
		{
		}
	}

	public static bool HasDebugMode(DebugMode debugMode)
	{
		return (_debug & debugMode) != 0;
	}

	public static void SetDebugMode(DebugMode debugMode, bool value)
	{
		if (value)
		{
			_debug |= debugMode;
		}
		else
		{
			_debug &= ~debugMode;
		}
		int debug = (int)_debug;
		WriteKey("debug", debug.ToString());
	}

	private static string VRSetting(string key)
	{
		if (!PlayerVRSetup.VREnabled)
		{
			return key;
		}
		return key + "_vr";
	}
}
