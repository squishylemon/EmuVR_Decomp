using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using UnityEngine;

public class ServerInfo
{
	[Serializable]
	public class SessionData
	{
		public string version;

		public string room_code;

		public string host_name;

		public bool has_password;

		public int player_count;

		public int max_players;

		public float uptime;
	}

	[Serializable]
	public class PersistentData
	{
		public float uptime;

		public float max_uptime;

		public int max_concurrent_players;

		public int visitors_count;

		public List<Visitor> visitors = new List<Visitor>();
	}

	[Serializable]
	public class Game
	{
		public string media;

		public string title;

		public string crc;
	}

	[Serializable]
	public class GamesList
	{
		public List<Game> games_list;
	}

	[Serializable]
	public class Visitor
	{
		public string name;

		public int matching_games = -1;

		public string date;

		public string id;

		[NonSerialized]
		public long time;
	}

	private static bool isHeadless = GameManager.isHeadless;

	private static string serverStatsPath = Path.GetFullPath("Saved Data/server_stats.json");

	private static long startTime;

	private static float previousUptime;

	private static GamesList gamesList;

	public static List<Visitor> sessionVisitors = new List<Visitor>();

	public static int recent_visitors_count;

	public static string time_of_day;

	public static int max_concurrent_players_session;

	public static List<Game> playing_games = new List<Game>();

	public static PersistentData persistentData = new PersistentData();

	public static SessionData sessionData = new SessionData();

	public static void Init()
	{
		startTime = DateTime.Now.Ticks / 10000000;
		sessionData.version = GameManager.EMUVR_VERSION;
		if (File.Exists(serverStatsPath))
		{
			persistentData = JsonUtility.FromJson<PersistentData>(File.ReadAllText(serverStatsPath, Encoding.UTF8));
		}
		previousUptime = persistentData.uptime;
		if (isHeadless)
		{
			CoroutineManager.Start(UpdateUptime());
		}
	}

	private static void SavePersistentData()
	{
		if (!isHeadless)
		{
			return;
		}
		CoroutineManager.Instance.Invoke(() =>
		{
			try
			{
				File.WriteAllText(serverStatsPath, JsonUtility.ToJson(persistentData, true));
			}
			catch (Exception)
			{
			}
		}, 0f);
	}

	public static void Update()
	{
		try
		{
			sessionData.room_code = NetplayMenu.roomAddress;
			sessionData.host_name = NetworkManager.ServerName;
			sessionData.has_password = !string.IsNullOrEmpty(NetworkManager.Password);
			sessionData.player_count = SessionPlayer.PlayersCount;
			sessionData.uptime = (float)(DateTime.Now.Ticks / 10000000 - startTime) / 3600f;
			sessionData.max_players = ((Settings.MaxPlayers == 99) ? (-1) : Settings.MaxPlayers);
			max_concurrent_players_session = Math.Max(Analytics.maxHostNetplayPlayers - (isHeadless ? 1 : 0), 0);
			TimeSpan timeSpan = TimeSpan.FromDays(TimeManager.Time);
			time_of_day = timeSpan.Hours.ToString("00") + ":" + timeSpan.Minutes.ToString("00");
			long num = DateTime.Now.Ticks / 10000000 - 259200;
			recent_visitors_count = 0;
			foreach (Visitor sessionVisitor in sessionVisitors)
			{
				if (sessionVisitor.time > num)
				{
					recent_visitors_count++;
				}
			}
			playing_games.Clear();
			foreach (Retroarch retroarch in Retroarch.retroarchList)
			{
				if (retroarch.isRunning)
				{
					playing_games.Add(new Game
					{
						media = retroarch.game.media,
						title = retroarch.game.name,
						crc = ((retroarch.game.crc == "00000000|crc" || retroarch.game.crc == "DETECT|crc" || retroarch.game.core == "ffmpeg_libretro") ? "" : retroarch.game.crc.Replace("|crc", "").Replace("|serial", ""))
					});
				}
			}
		}
		catch (Exception ex)
		{
			Debug.Log(ex.Message);
		}
	}

	private static IEnumerator UpdateUptime()
	{
		WaitForSeconds wait = new WaitForSeconds(300f);
		while (true)
		{
			float num = (float)(DateTime.Now.Ticks / 10000000 - startTime) / 3600f;
			persistentData.uptime = previousUptime + num;
			if (persistentData.max_uptime < num)
			{
				persistentData.max_uptime = num;
			}
			SavePersistentData();
			yield return wait;
		}
	}

	public static string GetSessionDataJson()
	{
		Update();
		if (sessionData == null)
		{
			return string.Empty;
		}
		return JsonUtility.ToJson(sessionData);
	}

	public static void UpdateMaxConcurrentPlayers()
	{
		if (isHeadless && persistentData.max_concurrent_players < Analytics.maxHostNetplayPlayers - 1)
		{
			persistentData.max_concurrent_players = Analytics.maxHostNetplayPlayers - 1;
			SavePersistentData();
		}
	}

	public static void UpdateVisitor(SessionPlayer player, int matchingGames = -1)
	{
		Visitor visitor = sessionVisitors.FirstOrDefault((Visitor v) => v.id == player.deviceIdentifier);
		if (visitor != null)
		{
			sessionVisitors.Remove(visitor);
		}
		else
		{
			visitor = new Visitor();
		}
		visitor.name = player.playerName;
		visitor.matching_games = ((matchingGames >= 0) ? matchingGames : visitor.matching_games);
		visitor.date = DateTime.Now.ToString("yyyyMMdd_HHmmss");
		visitor.time = DateTime.Now.Ticks / 10000000;
		visitor.id = player.deviceIdentifier;
		sessionVisitors.Add(visitor);
		if (isHeadless)
		{
			persistentData.visitors.RemoveAll((Visitor v) => v.id == player.deviceIdentifier);
			persistentData.visitors.Add(visitor);
			persistentData.visitors_count = persistentData.visitors.Count;
			SavePersistentData();
		}
	}

	public static string GetRecentVisitorsList()
	{
		long num = DateTime.Now.Ticks / 10000000 - 259200;
		StringBuilder stringBuilder = new StringBuilder();
		recent_visitors_count = 0;
		foreach (Visitor sessionVisitor in sessionVisitors)
		{
			if (sessionVisitor.time > num)
			{
				stringBuilder.AppendLine(string.Format("<tr><td>{0}</td><td>{1}</td></tr>", sessionVisitor.name, Math.Max(0, sessionVisitor.matching_games)));
				recent_visitors_count++;
			}
		}
		if (recent_visitors_count > 0)
		{
			stringBuilder.Insert(0, "<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"padding: 0.2em 0.8em;\">Player Name</th><th style=\"padding: 0.2em 0.8em;\">Matching Games</th></tr>\n");
			stringBuilder.AppendLine("</table>");
		}
		else
		{
			stringBuilder.AppendLine("<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"padding: 0.2em 0.8em;\">No visitors in the last 72 hours.</th></table>");
		}
		return stringBuilder.ToString();
	}

	public static string GetGamesList()
	{
		try
		{
			if (gamesList == null)
			{
				gamesList = new GamesList();
				gamesList.games_list = new List<Game>();
				foreach (string item in GamesManager.FindScannedMedia())
				{
					foreach (global::Game item2 in GamesManager.FindGamesOfMedium(item))
					{
						gamesList.games_list.Add(new Game
						{
							media = item,
							title = item2.name,
							crc = ((item2.crc == "00000000|crc" || item2.crc == "DETECT|crc" || item2.core == "ffmpeg_libretro") ? "" : item2.crc.Replace("|crc", "").Replace("|serial", ""))
						});
					}
				}
			}
			return JsonUtility.ToJson(gamesList);
		}
		catch (Exception ex)
		{
			Debug.Log(ex.Message);
		}
		return string.Empty;
	}
}
