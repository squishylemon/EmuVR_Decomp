using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Runtime.InteropServices;
using System.Text;
using System.Text.RegularExpressions;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class GamesManager : NetworkBehaviour
{
	[Serializable]
	public class NetworkGame
	{
		public string path;

		public string name;

		public string crc;

		public string folder;

		public string labelPath;

		public string core;

		public string media;

		public string str;

		public float aspect;

		public int lightgun;

		public int settings;
	}

	[Serializable]
	public class NetworkGameList : SyncList<NetworkGame>
	{
		public NetworkGameList()
			: base((IEqualityComparer<NetworkGame>)null)
		{
		}

		public override void SerializeItem(NetworkWriter writer, NetworkGame item)
		{
			GeneratedNetworkCode._WriteNetworkGame_GamesManager(writer, item);
		}

		public override NetworkGame DeserializeItem(NetworkReader reader)
		{
			return GeneratedNetworkCode._ReadNetworkGame_GamesManager(reader);
		}
	}

	[Serializable]
	public class NetworkCoreOverrides : SyncDictionary<string, string>
	{
		public override void SerializeKey(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		public override string DeserializeKey(NetworkReader reader)
		{
			return reader.ReadString();
		}

		public override void SerializeItem(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		public override string DeserializeItem(NetworkReader reader)
		{
			return reader.ReadString();
		}
	}

	private static GamesManager _instance;

	public const string FFMPEG_LIBRETRO = "ffmpeg_libretro";

	public static string applicationDir;

	public static string romsDir;

	public static string labelsDir;

	public static string tempCacheDir;

	public static Dictionary<string, float> hostLimitedSystems;

	public static List<string> netplaySystemBlacklist;

	private static List<string> labelExtensions;

	private static Dictionary<string, string> mediaUpdates;

	private static Transform spawnedContainer;

	private static Transform pooledContainer;

	private static List<Game> games;

	private static List<Game> hostGames;

	private static List<GameMedium> mediaPool;

	private static string[] crcMatchArray;

	private static List<string> hostCrcList;

	private static Dictionary<int, string[]> playersCrcList;

	private static Dictionary<string, Game> folderConfigs;

	private static Dictionary<string, string> coreOverrides;

	private static Dictionary<string, string> coreOptOverrides;

	private static Dictionary<string, string> hostCoreOverrides;

	private static Dictionary<string, string> hostCoreOptOverrides;

	private static Dictionary<string, string> clientCoreOverrides;

	private static Dictionary<string, string> clientCoreOptOverrides;

	private static List<string> ffmpegMedia;

	private static List<string> hostFfmpegMedia;

	private static readonly char[] bracketsChars;

	private static string labelLastDir;

	private static string labelMatchingFolder;

	private static string labelMatchingSystemFolder;

	private static string labelLastGameFolder;

	private static string labelLastSystemFolder;

	[TupleElementNames(new string[] { "path", "filename" })]
	private static Dictionary<string, List<ValueTuple<string, string>>> foundLabels;

	private static Dictionary<string, string> cleanFilenames;

	private static Dictionary<string, bool> existingDirectories;

	private bool isClientReady;

	[SyncVar]
	private bool isHostReady;

	private NetworkGameList networkGames = new NetworkGameList();

	private NetworkCoreOverrides networkCoreOverrides = new NetworkCoreOverrides();

	private NetworkCoreOverrides networkCoreOptOverrides = new NetworkCoreOverrides();

	private SyncListString networkCoreOptions = new SyncListString();

	[NonSerialized]
	[SyncVar]
	public bool syncInventoryLabels;

	public static GamesManager Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = Utils.FindObjectOfType<GamesManager>();
			}
			return _instance;
		}
	}

	public static bool IsReady
	{
		get
		{
			if (Instance != null && Instance.isHostReady)
			{
				return Instance.isClientReady;
			}
			return false;
		}
	}

	public bool NetworkisHostReady
	{
		get
		{
			return isHostReady;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref isHostReady))
			{
				bool flag = isHostReady;
				SetSyncVar(value, ref isHostReady, 1uL);
			}
		}
	}

	public bool NetworksyncInventoryLabels
	{
		get
		{
			return syncInventoryLabels;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref syncInventoryLabels))
			{
				bool flag = syncInventoryLabels;
				SetSyncVar(value, ref syncInventoryLabels, 2uL);
			}
		}
	}

	public static void StaticInit()
	{
		applicationDir = Path.GetFullPath(".");
		romsDir = applicationDir + "\\Games";
		labelsDir = "Custom\\Labels";
		tempCacheDir = "Retroarch\\temp_cache";
		netplaySystemBlacklist = new List<string>
		{
			"flycast_libretro", "dolphin_libretro", "mame2000_libretro", "mame2003_libretro", "mame2003_midway_libretro", "mame2009_libretro", "mame2010_libretro", "mame2015_libretro", "mame2016_libretro", "mame_libretro",
			"pcsx2_libretro", "play_libretro"
		};
		mediaUpdates = new Dictionary<string, string>
		{
			{ "Music (Cassete Tape)", "Music (Cassette Tape)" },
			{ "PlayStation 2", "PlayStation 2 (DVD)" },
			{ "Sega Genesis / Sega Mega Drive (Europe)", "Sega Genesis" },
			{ "SNES (PAL) / Super Famicom", "SNES (PAL)" }
		};
		labelExtensions = new List<string> { ".png", ".jpg", ".jpeg" };
		string path = "Retroarch\\emuvr_headless.cfg";
		string text = string.Empty;
		string[] array;
		if (GameManager.isHeadless && File.Exists(path))
		{
			array = File.ReadAllLines(path);
			foreach (string text2 in array)
			{
				if (text2.StartsWith("#!"))
				{
					text = text + "\n" + text2.Replace("#!", "");
				}
			}
		}
		string path2 = "Game Scanner\\emuvr_playlist.txt";
		string[] array2 = (File.Exists(path2) ? File.ReadAllLines(path2, Encoding.UTF8) : new string[0]);
		string text3 = null;
		string text4 = null;
		string text5 = null;
		for (int j = 0; j < array2.Length; j += 3)
		{
			int num = 0;
			string text6 = (((num = array2[j].IndexOf(".zip#")) > 0) ? array2[j].Substring(0, num + 4) : (((num = array2[j].IndexOf(".7z#")) <= 0) ? array2[j] : array2[j].Substring(0, num + 3)));
			if (!File.Exists(text6))
			{
				continue;
			}
			string directoryName = Path.GetDirectoryName(text6);
			if (text5 != directoryName)
			{
				text5 = directoryName;
				text3 = GetCoreRecursive(array2[j]);
				if (text3 != null)
				{
					text4 = text3.Replace("\\emuvr_core.txt", "");
				}
			}
			if (text3 == null)
			{
				continue;
			}
			Game game = new Game();
			game.path = array2[j];
			game.name = array2[j + 1];
			game.crc = array2[j + 2];
			if (!folderConfigs.ContainsKey(text4))
			{
				Game game2 = new Game();
				game2.media = ReadKey(text3, "media");
				game2.core = ReadKey(text3, "core");
				game2.corePath = "cores\\" + game2.core + ".dll";
				game2.folder = text4;
				string value;
				if (mediaUpdates.TryGetValue(game2.media, out value))
				{
					game2.media = value;
				}
				string text7 = ReadKey(text3, "aspect_ratio");
				if (!string.IsNullOrWhiteSpace(text7))
				{
					string[] array3 = text7.Split(':');
					int result;
					int result2;
					if (array3.Length == 2 && int.TryParse(array3[0], out result) && int.TryParse(array3[1], out result2) && result > 0 && result2 > 0)
					{
						game2.aspect = (float)result / (float)result2;
					}
					else
					{
						game2.aspect = Settings.ParseFloat(text7.Replace("auto", "0"), -1f, -10f, 10f);
					}
				}
				game2.mouse = ReadKey(text3, "mouse") == "true";
				game2.keyboard = ReadKey(text3, "keyboard") == "true";
				game2.scanlines = ReadKey(text3, "noscanlines") != "true";
				if (!game2.mouse && !game2.keyboard)
				{
					string text8 = ReadKey(text3, "lightgun");
					game2.lightgun = ((text8 == "true") ? 1 : Settings.ParseInt(text8, 0, 0));
				}
				game2.labelPath = labelsDir + "\\" + Utils.EscapeFileName(game2.media);
				folderConfigs.Add(text4, game2);
			}
			Game value2;
			if (!folderConfigs.TryGetValue(text4, out value2))
			{
				continue;
			}
			game.media = value2.media;
			game.core = value2.core;
			game.corePath = value2.corePath;
			game.folder = value2.folder;
			game.aspect = value2.aspect;
			game.mouse = value2.mouse;
			game.keyboard = value2.keyboard;
			game.scanlines = value2.scanlines;
			game.lightgun = value2.lightgun;
			if (game.core == "dosbox_core_libretro" || game.core == "dosbox_pure_libretro" || game.core == "dosbox_svn_libretro")
			{
				if (text6.EndsWith("\\folder.evrdos"))
				{
					game.url = GetAbsolutePath(text6.Replace("\\folder.evrdos", ""));
					game.name = Path.GetFileNameWithoutExtension(game.url);
					game.labelPath = GetLabelPath(game.url, "folder") ?? GetLabelPath(game.url, game.name);
					game.name += " (Folder)";
				}
				else
				{
					game.url = GetAbsolutePath(text6.Replace(".evrdos", ""));
					game.name = Path.GetFileNameWithoutExtension(Path.GetDirectoryName(game.url)) + " \\ " + game.name;
					game.labelPath = GetLabelPath(game.url, game.name, text5, text5);
				}
			}
			if (game.core == "nekop2_libretro" || game.core == "np2kai_libretro" || game.core == "qemu_libretro")
			{
				game.url = GetAbsolutePath(game.path);
			}
			if (game.core == "ffmpeg_libretro")
			{
				if (Path.GetExtension(game.path) == ".str")
				{
					string text9 = File.ReadAllText(game.path, Encoding.UTF8).Trim();
					if (!string.IsNullOrEmpty(text9) && Uri.IsWellFormedUriString(text9, UriKind.Absolute))
					{
						text9 = Regex.Replace(text9, "https?:\\/\\/(www\\.youtube\\.com(\\/watch\\?v=|\\/embed\\/|\\/v\\/)|youtu\\.be\\/)", "http://riitube.rc24.xyz/video/wii/?q=");
						if (!text9.EndsWithIgnoreCase(".mp4"))
						{
							text9 += (text9.Contains("?") ? "&.mp4" : "?.mp4");
						}
						game.url = text9;
					}
				}
				else
				{
					WebServer.AddFolder(game.folder);
				}
				if (!hostFfmpegMedia.Contains(game.media))
				{
					hostFfmpegMedia.Add(game.media);
				}
			}
			if (string.IsNullOrEmpty(game.labelPath))
			{
				game.labelPath = GetLabelPath(text6, game.name, text4, text5, value2.labelPath);
			}
			game.appendConfig = string.Empty;
			string value3;
			if (coreOverrides.TryGetValue(text3, out value3))
			{
				game.appendConfig = value3;
			}
			else
			{
				string text10 = string.Empty;
				if (File.Exists(text4 + "\\emuvr_override_auto.cfg"))
				{
					game.appendConfig = game.appendConfig + "|..\\" + text4 + "\\emuvr_override_auto.cfg";
					text10 = File.ReadAllText(text4 + "\\emuvr_override_auto.cfg", Encoding.UTF8).Trim() + "\n" + text10;
				}
				if (File.Exists(text4 + "\\emuvr_netplay_override_custom.cfg"))
				{
					game.appendConfig = game.appendConfig + "|..\\" + text4 + "\\emuvr_netplay_override_custom.cfg";
					text10 = File.ReadAllText(text4 + "\\emuvr_netplay_override_custom.cfg", Encoding.UTF8).Trim() + "\n" + text10;
				}
				if (File.Exists(text4 + "\\emuvr_netplay_ex_override.cfg"))
				{
					game.appendConfig = game.appendConfig + "|..\\" + text4 + "\\emuvr_netplay_ex_override.cfg";
					text10 = File.ReadAllText(text4 + "\\emuvr_netplay_ex_override.cfg", Encoding.UTF8).Trim() + "\n" + text10;
				}
				if (File.Exists(text4 + "\\emuvr_override_custom.cfg"))
				{
					game.appendConfig = game.appendConfig + "|..\\" + text4 + "\\emuvr_override_custom.cfg";
				}
				if (GameManager.isHeadless && !string.IsNullOrWhiteSpace(text))
				{
					text10 = text + "\n" + text10;
				}
				if (!string.IsNullOrWhiteSpace(text10))
				{
					hostCoreOverrides.Add(text4, "\n" + text10);
				}
				coreOverrides.Add(text3, game.appendConfig);
			}
			game.appendOptions = string.Empty;
			string value4;
			if (coreOptOverrides.TryGetValue(text3, out value4))
			{
				game.appendOptions = value4;
			}
			else
			{
				string text11 = string.Empty;
				if (File.Exists(text4 + "\\emuvr_opt_override_auto.cfg"))
				{
					game.appendOptions = game.appendOptions + "|..\\" + text4 + "\\emuvr_opt_override_auto.cfg";
					text11 = File.ReadAllText(text4 + "\\emuvr_opt_override_auto.cfg", Encoding.UTF8).Trim() + "\n" + text11;
				}
				if (File.Exists(text4 + "\\emuvr_opt_override_custom.cfg"))
				{
					game.appendOptions = game.appendOptions + "|..\\" + text4 + "\\emuvr_opt_override_custom.cfg";
					text11 = File.ReadAllText(text4 + "\\emuvr_opt_override_custom.cfg", Encoding.UTF8).Trim() + "\n" + text11;
				}
				if (File.Exists(text4 + "\\emuvr_netplay_ex_override.cfg"))
				{
					game.appendOptions = game.appendOptions + "|..\\" + text4 + "\\emuvr_netplay_ex_override.cfg";
					text11 = File.ReadAllText(text4 + "\\emuvr_netplay_ex_override.cfg", Encoding.UTF8).Trim() + "\n" + text11;
				}
				if (!string.IsNullOrWhiteSpace(text11))
				{
					hostCoreOptOverrides.Add(text4, "\n" + text11);
				}
				coreOptOverrides.Add(text3, game.appendOptions);
			}
			games.Add(game);
			hostCrcList.Add(game.crc);
		}
		IEnumerable<string> source = games.Select((Game item) => item.media.ToLower()).Concat(games.Select((Game item) => item.core.ToLower())).Distinct();
		array = Settings.NetplayLimitSystems.Split('|');
		for (int i = 0; i < array.Length; i++)
		{
			string[] array4 = array[i].Split('>');
			if (array4.Length == 2)
			{
				float num2 = Settings.ParseFloat(array4[1]);
				if (!(num2 < 0f) && (source.Contains(array4[0].ToLower()) || !(array4[1] != "max")))
				{
					hostLimitedSystems.Add(array4[0].ToLower(), num2);
				}
			}
		}
		if (!hostLimitedSystems.ContainsKey("max"))
		{
			hostLimitedSystems.Add("max", 1f);
		}
		foundLabels.Clear();
		cleanFilenames.Clear();
		existingDirectories.Clear();
		hostGames = games;
	}

	private void Awake()
	{
		spawnedContainer = new GameObject("Spawned Container").transform;
		pooledContainer = new GameObject("Pooled Container").transform;
		spawnedContainer.parent = base.transform;
		pooledContainer.parent = base.transform;
	}

	public override void OnStartServer()
	{
		games = hostGames;
		NetworksyncInventoryLabels = Settings.SyncInventoryLabels;
		if (networkGames.Count > 0)
		{
			return;
		}
		networkGames.Clear();
		foreach (Game game in games)
		{
			NetworkGame item = new NetworkGame
			{
				path = game.path,
				name = game.name,
				crc = ((game.core == "ffmpeg_libretro") ? (Guid.NewGuid().ToString().Substring(0, 8)
					.ToUpper() + "|stream") : game.crc),
				folder = game.folder,
				labelPath = (string.IsNullOrEmpty(game.labelPath) ? null : GetRelativePath(game.labelPath)),
				core = game.core,
				media = game.media,
				str = ((game.core == "ffmpeg_libretro" && !string.IsNullOrEmpty(game.url)) ? game.url : null),
				aspect = game.aspect,
				lightgun = game.lightgun,
				settings = ((game.mouse ? 1 : 0) | (game.keyboard ? 2 : 0) | (game.scanlines ? 4 : 0))
			};
			networkGames.Add(item);
		}
		foreach (KeyValuePair<string, string> hostCoreOverride in hostCoreOverrides)
		{
			networkCoreOverrides.Add(hostCoreOverride.Key, hostCoreOverride.Value);
		}
		foreach (KeyValuePair<string, string> hostCoreOptOverride in hostCoreOptOverrides)
		{
			networkCoreOptOverrides.Add(hostCoreOptOverride.Key, hostCoreOptOverride.Value);
		}
		string text = string.Empty;
		if (File.Exists("Retroarch\\retroarch-core-options.cfg"))
		{
			text = text + "\n" + File.ReadAllText("Retroarch\\retroarch-core-options.cfg", Encoding.UTF8).Trim();
		}
		if (File.Exists("Retroarch\\emuvr_core_override.cfg"))
		{
			text = text + "\n" + File.ReadAllText("Retroarch\\emuvr_core_override.cfg", Encoding.UTF8).Trim();
		}
		networkCoreOptions.Clear();
		int num = 30000;
		int length = text.Length;
		for (int i = 0; i < length; i += num)
		{
			if (i + num > length)
			{
				num = length - i;
			}
			networkCoreOptions.Add(text.Substring(i, num));
		}
		ffmpegMedia = hostFfmpegMedia;
		NetworkisHostReady = true;
	}

	public override void OnStartClient()
	{
		if (!base.isClientOnly)
		{
			isClientReady = true;
		}
		else
		{
			StartCoroutine(OnStartClientCoroutine());
		}
	}

	private IEnumerator OnStartClientCoroutine()
	{
		while (!isHostReady)
		{
			yield return null;
		}
		clientCoreOverrides.Clear();
		clientCoreOptOverrides.Clear();
		try
		{
			if (!Directory.Exists(tempCacheDir))
			{
				Directory.CreateDirectory(tempCacheDir);
			}
			foreach (KeyValuePair<string, string> networkCoreOverride in networkCoreOverrides)
			{
				string text = Guid.NewGuid().ToString().Substring(0, 8) + ".cfg";
				clientCoreOverrides.Add(networkCoreOverride.Key, "|temp_cache\\" + text);
				File.WriteAllText(GetAbsolutePath(text, tempCacheDir), networkCoreOverride.Value);
			}
			foreach (KeyValuePair<string, string> networkCoreOptOverride in networkCoreOptOverrides)
			{
				string text2 = Guid.NewGuid().ToString().Substring(0, 8) + ".opt";
				clientCoreOptOverrides.Add(networkCoreOptOverride.Key, "|temp_cache\\" + text2);
				File.WriteAllText(GetAbsolutePath(text2, tempCacheDir), networkCoreOptOverride.Value);
			}
			string text3 = string.Empty;
			foreach (string networkCoreOption in networkCoreOptions)
			{
				text3 += networkCoreOption;
			}
			string absolutePath = GetAbsolutePath("network-core-options.cfg", tempCacheDir);
			File.Delete(absolutePath);
			File.WriteAllText(absolutePath, text3, Encoding.UTF8);
		}
		catch (Exception ex)
		{
			Debug.LogError("Error: Could not write core override settings from host. (" + ex.Message + ")");
		}
		List<string> crcList = new List<string>();
		ffmpegMedia = new List<string>();
		games = new List<Game>();
		foreach (NetworkGame networkGame in networkGames)
		{
			Game game = hostGames.Find((Game item) => item.crc == networkGame.crc && item.crc != "00000000|crc" && item.crc != "DETECT|crc");
			Game game2 = new Game
			{
				path = networkGame.path,
				name = networkGame.name,
				crc = networkGame.crc,
				folder = networkGame.folder,
				labelPath = networkGame.labelPath,
				media = networkGame.media,
				core = networkGame.core,
				aspect = networkGame.aspect,
				lightgun = networkGame.lightgun,
				mouse = ((networkGame.settings & 1) != 0),
				keyboard = ((networkGame.settings & 2) != 0),
				scanlines = ((networkGame.settings & 4) != 0)
			};
			bool flag = true;
			if (networkGame.core == "ffmpeg_libretro")
			{
				if (!string.IsNullOrEmpty(networkGame.str))
				{
					game2.url = Regex.Replace(networkGame.str, "//(localhost|127.0.0.1):", "//" + NetworkManager.Address + ":");
				}
				else
				{
					game2.url = string.Format("http://{0}:{1}/{2}", NetworkManager.Address, NetworkManager.Port, Uri.EscapeUriString(networkGame.path.Replace('\\', '/')).Replace("#", "%23"));
				}
				if (!ffmpegMedia.Contains(game2.media))
				{
					ffmpegMedia.Add(game2.media);
				}
			}
			else if (game != null)
			{
				game2.url = game.url.DefaultIfEmpty(game.path);
				game2.appendConfig = Regex.Replace(game.appendConfig, "\\|[^\\|]+(emuvr_override_auto|emuvr_netplay_override_custom)\\.cfg", "");
			}
			else
			{
				flag = false;
			}
			if (flag)
			{
				string value;
				if (clientCoreOverrides.TryGetValue(game2.folder, out value))
				{
					game2.appendConfig += value;
				}
				string value2;
				if (clientCoreOptOverrides.TryGetValue(game2.folder, out value2))
				{
					game2.appendOptions = value2;
				}
				crcList.Add(game2.crc);
			}
			games.Add(game2);
		}
		while (!SessionPlayer.IsReady)
		{
			yield return null;
		}
		CmdReceiveCrcList(SessionPlayer.LocalPlayer.playerIndex, crcList.Where((string item) => !string.IsNullOrEmpty(item)).ToArray());
		isClientReady = true;
	}

	[Command(ignoreAuthority = true)]
	private void CmdReceiveCrcList(int playerIndex, string[] crcArray)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WritePackedInt32(playerIndex);
		GeneratedNetworkCode._WriteArrayString_None(writer, crcArray);
		SendCommandInternal(typeof(GamesManager), "CmdReceiveCrcList", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void ReloadCrcMatch()
	{
		List<int> list = new List<int>();
		string[] array = hostCrcList.ToArray();
		foreach (KeyValuePair<int, string[]> playersCrc in playersCrcList)
		{
			if (SessionPlayer.Players.ContainsKey(playersCrc.Key))
			{
				array = array.Intersect(playersCrc.Value).ToArray();
			}
			else
			{
				list.Add(playersCrc.Key);
			}
		}
		foreach (int item in list)
		{
			playersCrcList.Remove(item);
		}
		GamesManager instance = Instance;
		if ((object)instance != null && instance.isServer)
		{
			Instance.RpcSetCrcMatchList(array);
		}
	}

	public static int PlayerMatchingGamesCount(int playerIndex)
	{
		string[] value;
		if (playersCrcList.TryGetValue(playerIndex, out value))
		{
			int num = 0;
			string[] array = value;
			for (int i = 0; i < array.Length; i++)
			{
				if (!array[i].Contains("|stream"))
				{
					num++;
				}
			}
			return num;
		}
		return 0;
	}

	public static bool PlayerHasGame(int playerIndex, string crc)
	{
		string[] value;
		if (playersCrcList.TryGetValue(playerIndex, out value))
		{
			return value.Contains(crc);
		}
		return false;
	}

	public static int PlayersWithGame(string crc)
	{
		int num = 0;
		foreach (KeyValuePair<int, SessionPlayer> player in SessionPlayer.Players)
		{
			if (PlayerHasGame(player.Key, crc))
			{
				num++;
			}
		}
		return num;
	}

	[ClientRpc]
	private void RpcSetCrcMatchList(string[] newCrcMatchList)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		GeneratedNetworkCode._WriteArrayString_None(writer, newCrcMatchList);
		SendRPCInternal(typeof(GamesManager), "RpcSetCrcMatchList", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	public static int GetCrcDesyncState(string crc)
	{
		if (crcMatchArray.IndexOf(crc) > -1)
		{
			return 0;
		}
		if (hostCrcList.Contains(crc))
		{
			return 1;
		}
		return 2;
	}

	public static bool IsFFmpegMedia(Game game)
	{
		return ffmpegMedia.Contains((game != null) ? game.media : null);
	}

	public static GameMedium GetMedium(string path)
	{
		GameMedium gameMedium = mediaPool.Find((GameMedium item) => item.game.path == path);
		if (gameMedium != null)
		{
			mediaPool.Remove(gameMedium);
			gameMedium.transform.parent = spawnedContainer;
			gameMedium.gameObject.SetActive(true);
			return gameMedium;
		}
		Game game = FindGame(path);
		if (game == null)
		{
			return null;
		}
		gameMedium = UnityEngine.Object.Instantiate(PropManager.FindMedium(game.media).prefab, spawnedContainer).GetComponent<GameMedium>();
		gameMedium.game = game;
		gameMedium.Networkpath = game.path;
		return gameMedium;
	}

	public static void PoolMedium(GameMedium gameMedium)
	{
		if (!mediaPool.Exists((GameMedium item) => item.game.path == gameMedium.game.path))
		{
			gameMedium.transform.parent = pooledContainer;
			mediaPool.Add(gameMedium);
			gameMedium.gameObject.SetActive(false);
		}
		else
		{
			UnityEngine.Object.Destroy(gameMedium.gameObject);
		}
	}

	public static List<Game> FindGamesOfMedium(string medium)
	{
		return games.FindAll((Game item) => item.media == medium);
	}

	public static List<string> FindScannedMedia()
	{
		return (from item in games
			group item by item.media into @group
			select @group.Key).ToList();
	}

	public static Game FindGame(string path)
	{
		if (!string.IsNullOrEmpty(path))
		{
			return games.Find((Game item) => item.path == path);
		}
		return null;
	}

	public static Game FindGameByCRC(string crc)
	{
		if (!string.IsNullOrEmpty(crc) && crc != "00000000|crc" && crc != "DETECT|crc")
		{
			return games.Find((Game item) => item.crc == crc);
		}
		return null;
	}

	private static string GetCoreRecursive(string path)
	{
		string text = Path.GetFullPath(Path.GetDirectoryName(path));
		while (text != null)
		{
			string path2 = Path.Combine(text, "emuvr_core.txt");
			if (File.Exists(path2))
			{
				return GetRelativePath(path2);
			}
			DirectoryInfo parent = Directory.GetParent(text);
			text = ((parent != null) ? parent.FullName : null);
			if (text == romsDir)
			{
				return null;
			}
		}
		return null;
	}

	public static string GetAbsolutePath(string path, string dir = null)
	{
		if (string.IsNullOrWhiteSpace(dir))
		{
			dir = applicationDir;
		}
		if (path.StartsWith("\\") || path.EndsWith("\\"))
		{
			path = path.Trim('\\');
		}
		if (!Path.IsPathRooted(path))
		{
			path = dir + "\\" + path;
		}
		return path;
	}

	public static string GetRelativePath(string path, string dir = null)
	{
		if (string.IsNullOrWhiteSpace(dir))
		{
			dir = applicationDir;
		}
		if (!dir.EndsWith("\\"))
		{
			dir += "\\";
		}
		return Regex.Replace(path, Regex.Escape(dir), "", RegexOptions.IgnoreCase);
	}

	private static string GetParentDir(string path)
	{
		return Path.GetFullPath(path + (path.EndsWith("\\") ? ".." : "\\.."));
	}

	private static bool DirectoryExists(string dir)
	{
		bool value;
		if (!existingDirectories.TryGetValue(dir, out value))
		{
			value = Directory.Exists(dir);
			existingDirectories.Add(dir, value);
		}
		return value;
	}

	public static string ReadKey(string path, string key)
	{
		Match match = Regex.Match(File.ReadAllText(path, Encoding.UTF8), "^" + key + " *= *\"(.*)\"\\r?$", RegexOptions.IgnoreCase | RegexOptions.Multiline);
		if (match.Groups.Count > 1)
		{
			return match.Groups[1].ToString();
		}
		return null;
	}

	public static string GetLabelPath(string path, string name, string systemFolder = null, string gameFolder = null, string mediaNameFolder = null, string customLabelsDir = null)
	{
		string fileNameWithoutExtension = Path.GetFileNameWithoutExtension(path);
		string result = null;
		if (string.IsNullOrEmpty(customLabelsDir))
		{
			customLabelsDir = labelsDir;
		}
		if (labelLastDir != customLabelsDir)
		{
			labelLastDir = customLabelsDir;
			labelLastGameFolder = null;
			labelLastSystemFolder = null;
		}
		if (string.IsNullOrEmpty(systemFolder))
		{
			labelMatchingFolder = Path.GetDirectoryName(GetAbsolutePath(GetRelativePath(GetAbsolutePath(path), romsDir), customLabelsDir));
		}
		else if (labelLastGameFolder != gameFolder)
		{
			labelLastGameFolder = gameFolder;
			labelMatchingFolder = GetAbsolutePath(gameFolder.Substring(5), customLabelsDir);
		}
		bool strictMode = true;
		string text = null;
		for (int i = 0; i < 2; i++)
		{
			if (TryFindLabelPath(labelMatchingFolder, fileNameWithoutExtension, out result, strictMode))
			{
				return result;
			}
			if (text == null)
			{
				text = Utils.EscapeFileName(name);
			}
			if (TryFindLabelPath(labelMatchingFolder, text, out result, strictMode))
			{
				return result;
			}
			if (systemFolder != null && systemFolder != gameFolder)
			{
				if (labelLastSystemFolder != systemFolder)
				{
					labelLastSystemFolder = systemFolder;
					labelMatchingSystemFolder = GetAbsolutePath(systemFolder.Substring(5), customLabelsDir);
				}
				if (TryFindLabelPath(labelMatchingSystemFolder, fileNameWithoutExtension, out result, strictMode))
				{
					return result;
				}
				if (TryFindLabelPath(labelMatchingSystemFolder, text, out result, strictMode))
				{
					return result;
				}
			}
			if (mediaNameFolder != null && labelMatchingFolder != mediaNameFolder && mediaNameFolder != systemFolder)
			{
				if (TryFindLabelPath(mediaNameFolder, fileNameWithoutExtension, out result, strictMode))
				{
					return result;
				}
				if (TryFindLabelPath(mediaNameFolder, text, out result, strictMode))
				{
					return result;
				}
			}
			if (Settings.StrictLabels)
			{
				break;
			}
			strictMode = false;
		}
		return null;
	}

	private static bool TryFindLabelPath(string dir, string filename, out string result, bool strictMode)
	{
		result = null;
		if (!DirectoryExists(dir))
		{
			return false;
		}
		if (strictMode)
		{
			foreach (string labelExtension in labelExtensions)
			{
				result = dir + "\\" + filename + labelExtension;
				if (File.Exists(result))
				{
					return true;
				}
			}
		}
		else
		{
			if (cleanFilenames.ContainsKey(filename))
			{
				filename = cleanFilenames[filename];
			}
			else if (filename.IndexOfAny(bracketsChars) >= 0)
			{
				string text = Regex.Replace(filename, " ?[(\\[].*[)\\]] ?", "");
				cleanFilenames.Add(filename, text);
				filename = text;
			}
			if (!foundLabels.ContainsKey(dir))
			{
				List<string> list = new List<string>();
				foreach (string labelExtension2 in labelExtensions)
				{
					list.AddRange(Directory.EnumerateFiles(dir, "*" + labelExtension2));
				}
				List<ValueTuple<string, string>> list2 = new List<ValueTuple<string, string>>();
				foreach (string item in list)
				{
					string text2 = Path.GetFileNameWithoutExtension(item);
					if (text2.IndexOfAny(bracketsChars) >= 0)
					{
						text2 = Regex.Replace(text2, " ?[(\\[].*[)\\]] ?", "");
					}
					list2.Add(new ValueTuple<string, string>(item, text2));
				}
				foundLabels.Add(dir, list2);
			}
			foreach (var item2 in foundLabels[dir])
			{
				if (filename.EqualsIgnoreCase(item2.Item2))
				{
					result = item2.Item1;
					return true;
				}
			}
		}
		return false;
	}

	public static bool TryFindImagePath(string path, out string result)
	{
		result = null;
		foreach (string labelExtension in labelExtensions)
		{
			string text = path + labelExtension;
			if (File.Exists(text))
			{
				result = text;
				return true;
			}
		}
		return false;
	}

	public GamesManager()
	{
		InitSyncObject(networkGames);
		InitSyncObject(networkCoreOverrides);
		InitSyncObject(networkCoreOptOverrides);
		InitSyncObject(networkCoreOptions);
	}

	static GamesManager()
	{
		hostLimitedSystems = new Dictionary<string, float>();
		games = new List<Game>();
		hostGames = new List<Game>();
		mediaPool = new List<GameMedium>();
		crcMatchArray = new string[0];
		hostCrcList = new List<string>();
		playersCrcList = new Dictionary<int, string[]>();
		folderConfigs = new Dictionary<string, Game>();
		coreOverrides = new Dictionary<string, string>();
		coreOptOverrides = new Dictionary<string, string>();
		hostCoreOverrides = new Dictionary<string, string>();
		hostCoreOptOverrides = new Dictionary<string, string>();
		clientCoreOverrides = new Dictionary<string, string>();
		clientCoreOptOverrides = new Dictionary<string, string>();
		ffmpegMedia = new List<string>();
		hostFfmpegMedia = new List<string>();
		bracketsChars = "()[]".ToCharArray();
		labelLastDir = null;
		labelMatchingFolder = null;
		labelMatchingSystemFolder = null;
		labelLastGameFolder = null;
		labelLastSystemFolder = null;
		foundLabels = new Dictionary<string, List<ValueTuple<string, string>>>();
		cleanFilenames = new Dictionary<string, string>();
		existingDirectories = new Dictionary<string, bool>();
		RemoteCallHelper.RegisterCommandDelegate(typeof(GamesManager), "CmdReceiveCrcList", InvokeCmdCmdReceiveCrcList, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(GamesManager), "RpcSetCrcMatchList", InvokeRpcRpcSetCrcMatchList);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdReceiveCrcList(int playerIndex, string[] crcArray)
	{
		if (playersCrcList.ContainsKey(playerIndex))
		{
			playersCrcList[playerIndex] = crcArray;
		}
		else
		{
			playersCrcList.Add(playerIndex, crcArray);
		}
		ReloadCrcMatch();
		ServerInfo.UpdateVisitor(SessionPlayer.Players[playerIndex], PlayerMatchingGamesCount(playerIndex));
	}

	protected static void InvokeCmdCmdReceiveCrcList(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdReceiveCrcList called on client.");
		}
		else
		{
			((GamesManager)obj).CallCmdReceiveCrcList(reader.ReadPackedInt32(), GeneratedNetworkCode._ReadArrayString_None(reader));
		}
	}

	private void CallRpcSetCrcMatchList(string[] newCrcMatchList)
	{
		crcMatchArray = newCrcMatchList;
		InventoryScrollView.RepopulateAllGames();
		GameMedium.RefreshDesyncStateAll();
	}

	protected static void InvokeRpcRpcSetCrcMatchList(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcSetCrcMatchList called on server.");
		}
		else
		{
			((GamesManager)obj).CallRpcSetCrcMatchList(GeneratedNetworkCode._ReadArrayString_None(reader));
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(isHostReady);
			writer.WriteBoolean(syncInventoryLabels);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(isHostReady);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteBoolean(syncInventoryLabels);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = isHostReady;
			NetworkisHostReady = reader.ReadBoolean();
			bool flag2 = syncInventoryLabels;
			NetworksyncInventoryLabels = reader.ReadBoolean();
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			bool flag3 = isHostReady;
			NetworkisHostReady = reader.ReadBoolean();
		}
		if ((num & 2L) != 0L)
		{
			bool flag4 = syncInventoryLabels;
			NetworksyncInventoryLabels = reader.ReadBoolean();
		}
	}
}
