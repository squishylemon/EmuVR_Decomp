using System;
using System.Collections.Generic;
using System.Text;
using LiteNetLib;
using Mirror.LiteNetLib4Mirror;
using UnityEngine;

public class WebInterface
{
	private static bool inited;

	private static StringBuilder html = new StringBuilder();

	private static StringBuilder rowBuilder = new StringBuilder();

	private static StringBuilder dropdownBuilder = new StringBuilder();

	private static void Init()
	{
		if (!inited)
		{
			inited = true;
		}
	}

	public static string GetWebInterface()
	{
		Init();
		ServerInfo.Update();
		html.Clear();
		html.AppendLine("<html>\n<body onload=\"window.history.replaceState(null, null, '/cmd-" + Settings.HeadlessCmdPassword + "/'); document.title = '" + ServerInfo.sessionData.host_name.Replace("'", "\\'") + " - EmuVR';\">\n<!--beforeResponse-->");
		html.AppendLine("<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\" style=\"float: left;margin: 0 10px 10px 0;\"><tbody><tr><th style=\"min-width: 400px;\" colspan=\"2\">Info</th></tr>");
		html.AppendLine(WriteRow("Host Name", ServerInfo.sessionData.host_name));
		html.AppendLine(WriteRow("Address", ServerInfo.sessionData.room_code));
		if (ServerInfo.sessionData.has_password)
		{
			html.AppendLine(WriteRow("Has Password", "True"));
		}
		if (NetworkManager.ServerIsHeadless)
		{
			html.AppendLine(WriteRow("Uptime (Session / Total)", string.Format("{0} / {1} hours", ServerInfo.sessionData.uptime.ToString("f1"), Mathf.RoundToInt(ServerInfo.persistentData.uptime))));
		}
		else
		{
			html.AppendLine(WriteRow("Uptime (Session)", ServerInfo.sessionData.uptime.ToString("f1") + " hours"));
		}
		if (ServerInfo.sessionData.max_players < 0)
		{
			html.AppendLine(WriteRow("Players", ServerInfo.sessionData.player_count));
		}
		else
		{
			html.AppendLine(WriteRow("Players (Current / Max)", string.Format("{0} / {1}", ServerInfo.sessionData.player_count, ServerInfo.sessionData.max_players)));
		}
		if (NetworkManager.ServerIsHeadless)
		{
			html.AppendLine(WriteRow("Max Concurrent Players (Session / Total)", string.Format("{0} / {1}", ServerInfo.max_concurrent_players_session, ServerInfo.persistentData.max_concurrent_players)));
		}
		else
		{
			html.AppendLine(WriteRow("Max Concurrent Players (Session)", string.Format("{0}", ServerInfo.max_concurrent_players_session)));
		}
		if (NetworkManager.ServerIsHeadless)
		{
			html.AppendLine(WriteRow("Visitors (72h / Session / Total)", string.Format("{0} / {1} / {2}", ServerInfo.recent_visitors_count, ServerInfo.sessionVisitors.Count, ServerInfo.persistentData.visitors.Count)));
		}
		else
		{
			html.AppendLine(WriteRow("Visitors (72h / Session)", string.Format("{0} / {1}", ServerInfo.recent_visitors_count, ServerInfo.sessionVisitors.Count)));
		}
		html.AppendLine(WriteRow("Time of Day", ServerInfo.time_of_day));
		html.AppendLine(WriteRow("Version", ServerInfo.sessionData.version));
		html.AppendLine("</table>");
		html.AppendLine(string.Format("<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th>Screenshot</th></tr><tr><td><img style=\"width: 384px; height: 256px;\" src=\"/Saved Data/Cache/Local/server_screenshot.jpg?{0}\"></td></tr><tr><td>{1}</td></tr></tbody></table>", DateTimeOffset.UtcNow.ToUnixTimeSeconds(), WriteButton("Refresh (Needs at least 1 player)", "screenshot")));
		html.AppendLine("<br style=\"clear: both;\">");
		if (SessionPlayer.PlayersCount > 0)
		{
			html.AppendLine("<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"padding: 0.2em 0.8em;\">Player Name</th><th style=\"padding: 0.2em 0.8em;\">Matching Games</th><th style=\"padding: 0.2em 0.8em;\">Ping</th><th colspan=\"2\"></th></tr>");
			foreach (KeyValuePair<int, SessionPlayer> player in SessionPlayer.Players)
			{
				if (player.Key <= 0 && NetworkManager.ServerIsHeadless)
				{
					continue;
				}
				string text = "";
				try
				{
					NetPeer[] peers = LiteNetLib4MirrorServer.Peers;
					int? obj;
					if (peers == null)
					{
						obj = null;
					}
					else
					{
						NetPeer obj2 = peers[player.Value.conn.connectionId];
						obj = ((obj2 != null) ? new int?(obj2.Ping) : ((int?)null)) * 2;
					}
					text = (obj ?? 0) + " ms";
				}
				catch (Exception)
				{
				}
				if (player.Key == 0)
				{
					html.AppendLine("<tr><td>" + player.Value.playerName + "</td><td></td><td></td><td colspan=\"2\"></td></tr>");
					continue;
				}
				html.AppendLine(WriteRow(player.Value.playerName, GamesManager.PlayerMatchingGamesCount(player.Key), text, WriteButton("Kick", string.Format("kick {0}", player.Key)), WriteButton("Ban", string.Format("ban {0}", player.Key))));
			}
			html.AppendLine("</table>");
		}
		if (ServerInfo.playing_games.Count > 0)
		{
			html.AppendLine("<br/><table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"min-width: 400px;\" colspan=\"4\">Games Being Played</th></tr>");
			html.AppendLine("<tr><th style=\"padding: 0.2em 0.8em;\">System</th><th>Title</th><th>CRC</th><th style=\"padding: 0.2em 0.8em;\">Players With Game</th></tr>");
			foreach (ServerInfo.Game playing_game in ServerInfo.playing_games)
			{
				html.AppendLine(WriteRow(playing_game.media, playing_game.title, playing_game.crc, string.Format("{0} / {1}", GamesManager.PlayersWithGame(playing_game.crc), ServerInfo.sessionData.player_count)));
			}
			html.AppendLine("</table>");
		}
		int autoLoadLevel = Settings.AutoLoadLevel;
		dropdownBuilder.Clear();
		dropdownBuilder.Append("<select style=\"width: 100%;\" name=\"{0}\" id=\"{0}\">");
		dropdownBuilder.Append("<option value=\"0\" {1}>Default Room</option>");
		for (int i = 1; i < 100; i++)
		{
			dropdownBuilder.Append(string.Format("<option value=\"{0}\"{1}>{2} {3}</option>", i, (i == autoLoadLevel) ? " selected" : "", i.ToString("00"), LevelSerializer.GetSlotDate(i)));
		}
		dropdownBuilder.Append("</select>");
		string format = dropdownBuilder.ToString();
		autoLoadLevel = Math.Max(0, SeasonManager.SavedSeason);
		List<string> list = new List<string> { "Auto", "Summer", "Fall", "Fall (Halloween)", "Winter", "Winter (Christmas)" };
		dropdownBuilder.Clear();
		dropdownBuilder.Append("<select style=\"width: 100%;\" name=\"season\" id=\"season\">");
		for (int j = 0; j < list.Count; j++)
		{
			dropdownBuilder.Append(string.Format("<option value=\"{0}\"{1}>{2}</option>", j, (j == autoLoadLevel) ? " selected" : "", list[j]));
		}
		dropdownBuilder.Append("</select>");
		string text2 = dropdownBuilder.ToString();
		dropdownBuilder.Clear();
		dropdownBuilder.Append("<select style=\"width: 100%;\" name=\"time\" id=\"time\">");
		for (int k = 0; k < 24; k++)
		{
			for (int l = 0; l < 4; l++)
			{
				float num = (float)k / 24f + (float)l / 96f;
				float num2 = TimeManager.Time - num;
				string text3 = k.ToString("00") + ":" + (l * 15).ToString("00");
				dropdownBuilder.Append("<option value=\"" + text3 + "\"" + ((num2 >= 0f && num2 <= 0.01042f) ? " selected" : "") + ">" + text3 + "</option>");
			}
		}
		dropdownBuilder.Append("</select>");
		string text4 = dropdownBuilder.ToString();
		dropdownBuilder.Clear();
		dropdownBuilder.Append("<select style=\"width: 100%;\" name=\"unban\" id=\"unban\">");
		dropdownBuilder.Append("<option value=\"-1\" selected disabled hidden></option>");
		List<string[]> bannedList = NetworkManager.GetBannedList();
		for (int m = 0; m < bannedList.Count; m++)
		{
			dropdownBuilder.Append(string.Format("<option value=\"{0}\">{1}  -  {2}</option>", m, bannedList[m][0], bannedList[m][1]));
		}
		dropdownBuilder.Append("</select>");
		string text5 = dropdownBuilder.ToString();
		html.AppendLine("<br/><table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"min-width: 400px;\" colspan=\"3\">Commands</th></tr>");
		html.AppendLine(WriteRow(WriteButton("Save", "save"), (Settings.AutoLoadLevel > 0) ? Settings.AutoLoadLevel.ToString("00") : null, "Save room to current slot"));
		html.AppendLine(WriteRow(WriteButton("Save", "save", true), string.Format(format, "save", "disabled"), "Save room to chosen slot number"));
		html.AppendLine(WriteRow(WriteButton("Quick Save", "qsave", true), string.Format(format, "qsave", "disabled"), "Save room to chosen slot number but do not assign as auto-loading"));
		html.AppendLine(WriteRow(WriteButton("Load", "load"), (Settings.AutoLoadLevel > 0) ? Settings.AutoLoadLevel.ToString("00") : "Default Room", "Load room from current slot"));
		html.AppendLine(WriteRow(WriteButton("Load", "load", true), string.Format(format, "load", null), "Load room from chosen slot number"));
		html.AppendLine(WriteRow(WriteButton("Quick Load", "qload", true), string.Format(format, "qload", null), "Load room from chosen slot number but do not assign as auto-loading"));
		html.AppendLine(WriteRow(WriteButton("Set Season", "season", true), text2, "Set season"));
		html.AppendLine(WriteRow(WriteButton("Set Time", "time", true), text4, "Set time of day"));
		html.AppendLine(WriteRow(WriteButton("Real Time Clock", "time real"), TimeManager.RealTime ? "On" : "Off", "Toggle real time clock mode"));
		StringBuilder stringBuilder = html;
		object[] obj3 = new object[3]
		{
			WriteButton("Lights", "light"),
			null,
			null
		};
		FanController instance = FanController.Instance;
		obj3[1] = (((object)instance != null && instance.LightEnabled) ? "On" : "Off");
		obj3[2] = "Switch lights";
		stringBuilder.AppendLine(WriteRow(obj3));
		html.AppendLine(WriteRow(WriteButton("Kill Games", "kill games"), null, "Turn off all consoles"));
		html.AppendLine(WriteRow(WriteButton("Kick All", "kick all"), null, "Kick all players"));
		html.AppendLine(WriteRow(WriteButton("Unban", "unban", true), text5, "Unban selected player"));
		html.AppendLine(WriteRow(WriteButton("List Visitors", "visitors"), null, "List all players who have visited you this session in the last 72 hours"));
		html.AppendLine(WriteRow(WriteButton("Restart Server", "restart"), null, "Restart server"));
		html.AppendLine(WriteRow(WriteButton("Shut down", "quit"), null, "Shut down server"));
		html.AppendLine("</table>\n</body>\n</html>");
		return html.ToString();
	}

	private static string WriteRow(params object[] list)
	{
		rowBuilder.Clear();
		rowBuilder.Append("<tr>");
		foreach (object arg in list)
		{
			rowBuilder.Append(string.Format("<td>{0}</td>", arg));
		}
		rowBuilder.Append("</tr>");
		return rowBuilder.ToString();
	}

	private static string WriteButton(string label, string cmd, bool hasDropdown = false)
	{
		if (hasDropdown)
		{
			return "<button style=\"width: 100%;\" onclick=\"let drop = document.getElementById('" + cmd + "'); location.href='/cmd-" + Settings.HeadlessCmdPassword + "/" + cmd + " ' + drop.options[drop.selectedIndex].value;\" type=\"button\">" + label + "</button>";
		}
		return "<button style=\"width: 100%;\" onclick=\"location.href = '/cmd-" + Settings.HeadlessCmdPassword + "/" + cmd + "'\" type=\"button\">" + label + "</button>";
	}
}
