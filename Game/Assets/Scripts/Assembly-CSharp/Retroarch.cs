using System;
using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Text.RegularExpressions;
using EmuVR.InputManager;
using UnityEngine;
using UnityEngine.XR;

public class Retroarch : MonoBehaviour
{
	private const int VRCMD_BUFFER_SIZE_LIMIT = 2500;

	public static List<Retroarch> retroarchList = new List<Retroarch>();

	private static string retroarchFolder;

	private static string tempCache;

	private static bool riftAudio = false;

	private static bool resyncPressed = false;

	private static float resyncPressedTime = -1f;

	private GameSystem gameSystem;

	private bool loadingCore;

	private Process process;

	public string sharingName;

	public Game game;

	public bool isRunning;

	[NonSerialized]
	public int videoTime;

	private float lastRunTime;

	private bool hasExited = true;

	private bool lastAllowInput = true;

	private bool shouldRestart;

	private int hostUnreachableTries;

	private int vrcmdBufferSize;

	private int ttl = 6;

	private int ttlTries;

	private WaitForSecondsRealtime ttlWait = new WaitForSecondsRealtime(0.5f);

	private bool _inputEnabled;

	public bool InputEnabled
	{
		get
		{
			return _inputEnabled;
		}
		set
		{
			_inputEnabled = value;
			SendCommand("SETINPUT " + (value ? "1" : "0"), true, true);
		}
	}

	public bool HasGame
	{
		get
		{
			if (game != null)
			{
				return !string.IsNullOrEmpty(game.path);
			}
			return false;
		}
	}

	public bool HasLightgunGame
	{
		get
		{
			if (HasGame)
			{
				return game.lightgun > 0;
			}
			return false;
		}
	}

	public bool HasStoppedAfterTolerance
	{
		get
		{
			if (!isRunning)
			{
				return Time.unscaledTime - lastRunTime > (float)Settings.RATolerance;
			}
			return false;
		}
	}

	public static void StaticInit()
	{
		retroarchFolder = Path.GetFullPath("Retroarch/");
		tempCache = retroarchFolder + "temp_cache";
		try
		{
			List<string> list = new List<string>(Directory.GetFiles(tempCache, "*_libretro.log"));
			if (list.Count > 30)
			{
				list.Sort();
				list.RemoveRange(0, list.Count - 30);
			}
			List<string> list2 = new List<string>(Directory.GetFiles(tempCache, "*_netplay.log"));
			if (list2.Count > 5)
			{
				list2.Sort();
				list2.RemoveRange(0, list2.Count - 5);
			}
			string[] files = Directory.GetFiles(tempCache);
			foreach (string text in files)
			{
				if (!list.Contains(text) && !list2.Contains(text))
				{
					File.Delete(text);
				}
			}
		}
		catch (Exception)
		{
		}
	}

	private void Awake()
	{
		if (!retroarchList.Contains(this))
		{
			retroarchList.Add(this);
		}
		gameSystem = GetComponent<GameSystem>();
	}

	private void Start()
	{
		if (string.IsNullOrEmpty(sharingName))
		{
			sharingName = "EmuVR";
		}
	}

	public void Open(bool inputEnabled = false)
	{
		if (isRunning || !HasGame)
		{
			return;
		}
		if (NetworkManager.IsClientOnly)
		{
			Game obj = game;
			if (!(((obj != null) ? obj.core : null) == "ffmpeg_libretro") && string.IsNullOrEmpty(gameSystem.randomEventUrl))
			{
				PlayerVRSetup.Instance.StartCoroutine(OpenClient(inputEnabled));
				return;
			}
		}
		OpenInternal(inputEnabled);
	}

	private IEnumerator OpenClient(bool inputEnabled)
	{
		if (GamesManager.GetCrcDesyncState(game.crc) == 2 || loadingCore)
		{
			yield break;
		}
		loadingCore = true;
		Game tempGame = game;
		RemoteCoreManager.RemoteCore remoteCore = RemoteCoreManager.GetRemoteCore(game.core);
		while (!remoteCore.isDone)
		{
			yield return null;
		}
		tempGame.corePath = remoteCore.corePath;
		if (tempGame == game)
		{
			float startTime = Time.realtimeSinceStartup;
			while (!gameSystem.retroarchIsRunning && Time.realtimeSinceStartup - startTime < 5f)
			{
				yield return null;
			}
			if (gameSystem.retroarchIsRunning)
			{
				OpenInternal(inputEnabled);
			}
		}
		yield return new WaitForSeconds(2f);
		if (isRunning && !gameSystem.retroarchIsRunning)
		{
			Close();
		}
		loadingCore = false;
	}

	public void OpenInternal(bool inputEnabled)
	{
		if (isRunning || !HasGame || ((NetworkManager.Listening || NetworkManager.IsClientOnly) && GamesManager.netplaySystemBlacklist.Contains(game.core)) || (NetworkManager.Listening && !CanLoadLimitedSystem(game)))
		{
			return;
		}
		if (NetworkManager.Listening)
		{
			Game obj = game;
			if (((obj != null) ? obj.core : null) == "ffmpeg_libretro")
			{
				Game obj2 = game;
				if (((obj2 != null) ? obj2.media : null) != null)
				{
					Game obj3 = game;
					if (obj3 != null)
					{
						string path = obj3.path;
						if (((path != null) ? new bool?(path.EndsWithIgnoreCase(".mp4")) : ((bool?)null)) == true)
						{
							goto IL_0124;
						}
					}
					Game obj4 = game;
					if (obj4 != null)
					{
						string path2 = obj4.path;
						if (((path2 != null) ? new bool?(path2.EndsWithIgnoreCase(".mkv")) : ((bool?)null)) == true)
						{
							goto IL_0124;
						}
					}
				}
			}
		}
		goto IL_012c;
		IL_012c:
		string text = game.url.DefaultIfEmpty(game.path);
		if (text.StartsWithIgnoreCase("Games\\"))
		{
			text = "..\\" + text;
		}
		string text2 = "--appendconfig \"emuvr_override.cfg" + (GameManager.isHeadless ? "|emuvr_headless.cfg" : "") + game.appendConfig + "\"";
		string text3 = "--appendoptions \"" + (NetworkManager.IsClientOnly ? "temp_cache\\network-core-options.cfg" : "emuvr_core_override.cfg") + game.appendOptions + "\"";
		riftAudio = PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus && !Settings.DisableRiftHeadphones;
		string text4 = "\"./temp_cache/" + DateTime.Now.ToString("yyyy-MM-dd_HH-mm-ss_") + Guid.NewGuid().ToString().Substring(0, 4) + "_" + game.core + ".log\"";
		string text5 = string.Format("--nick \"{0}\" --port {1} ", GameManager.isHeadless ? NetworkManager.ServerName : SessionPlayer.LocalPlayer.playerName, gameSystem.Port);
		if (NetworkManager.Listening)
		{
			text5 += "--host";
			NetworkManager.ForwardPort(gameSystem.Port, "RetroArch");
		}
		else
		{
			if (NetworkManager.IsClientOnly)
			{
				text5 = text5 + "--connect " + NetworkManager.Instance.networkAddress;
			}
			text2 = Regex.Replace(text2, "\\|[^\\|]+emuvr_netplay_ex_override\\.cfg", string.Empty);
			text3 = Regex.Replace(text3, "\\|[^\\|]+emuvr_netplay_ex_override\\.cfg", string.Empty);
		}
		if (!string.IsNullOrEmpty(gameSystem.randomEventUrl))
		{
			text = gameSystem.randomEventUrl;
			text5 = "";
		}
		ttl = Settings.RATTL;
		if (Settings.HasDebugMode(Settings.DebugMode.Retroarch))
		{
			ttl = 0;
		}
		else if (game.core == "dosbox_pure_libretro" && Regex.IsMatch(text, "(?i)\\\\win[^\\\\]+\\.iso$"))
		{
			ttl = 900;
		}
		string text6 = ((ttl != 6) ? string.Format("--ttl {0}", ttl) : "");
		string text7 = string.Format("--emuvr {0} -L \"{1}\" \"{2}\" {3} {4} {5} {6} {7} {8} {9} {10} {11} {12} {13} {14}", sharingName, (!string.IsNullOrEmpty(gameSystem.randomEventUrl)) ? "" : game.corePath, text, inputEnabled ? "--enable-input" : "", Settings.HasDebugMode(Settings.DebugMode.Retroarch) ? "--show-window" : "", riftAudio ? ("--oculus-audio " + ((XRDevice.refreshRate == 72f) ? "2" : "1")) : "", game.keyboard ? "--game-focus" : "", (game.lightgun > 0) ? "--lightgun" : "", text6, Settings.CPUShare ? "--cpu" : "", "--log-file " + text4, text2, text3, (game.core == "ffmpeg_libretro" || game.core == "wgc_libretro") ? "" : text5, GameManager.isHeadless ? "--headless" : "");
		if (Settings.HasDebugMode(Settings.DebugMode.Retroarch))
		{
			GUIUtility.systemCopyBuffer = "retroarch.exe " + text7.Replace(sharingName, "test123");
		}
		ProcessStartInfo processStartInfo = new ProcessStartInfo();
		processStartInfo.UseShellExecute = false;
		processStartInfo.RedirectStandardInput = true;
		if (!Settings.HasDebugMode(Settings.DebugMode.Retroarch))
		{
			processStartInfo.RedirectStandardOutput = true;
			processStartInfo.CreateNoWindow = true;
		}
		processStartInfo.WorkingDirectory = retroarchFolder;
		processStartInfo.FileName = retroarchFolder + "retroarch.exe";
		processStartInfo.Arguments = text7;
		process = new Process();
		process.StartInfo = processStartInfo;
		process.EnableRaisingEvents = true;
		process.OutputDataReceived += DataReceived;
		process.Exited += onExited;
		process.Start();
		if (Settings.RAPriority)
		{
			process.PriorityClass = ProcessPriorityClass.High;
		}
		if (!Settings.HasDebugMode(Settings.DebugMode.Retroarch))
		{
			process.BeginOutputReadLine();
		}
		process.StandardInput.WriteLine(" ");
		StopCoroutine("SendTTLUpdate");
		StartCoroutine("SendTTLUpdate");
		gameSystem.ResetPanning();
		hasExited = false;
		isRunning = true;
		lastRunTime = Time.unscaledTime;
		vrcmdBufferSize = 0;
		ttlTries = 0;
		return;
		IL_0124:
		if (!CanPlayLimitedVideos())
		{
			return;
		}
		goto IL_012c;
	}

	public void Close()
	{
		if (isRunning)
		{
			StopCoroutine("SendTTLUpdate");
			isRunning = false;
			if (process != null && !hasExited)
			{
				process.Kill();
			}
			gameSystem.ReleasePort();
		}
	}

	public static void CloseAll()
	{
		foreach (Retroarch retroarch in retroarchList)
		{
			retroarch.Close();
		}
	}

	private IEnumerator RestartDelayed()
	{
		if (NetworkManager.IsClientOnly)
		{
			yield return new WaitForSeconds(4f);
			Close();
			if (hostUnreachableTries >= 2)
			{
				hostUnreachableTries = 0;
				NetworkManager.NetworkLog(string.Format("The host's game could not be reached at port {0}. They must forward their ports.", gameSystem.Port));
				NetworkManager.NetworkLog(string.Format("Your game cannot be reached by clients at port {0}. You must forward your ports.", gameSystem.Port), true, 0);
			}
			else
			{
				yield return new WaitForSeconds(1f);
				Open();
			}
		}
	}

	public void SendReset()
	{
		if (isRunning)
		{
			SendCommand("RESET", false);
		}
	}

	private void onExited(object sender, EventArgs e)
	{
		isRunning = false;
		hasExited = true;
		gameSystem.ReleasePort();
	}

	private void DataReceived(object sender, DataReceivedEventArgs eventArgs)
	{
		if (!eventArgs.Data.StartsWith("VRCMD "))
		{
			return;
		}
		string[] array = eventArgs.Data.Split(' ');
		if (array.Length >= 2)
		{
			if (array[1] == "TIME" && array.Length > 2)
			{
				int.TryParse(array[2], out videoTime);
			}
			else if (array[1] == "TTL")
			{
				vrcmdBufferSize = 0;
				ttlTries = 0;
			}
			else if (array[1] == "RESTART")
			{
				shouldRestart = true;
			}
			else if (array[1] == "HOST_UNREACHABLE")
			{
				hostUnreachableTries++;
			}
			else if (array[1] == "PRINT" && array.Length > 2)
			{
				MonoBehaviour.print(eventArgs.Data.Replace("VRCMD PRINT ", "[Retroarch] "));
			}
			else
			{
				MonoBehaviour.print(eventArgs.Data.Replace("VRCMD ", ""));
			}
		}
	}

	private void Update()
	{
		if (isRunning && process != null && hasExited && Time.unscaledTime - lastRunTime > (float)Settings.RATolerance / 2f)
		{
			isRunning = false;
		}
		if (!isRunning)
		{
			videoTime = 0;
		}
		if (GameManager.isHeadless && !Application.isEditor)
		{
			return;
		}
		if (lastAllowInput != PlayerVRSetup.HasInputFocus)
		{
			if (PlayerVRSetup.HasInputFocus)
			{
				InputEnabled = InputEnabled;
			}
			else
			{
				SendCommand("SETINPUT 0", true, true);
			}
			lastAllowInput = PlayerVRSetup.HasInputFocus;
		}
		if (isRunning && InputEnabled && PlayerVRSetup.HasInputFocus && GameSystem.ControlledCanReceiveCommand && (NetworkManager.Listening || NetworkManager.IsClientOnly))
		{
			bool button = InputManager.GetButton(Button.Resync);
			if (resyncPressed != button)
			{
				resyncPressedTime = ((!button) ? (-1) : 0);
				resyncPressed = button;
			}
			if (resyncPressed && resyncPressedTime >= 0f)
			{
				resyncPressedTime += Time.deltaTime;
			}
			if (resyncPressedTime >= 2f)
			{
				resyncPressedTime = -1f;
				SendCommand("RESYNC");
			}
		}
		if (shouldRestart)
		{
			shouldRestart = false;
			StopCoroutine("RestartDelayed");
			StartCoroutine("RestartDelayed");
		}
	}

	public void SendCommand(string cmd, bool vrcmd = true, bool ignoreBufferLimit = false)
	{
		if (process != null && !hasExited && (ignoreBufferLimit || vrcmdBufferSize < 2500))
		{
			process.StandardInput.WriteLine(vrcmd ? ("VRCMD " + cmd) : cmd);
			vrcmdBufferSize += (vrcmd ? 6 : 0) + cmd.Length;
		}
	}

	public void SendCommand(char[] cmd)
	{
		if (process != null && !hasExited && vrcmdBufferSize < 2500)
		{
			process.StandardInput.WriteLine(cmd);
			vrcmdBufferSize += cmd.Length;
		}
	}

	public static void SetHostMode(bool host)
	{
		foreach (Retroarch retroarch in retroarchList)
		{
			if (host)
			{
				List<string> netplaySystemBlacklist = GamesManager.netplaySystemBlacklist;
				Game obj = retroarch.game;
				if (netplaySystemBlacklist.Contains((obj != null) ? obj.core : null))
				{
					retroarch.gameSystem.SystemState.Power(false);
				}
				else if (retroarch.isRunning)
				{
					Game obj2 = retroarch.game;
					if (((obj2 != null) ? obj2.core : null) != "ffmpeg_libretro")
					{
						Game obj3 = retroarch.game;
						if (((obj3 != null) ? obj3.core : null) != "wgc_libretro" && string.IsNullOrEmpty(retroarch.gameSystem.randomEventUrl))
						{
							retroarch.SendCommand("NETPLAY HOST", true, true);
							NetworkManager.ForwardPort(retroarch.gameSystem.Port, "RetroArch");
						}
					}
				}
			}
			else
			{
				retroarch.SendCommand("NETPLAY STOP", true, true);
			}
			if (!retroarch.isRunning)
			{
				continue;
			}
			Game obj4 = retroarch.game;
			if (((obj4 != null) ? obj4.appendConfig : null) != null && retroarch.game.appendConfig.Contains("emuvr_netplay_ex_override.cfg"))
			{
				List<string> netplaySystemBlacklist2 = GamesManager.netplaySystemBlacklist;
				Game obj5 = retroarch.game;
				if (!netplaySystemBlacklist2.Contains((obj5 != null) ? obj5.core : null))
				{
					retroarch.StartCoroutine(retroarch.gameSystem.SystemState.RestartDelayed());
				}
			}
		}
	}

	private static bool CanLoadLimitedSystem(Game game)
	{
		if (GamesManager.hostLimitedSystems.Count > 1)
		{
			float value = 0f;
			if (!GamesManager.hostLimitedSystems.TryGetValue(game.media.ToLower(), out value))
			{
				GamesManager.hostLimitedSystems.TryGetValue(game.core.ToLower(), out value);
			}
			float value2;
			GamesManager.hostLimitedSystems.TryGetValue("max", out value2);
			foreach (Retroarch retroarch in retroarchList)
			{
				float value3 = 0f;
				if (!retroarch.isRunning)
				{
					continue;
				}
				Dictionary<string, float> hostLimitedSystems = GamesManager.hostLimitedSystems;
				object key;
				if ((object)retroarch == null)
				{
					key = null;
				}
				else
				{
					Game obj = retroarch.game;
					if (obj == null)
					{
						key = null;
					}
					else
					{
						string media = obj.media;
						key = ((media != null) ? media.ToLower() : null);
					}
				}
				if (!hostLimitedSystems.TryGetValue((string)key, out value3))
				{
					Dictionary<string, float> hostLimitedSystems2 = GamesManager.hostLimitedSystems;
					object key2;
					if ((object)retroarch == null)
					{
						key2 = null;
					}
					else
					{
						Game obj2 = retroarch.game;
						key2 = ((obj2 != null) ? obj2.core.ToLower() : null);
					}
					if (!hostLimitedSystems2.TryGetValue((string)key2, out value3))
					{
						continue;
					}
				}
				value += value3;
			}
			if (value > value2)
			{
				return false;
			}
		}
		return true;
	}

	public static bool CanPlayLimitedVideos()
	{
		if (Settings.NetplayLimitVideos < 0)
		{
			return true;
		}
		int num = 0;
		foreach (Retroarch retroarch in retroarchList)
		{
			if (!retroarch.isRunning)
			{
				continue;
			}
			object obj;
			if ((object)retroarch == null)
			{
				obj = null;
			}
			else
			{
				Game obj2 = retroarch.game;
				obj = ((obj2 != null) ? obj2.core : null);
			}
			if (!((string)obj == "ffmpeg_libretro") || (object)retroarch == null)
			{
				continue;
			}
			Game obj3 = retroarch.game;
			if (((obj3 != null) ? obj3.media : null) == null)
			{
				continue;
			}
			if ((object)retroarch != null)
			{
				Game obj4 = retroarch.game;
				bool? obj5;
				if (obj4 == null)
				{
					obj5 = null;
				}
				else
				{
					string path = obj4.path;
					obj5 = ((path != null) ? new bool?(path.EndsWithIgnoreCase(".mp4")) : ((bool?)null));
				}
				if (obj5 == true)
				{
					goto IL_011f;
				}
			}
			if ((object)retroarch == null)
			{
				continue;
			}
			Game obj6 = retroarch.game;
			bool? obj7;
			if (obj6 == null)
			{
				obj7 = null;
			}
			else
			{
				string path2 = obj6.path;
				obj7 = ((path2 != null) ? new bool?(path2.EndsWithIgnoreCase(".mkv")) : ((bool?)null));
			}
			if (obj7 != true)
			{
				continue;
			}
			goto IL_011f;
			IL_011f:
			num++;
			if ((SessionPlayer.Players.Count - 1) * num > Settings.NetplayLimitVideos)
			{
				retroarch.Close();
			}
		}
		if ((SessionPlayer.Players.Count - 1) * num >= Settings.NetplayLimitVideos)
		{
			return false;
		}
		return true;
	}

	private IEnumerator SendTTLUpdate()
	{
		while (true)
		{
			if (process != null && !hasExited && ttl > 0)
			{
				SendCommand("VRCMD TTL", false, true);
				ttlTries++;
				if (ttlTries > ttl * 4)
				{
					UnityEngine.Debug.Log("Closing unresponsive Retroarch process...");
					Close();
				}
			}
			yield return ttlWait;
		}
	}

	private void OnDestroy()
	{
		if (process != null && !process.HasExited)
		{
			process.Kill();
		}
		gameSystem.ReleasePort();
		if (retroarchList.Contains(this))
		{
			retroarchList.Remove(this);
		}
	}
}
