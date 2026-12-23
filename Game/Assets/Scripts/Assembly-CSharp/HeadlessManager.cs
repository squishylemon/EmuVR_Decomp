using System;
using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using Microsoft.Win32.SafeHandles;
using UnityEngine;

public class HeadlessManager : MonoBehaviour
{
	private const int STD_OUTPUT_HANDLE = -11;

	private static string logFilePath;

	private static TextWriter oldOutput;

	private static bool isWine;

	private static int cursorOffset;

	private static bool blockLog;

	private static bool shouldRedrawInputLine = false;

	private static string inputString;

	private static int inputBufferIndex;

	private static List<string> inputBuffer = new List<string>();

	private static List<float> reloadRoomTimes = new List<float>();

	private static bool shouldReload = false;

	private static int emptySeconds = 0;

	private static bool hasScreenshot;

	private static int lastLogDay = DateTime.Now.DayOfYear;

	private static ConsoleColor defaultConsoleColor;

	[DllImport("kernel32.dll", SetLastError = true)]
	private static extern bool AttachConsole(uint dwProcessId);

	[DllImport("kernel32.dll", SetLastError = true)]
	private static extern bool AllocConsole();

	[DllImport("kernel32.dll", SetLastError = true)]
	private static extern bool FreeConsole();

	[DllImport("kernel32.dll", CallingConvention = CallingConvention.StdCall, CharSet = CharSet.Auto, SetLastError = true)]
	private static extern IntPtr GetStdHandle(int nStdHandle);

	[DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
	private static extern IntPtr GetModuleHandle(string lpModuleName);

	[DllImport("kernel32")]
	private static extern IntPtr GetProcAddress(IntPtr hModule, string procedureName);

	[DllImport("kernel32.dll")]
	private static extern bool SetConsoleTitle(string lpConsoleTitle);

	public static void StaticInit()
	{
		if (!GameManager.isHeadless)
		{
			return;
		}
		blockLog = true;
		File.Delete("restart.bat");
		File.Delete("restart");
		isWine = GetProcAddress(GetModuleHandle("ntdll.dll"), "wine_get_version") != IntPtr.Zero;
		cursorOffset = ((!isWine) ? 2 : 0);
		WebServer.restartWaitTime = ((!isWine) ? 1 : 70);
		hasScreenshot = File.Exists("Saved Data\\Cache\\Local\\server_screenshot.jpg");
		SetTitle("EmuVR Server " + GameManager.EMUVR_VERSION);
		oldOutput = Console.Out;
		if (!AttachConsole(uint.MaxValue))
		{
			AllocConsole();
		}
		defaultConsoleColor = Console.ForegroundColor;
		try
		{
			FileStream stream = new FileStream(new SafeFileHandle(GetStdHandle(-11), true), FileAccess.Write);
			Encoding aSCII = Encoding.ASCII;
			Console.SetOut(new StreamWriter(stream, aSCII)
			{
				AutoFlush = true
			});
		}
		catch (Exception ex)
		{
			UnityEngine.Debug.Log("Couldn't redirect output: " + ex.Message);
		}
		AudioListener.volume = 0f;
		Application.logMessageReceived += HandleLog;
		UnityEngine.Object.DontDestroyOnLoad(new GameObject("HeadlessManager").AddComponent<HeadlessManager>().gameObject);
		foreach (LogType value in Enum.GetValues(typeof(LogType)))
		{
			Application.SetStackTraceLogType(value, StackTraceLogType.None);
		}
	}

	private IEnumerator Start()
	{
		Log("\nLoading... Please wait until you see \"Server Started.\"\n", ConsoleColor.Gray, false);
		yield return new WaitForSeconds(2f);
		while (string.IsNullOrWhiteSpace(NetplayMenu.roomAddress) && !Application.isEditor)
		{
			yield return null;
		}
		while (true)
		{
			SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
			if (localPlayer != null && localPlayer.isReadyLobby)
			{
				break;
			}
			yield return null;
		}
		blockLog = false;
		if (!Settings.HeadlessDebug)
		{
			Console.Clear();
			Log("Loading...", ConsoleColor.Gray, false);
		}
		Log("Server Started.\n", ConsoleColor.White);
		Log("Room address:     " + NetplayMenu.roomAddress, ConsoleColor.White);
		Log("IP address:       " + NetplayMenu.ipAddress + ((Settings.ServerPort == 4700) ? "" : (":" + Settings.ServerPort)), ConsoleColor.White, false);
		if (!string.IsNullOrWhiteSpace(Settings.HeadlessCmdPassword))
		{
			if (Settings.HeadlessCmdPassword == Settings.HostPassword)
			{
				Log("Remote control is disabled because its password can't be the same as the room join password.");
				Settings.HeadlessCmdPassword = null;
			}
			else
			{
				Log(string.Format("Remote control:   http://{0}:{1}/cmd-{2}/", NetplayMenu.ipAddress.DefaultIfEmpty("localhost"), Settings.ServerPort, Settings.HeadlessCmdPassword), ConsoleColor.White, false);
				if (!string.IsNullOrWhiteSpace(NetplayMenu.ipAddress))
				{
					Log(string.Format("                  http://localhost:{0}/cmd-{1}/", Settings.ServerPort, Settings.HeadlessCmdPassword), ConsoleColor.White, false);
				}
			}
		}
		else
		{
			Log("Set a password to enable remote control.");
		}
		Log("\nUse \"help\" to list available commands.\n");
		NetworkManager.Password = Settings.HostPassword ?? "";
		NetworkManager.StartListen();
		StartCoroutine(SlowUpdate());
	}

	private void Update()
	{
		if (blockLog)
		{
			if (!Settings.HeadlessDebug)
			{
				Console.Clear();
				Log("Loading" + new string('.', Mathf.FloorToInt(Time.realtimeSinceStartup * 2f) % 3 + 1), ConsoleColor.Gray, false);
			}
		}
		else
		{
			if (!Console.KeyAvailable)
			{
				return;
			}
			ConsoleKeyInfo consoleKeyInfo = Console.ReadKey();
			if (consoleKeyInfo.Key == ConsoleKey.Enter)
			{
				ClearLine();
				Console.ForegroundColor = ConsoleColor.Green;
				Console.WriteLine(isWine ? inputString : ("> " + inputString));
				AppendLog("> " + inputString);
				if (!string.IsNullOrEmpty(inputString) && (inputBuffer.Count == 0 || inputBuffer[inputBuffer.Count - 1] != inputString))
				{
					inputBuffer.Add(inputString);
				}
				inputBufferIndex = inputBuffer.Count;
				string cmd = inputString;
				inputString = "";
				OnInputText(cmd);
				RedrawInputLine();
			}
			else if (consoleKeyInfo.Key == ConsoleKey.Backspace)
			{
				if (!string.IsNullOrEmpty(inputString))
				{
					inputString = inputString.Substring(0, inputString.Length - 1);
					RedrawInputLine(-1);
				}
			}
			else if (consoleKeyInfo.Key == ConsoleKey.Delete)
			{
				if (!string.IsNullOrEmpty(inputString))
				{
					int num = Console.CursorLeft - cursorOffset;
					if (num < inputString.Length)
					{
						inputString = inputString.Substring(0, num) + inputString.Substring(num + 1);
						RedrawInputLine();
					}
				}
			}
			else if (consoleKeyInfo.Key == ConsoleKey.Escape)
			{
				ClearLine();
				inputString = "";
				RedrawInputLine();
			}
			else if (consoleKeyInfo.Key == ConsoleKey.Home)
			{
				Console.CursorLeft = cursorOffset;
			}
			else if (consoleKeyInfo.Key == ConsoleKey.End)
			{
				Console.CursorLeft = inputString.Length + cursorOffset;
			}
			else if (consoleKeyInfo.Key == ConsoleKey.LeftArrow || consoleKeyInfo.Key == ConsoleKey.RightArrow)
			{
				if (!string.IsNullOrEmpty(inputString))
				{
					int num2 = ((consoleKeyInfo.Key != ConsoleKey.LeftArrow) ? 1 : (-1));
					Console.CursorLeft = Math.Min(inputString.Length + cursorOffset, Math.Max(Console.CursorLeft + num2, cursorOffset));
				}
			}
			else if ((consoleKeyInfo.Key == ConsoleKey.UpArrow || consoleKeyInfo.Key == ConsoleKey.DownArrow) && inputBuffer.Count > 0)
			{
				int num3 = ((consoleKeyInfo.Key != ConsoleKey.UpArrow) ? 1 : (-1));
				inputBufferIndex = Math.Min(inputBuffer.Count - 1, Math.Max(inputBufferIndex + num3, 0));
				inputString = inputBuffer[inputBufferIndex];
				RedrawInputLine();
				Console.CursorLeft = inputString.Length + cursorOffset;
			}
			else if (consoleKeyInfo.KeyChar != 0 && consoleKeyInfo.Key != ConsoleKey.Tab)
			{
				if (!string.IsNullOrEmpty(inputString) && inputString.Length > 1)
				{
					inputString = inputString.Insert(Console.CursorLeft - cursorOffset, consoleKeyInfo.KeyChar.ToString());
				}
				else
				{
					inputString += consoleKeyInfo.KeyChar;
				}
				RedrawInputLine(1);
			}
		}
	}

	private void LateUpdate()
	{
		if (shouldRedrawInputLine)
		{
			shouldRedrawInputLine = false;
			RedrawInputLine();
		}
	}

	private static IEnumerator SlowUpdate()
	{
		yield return null;
		if (Settings.HeadlessKillGamesTime > 0 && !string.IsNullOrEmpty(Settings.HeadlessReloadRoomTime))
		{
			reloadRoomTimes.Clear();
			string[] array = Settings.HeadlessReloadRoomTime.Split(',');
			for (int i = 0; i < array.Length; i++)
			{
				float num = ParseTime(array[i]);
				if (num >= 0f)
				{
					reloadRoomTimes.Add(num);
				}
			}
		}
		WaitForSeconds wait = new WaitForSeconds(1f);
		while (true)
		{
			yield return wait;
			if (!isWine && Settings.HeadlessKeepAlive > 0 && (Settings.HeadlessKeepAlive > 1 || SessionPlayer.PlayersCount > 0))
			{
				WindowManager.KeepAlive();
			}
			if (Settings.HeadlessKillGamesTime > 0)
			{
				if (SessionPlayer.PlayersCount < 1)
				{
					emptySeconds++;
				}
				else
				{
					emptySeconds = 0;
				}
				if (reloadRoomTimes.Count > 0)
				{
					float num2 = (float)DateTime.Now.TimeOfDay.TotalDays;
					foreach (float reloadRoomTime in reloadRoomTimes)
					{
						if (Mathf.Abs(num2 - reloadRoomTime) <= 4E-05f)
						{
							shouldReload = true;
						}
					}
				}
				if (emptySeconds >= Settings.HeadlessKillGamesTime * 60)
				{
					OnInputText(shouldReload ? "load" : "kill games");
					emptySeconds = 0;
					shouldReload = false;
				}
			}
			if (File.Exists("command.txt"))
			{
				try
				{
					string[] array2 = File.ReadAllLines("command.txt");
					if (array2.Length != 0 && !string.IsNullOrEmpty(array2[0]))
					{
						File.WriteAllText("command.txt", null);
						RemoteCmd(array2[0]);
					}
				}
				catch (Exception)
				{
				}
			}
			if (!hasScreenshot && SessionPlayer.PlayersCount > 0)
			{
				hasScreenshot = NetworkPlayer.RequestClientScreenshot();
			}
		}
	}

	public static void RemoteCmd(string cmd)
	{
		CoroutineManager.RunOnMainThread(() =>
		{
			OnInputText(cmd);
		});
	}

	private static void OnInputText(string cmd)
	{
		if (string.IsNullOrWhiteSpace(cmd) || blockLog)
		{
			return;
		}
		string[] array = cmd.Split(' ');
		if (array.Length == 0)
		{
			return;
		}
		switch (cmd)
		{
		case "help":
			Log(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat(string.Concat("" + "address:          Show this room's address.\n", "players:          List players in the room.\n"), "kick <index>:     Kick player.\n"), "kick all:         Kick all players.\n"), "ban <index>:      Ban player.\n"), "unban <index>:    Unban player.\n"), "bans:             List banned players.\n"), "visitors:         List all players who have visited you this session.\n"), "save:             Save room to current slot.\n"), "save <slot>:      Save room to slot number.\n"), "qsave <slot>:     Save room to slot number but do not assign as auto-loading.\n"), "load:             Load room from current slot.\n"), "load <slot>:      Load room from slot number.\n"), "season:           List available seasons.\n"), "season <index>:   Set season.\n"), "time <hh:mm>:     Set time.\n"), "time real:        Toggle real time clock mode.\n"), "light:            Switch lights.\n"), "games:            List currently running games.\n"), "kill games:       Turn off all consoles.\n"), "restart:          Restart server.\n"), "restart tcp:      Restart TCP server.\n"), "quit:             Shut down EmuVR.\n"));
			return;
		case "exit":
		case "quit":
			Log("Shutting down server.");
			Application.logMessageReceived -= HandleLog;
			Application.Quit();
			return;
		case "restart":
			if (Application.isEditor)
			{
				break;
			}
			Log("Restarting server.");
			Application.logMessageReceived -= HandleLog;
			NetworkManager.StopListen();
			CoroutineManager.Instance.Invoke(() =>
			{
				Application.Quit();
				if (isWine)
				{
					if (File.Exists("emuvr.sh"))
					{
						File.WriteAllText("restart", "");
					}
					else
					{
						File.WriteAllText("restart.bat", "cd \"" + Path.GetFullPath(".") + "\"\ntaskkill /F /IM retroarch.exe\nping 127.0.0.1 -w 1 -n 70 > nul\n" + Process.GetCurrentProcess().ProcessName + ".exe");
						Process.Start("restart.bat");
					}
				}
				else
				{
					Process.Start(Process.GetCurrentProcess().ProcessName + ".exe");
				}
			}, 1f);
			return;
		}
		switch (cmd)
		{
		case "restart tcp":
			WebServer.ServerRestart();
			return;
		case "address":
			Log(NetplayMenu.roomAddress);
			return;
		case "visitors":
			Log(ServerInfo.GetRecentVisitorsList());
			return;
		case "players":
			if (SessionPlayer.PlayersCount > 0)
			{
				Log(string.Format("Players: {0}{1}", SessionPlayer.PlayersCount, (Settings.MaxPlayers != 99) ? ("/" + Settings.MaxPlayers) : ""));
				{
					foreach (KeyValuePair<int, SessionPlayer> player2 in SessionPlayer.Players)
					{
						if (player2.Key > 0)
						{
							Log(player2.Key + " - " + player2.Value.playerName);
						}
					}
					return;
				}
			}
			Log("No players.");
			return;
		case "bans":
		{
			List<string[]> bannedList = NetworkManager.GetBannedList();
			if (bannedList.Count > 0)
			{
				for (int num = 0; num < bannedList.Count; num++)
				{
					Log(string.Format("{0}  -  {1}  -  {2}", num, bannedList[num][0], bannedList[num][1]));
				}
			}
			else
			{
				Log("No banned players.");
			}
			return;
		}
		}
		int result;
		if ((array[0] == "kick" || array[0] == "ban") && array.Length == 2 && int.TryParse(array[1], out result))
		{
			SessionPlayer player;
			if (result > 0 && SessionPlayer.Players.TryGetValue(result, out player))
			{
				CoroutineManager.Instance.Invoke(() =>
				{
					player.conn.Disconnect();
				}, 0.5f);
				if (array[0] == "kick")
				{
					NetworkManager.NetworkLog("You've been kicked from this room.", true, player.playerIndex);
					NetworkManager.NetworkLog(player.playerName + " was kicked.", true, player.playerIndex - 100);
				}
				else
				{
					NetworkManager.NetworkLog("You've been banned from this room. (My mom said we can't be friends anymore.)", true, result);
					NetworkManager.NetworkLog(player.playerName + " was banned.", true, result - 100);
					NetworkManager.BanPlayer(player);
				}
			}
			else
			{
				Log("Invalid player index.", ConsoleColor.Yellow);
			}
			return;
		}
		if (cmd == "kick all")
		{
			foreach (KeyValuePair<int, SessionPlayer> player3 in SessionPlayer.Players)
			{
				if (player3.Key > 0)
				{
					player3.Value.conn.Disconnect();
				}
			}
			return;
		}
		int result2;
		if (array[0] == "unban" && array.Length == 2 && int.TryParse(array[1], out result2) && result2 >= 0)
		{
			List<string[]> bannedList2 = NetworkManager.GetBannedList();
			if (result2 < bannedList2.Count)
			{
				string[] array2 = bannedList2[result2];
				NetworkManager.UnbanPlayer(array2[0], array2[2], array2[3]);
				Log(array2[0] + " was unbanned.");
			}
			else
			{
				Log("Invalid player index.", ConsoleColor.Yellow);
			}
			return;
		}
		if (array[0] == "save" || array[0] == "qsave" || array[0] == "load" || array[0] == "qload")
		{
			bool flag = array[0].Contains("save");
			int previousAutoLoadLevel = Settings.AutoLoadLevel;
			int result3 = -1;
			if ((array.Length == 2 && (!int.TryParse(array[1], out result3) || (flag && result3 <= 0))) || array.Length > 2)
			{
				Log("Invalid room save slot.", ConsoleColor.Yellow);
				return;
			}
			if (result3 >= 0)
			{
				Settings.AutoLoadLevel = result3;
			}
			if (flag)
			{
				if (Settings.AutoLoadLevel <= 0)
				{
					Log("Invalid room save slot.", ConsoleColor.Yellow);
					return;
				}
				LevelSerializer.Instance.Save(Settings.AutoLoadLevel);
				Log(string.Format("Saving room to slot {0}.", Settings.AutoLoadLevel));
				if (array[0] == "qsave")
				{
					Settings.AutoLoadLevel = previousAutoLoadLevel;
				}
				return;
			}
			blockLog = true;
			CoroutineManager.Instance.Invoke(() =>
			{
				blockLog = false;
				if (!Settings.HeadlessDebug)
				{
					Console.Clear();
				}
				if (Settings.AutoLoadLevel > 0)
				{
					Log(string.Format("Room {0} loaded.", Settings.AutoLoadLevel));
				}
				else
				{
					Log("Default room loaded.");
				}
			}, 0.5f);
			if (array[0] == "qload")
			{
				CoroutineManager.Instance.Invoke(() =>
				{
					Settings.AutoLoadLevel = previousAutoLoadLevel;
				}, 0.6f);
			}
			Console.ForegroundColor = defaultConsoleColor;
			LevelManager.ReloadLevel();
			return;
		}
		if (cmd == "season")
		{
			Log("0 - Auto\n1 - Summer\n2 - Fall\n3 - Fall (Halloween)\n4 - Winter\n5 - Winter (Christmas)");
			return;
		}
		int result4;
		if (array[0] == "season" && array.Length == 2 && int.TryParse(array[1], out result4))
		{
			if (result4 >= 0 && result4 <= 5)
			{
				SeasonManager.SetSeason(result4);
			}
			else
			{
				Log("Invalid season.", ConsoleColor.Yellow);
			}
			return;
		}
		if (array[0] == "time" && array.Length == 2)
		{
			if (array[1] == "real")
			{
				TimeManager.RealTime = !TimeManager.RealTime;
				Log("Real time clock mode: " + (TimeManager.RealTime ? "On" : "Off"));
				return;
			}
			float num2 = ParseTime(array[1]);
			if (num2 >= 0f)
			{
				TimeManager.RealTime = false;
				TimeManager.Time = num2;
			}
			else
			{
				Log("Invalid time.", ConsoleColor.Yellow);
			}
			return;
		}
		if (cmd == "light" && (bool)FanController.Instance)
		{
			FanController instance = FanController.Instance;
			instance.LightEnabled = !instance.LightEnabled;
			return;
		}
		switch (cmd)
		{
		case "games":
		{
			foreach (Retroarch retroarch in Retroarch.retroarchList)
			{
				if (retroarch.isRunning)
				{
					Log(retroarch.game.media + " | " + retroarch.game.name);
				}
			}
			break;
		}
		case "kill games":
		{
			Retroarch.CloseAll();
			ScreenController[] array3 = UnityEngine.Object.FindObjectsOfType<ScreenController>();
			foreach (ScreenController screenController in array3)
			{
				if (screenController.tvOn)
				{
					screenController.TVToggle(false);
				}
			}
			break;
		}
		case "screenshot":
			NetworkPlayer.RequestClientScreenshot();
			break;
		default:
			Log("Invalid command: " + cmd, ConsoleColor.Yellow);
			break;
		}
	}

	private static float ParseTime(string time)
	{
		float result = -1f;
		int result2;
		if (int.TryParse(time, out result2))
		{
			if (result2 < 24)
			{
				result = (float)result2 / 24f;
			}
		}
		else
		{
			string[] array = time.Split(':');
			int result3;
			int result4;
			if (array.Length == 2 && int.TryParse(array[0], out result3) && result3 < 24 && int.TryParse(array[1], out result4) && result4 < 60)
			{
				result = (float)(result3 % 24) / 24f + (float)(result4 % 60) / 60f / 24f;
			}
		}
		return result;
	}

	private static void RedrawInputLine(int offset = 0)
	{
		if (!blockLog)
		{
			int cursorLeft = Console.CursorLeft;
			if (Console.CursorLeft > 0)
			{
				ClearLine();
			}
			Console.ForegroundColor = ConsoleColor.Green;
			Console.Write(isWine ? inputString : ("> " + inputString));
			if (!string.IsNullOrEmpty(inputString))
			{
				Console.CursorLeft = Math.Min(inputString.Length + cursorOffset, Math.Max(cursorLeft + offset, cursorOffset));
			}
			Console.ForegroundColor = defaultConsoleColor;
		}
	}

	private static void ClearLine()
	{
		Console.CursorLeft = 0;
		Console.Write(new string(' ', Console.BufferWidth - 1));
		Console.CursorLeft = 0;
	}

	private static void ClearInput()
	{
		inputString = "";
	}

	private static void HandleLog(string text, string stackTrace, LogType type)
	{
		ClearInput();
		AppendLog(text);
		shouldRedrawInputLine = true;
	}

	public static void Log(string text, ConsoleColor? color = null, bool appendLog = true)
	{
		Console.ForegroundColor = color ?? defaultConsoleColor;
		if (Console.CursorLeft > 0)
		{
			ClearLine();
		}
		Console.WriteLine(text);
		RedrawInputLine();
		if (appendLog)
		{
			AppendLog(text);
		}
	}

	private static void AppendLog(string text)
	{
		if (text.Contains("Global Illumination requires") || text.Contains("Render Texture"))
		{
			return;
		}
		try
		{
			if (string.IsNullOrEmpty(logFilePath))
			{
				logFilePath = Path.GetFullPath("Saved Data\\headless_log.txt");
				File.AppendAllText(logFilePath, "\n\n------------------------------------\n------------------------------------\n[ " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss") + " ]\n\nStarting EmuVR Headless Server.\r\nDebug error messages are expected (but harmless) from running this with completely disabled graphics.\r\n\r\n");
			}
			if (lastLogDay != DateTime.Now.DayOfYear)
			{
				lastLogDay = DateTime.Now.DayOfYear;
				File.AppendAllText(logFilePath, string.Format("\r\n\r\n[ {0:yyyy-MM-dd} ]\r\n\r\n", DateTime.Now));
			}
			File.AppendAllText(logFilePath, text + "\r\n");
		}
		catch (Exception)
		{
		}
	}

	private static void SetTitle(string strName)
	{
		SetConsoleTitle(strName);
	}

	private void OnApplicationQuit()
	{
		Log(string.Format("Uptime: {0} |  Max Concurrent Players: {1}", (Time.realtimeSinceStartup / 3600f).ToString("f3"), Math.Max(Analytics.maxHostNetplayPlayers - 1, 0)));
	}

	private void OnDestroy()
	{
		Console.Clear();
		Log("Shutting down EmuVR...");
		Console.SetOut(oldOutput);
		FreeConsole();
		Application.Quit();
	}
}
