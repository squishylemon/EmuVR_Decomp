using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using UnityEngine;

public class Analytics
{
	public static int gamesCount = 0;

	public static int mediaCount = 0;

	public static bool xinput = false;

	public static string handControllers = "None";

	public static bool lightGun = false;

	public static int maxHostNetplayPlayers = 0;

	public static int maxClientNetplayPlayers = 0;

	public static bool zapperCheater = false;

	public static bool discoBall = false;

	public static bool blackout = false;

	private static List<string> systems = new List<string>();

	private static List<string> netplaySystems = new List<string>();

	public static void Send()
	{
		if (Application.isEditor || Settings.IgnoreAnalytics)
		{
			return;
		}
		string value = ((Settings.RandomEvents == 0) ? "Nothing" : ((Settings.RandomEvents != 1) ? "Spooky" : "Normal"));
		string text = "Desktop";
		string text2 = "Desktop";
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			text = "Oculus";
			text2 = "Oculus Rift";
			IEnumerable<int> source = OVRPlugin.systemDisplayFrequenciesAvailable.Select((float item) => Mathf.RoundToInt(item));
			if (source.Contains(80))
			{
				text2 = "Oculus Rift S";
			}
			else if (source.Contains(90))
			{
				if (PlayerVRSetup.virtualDesktopInjected)
				{
					text2 = "Oculus Quest 2";
				}
				else
				{
					bool flag = false;
					float num = 0f;
					float num2 = 0f;
					for (int num3 = 0; num3 < 4; num3++)
					{
						if (!OVRManager.tracker.GetPresent(num3) || !OVRManager.tracker.GetPoseValid(num3) || OVRManager.tracker.GetFrustum(num3).fov.x == 0f)
						{
							flag = true;
							break;
						}
						num += Mathf.Abs(OVRManager.tracker.GetPose(num3).position.x);
						num2 += Mathf.Abs(OVRManager.tracker.GetPose(num3).position.z);
					}
					text2 = ((flag || num != 4f || num2 != 4f) ? "Oculus Rift CV1" : "Oculus Quest 2");
				}
			}
			else if (source.Contains(72))
			{
				text2 = "Oculus Quest";
			}
			if (PlayerVRSetup.virtualDesktopInjected)
			{
				text2 += " (Virtual Desktop)";
			}
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			text = "SteamVR";
			text2 = SteamVR.instance.hmd_ModelNumber;
		}
		Dictionary<string, object> dictionary = new Dictionary<string, object>();
		dictionary.Add("version", GameManager.EMUVR_VERSION.Split('a')[0]);
		dictionary.Add("gpu_name", SystemInfo.graphicsDeviceName);
		dictionary.Add("gpu_vendor", SystemInfo.graphicsDeviceVendor);
		dictionary.Add("mode", text);
		if (PlayerVRSetup.VREnabled)
		{
			dictionary.Add("device", text2);
			dictionary.Add("controllers", (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus) ? "Oculus Touch" : handControllers);
		}
		dictionary.Add("xinput", xinput);
		dictionary.Add("games", gamesCount);
		dictionary.Add("system", mediaCount);
		if (zapperCheater)
		{
			dictionary.Add("random_events", "zapper_cheater");
		}
		if (discoBall)
		{
			dictionary.Add("random_events", "disco_ball");
		}
		if (blackout)
		{
			dictionary.Add("random_events", "blackout");
		}
		new Dictionary<string, object>
		{
			{ "spooky", value },
			{
				"movement",
				Settings.TeleportMode ? "Teleport" : "Smooth"
			},
			{
				"rotation",
				Settings.SmoothRotation ? "Smooth" : "Snap"
			},
			{
				"hand_phys",
				Settings.AltHandPhysics
			},
			{ "light_gun", lightGun }
		};
		Dictionary<string, object> dictionary2 = new Dictionary<string, object>();
		dictionary2.Add("netplay", maxHostNetplayPlayers > 1 || maxClientNetplayPlayers > 1);
		if (maxHostNetplayPlayers > 1)
		{
			dictionary2.Add("net_players", maxHostNetplayPlayers);
		}
		if (maxClientNetplayPlayers > 1)
		{
			dictionary2.Add("net_players_client", maxClientNetplayPlayers);
		}
		Debug.Log("\n--------------------\nMode: " + text + ((text == "Desktop") ? "" : ("\nDevice: " + text2)) + "\nShutdown Complete.");
	}

	public static void SendSystem(string system)
	{
		if (!Application.isEditor && !Settings.IgnoreAnalytics && !string.IsNullOrEmpty(system))
		{
			system = Regex.Replace(system, " \\(.*\\)", "");
			if (!systems.Contains(system))
			{
				systems.Add(system);
			}
			if (SessionPlayer.PlayersCount > 0 && !netplaySystems.Contains(system))
			{
				netplaySystems.Add(system);
			}
		}
	}
}
