using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;

/// <summary>
/// Plays the game in the editor, exercises the main features and writes screenshots and a report to Game/Logs/SmokeTest.
/// Command line: Unity.exe -projectPath Game -executeMethod EmuVRSmokeTest.RunAndExit (not in batch mode: the game needs a rendered view).
/// </summary>
[InitializeOnLoad]
public static partial class EmuVRSmokeTest
{
	private const string ActiveKey = "EmuVRSmokeTest.Active";

	private const string ExitKey = "EmuVRSmokeTest.Exit";

	private const string ResultKey = "EmuVRSmokeTest.Result";

	private const string VRKey = "EmuVRSmokeTest.VR";

	private static string OutputDir => SessionState.GetBool(VRKey, false) ? "Logs/SmokeTestVR" : "Logs/SmokeTest";

	private static Session session;

	static EmuVRSmokeTest()
	{
		// Starts listening before the first scene wakes up, so start-up errors count too.
		if (EditorApplication.isPlayingOrWillChangePlaymode && SessionState.GetBool(ActiveKey, false))
		{
			session = new Session();
			Application.logMessageReceived += session.OnLog;
		}
		EditorApplication.playModeStateChanged += OnPlayModeChanged;
	}

	[DllImport("KlakSpout")]
	private static extern IntPtr GetRenderEventFunc();

	[MenuItem("EmuVR/Run Smoke Test")]
	public static void Run()
	{
		SessionState.SetBool(VRKey, false);
		StartTest();
	}

	private static void StartTest()
	{
		if (!EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo())
		{
			return;
		}
		Directory.CreateDirectory(OutputDir);
		EditorSceneManager.OpenScene(EditorBuildSettings.scenes[0].path);
		SessionState.SetBool(ActiveKey, true);
		EditorApplication.EnterPlaymode();
	}

	public static void RunAndExit()
	{
		SessionState.SetBool(ExitKey, true);
		Run();
	}

	private static void OnPlayModeChanged(PlayModeStateChange change)
	{
		if (change == PlayModeStateChange.EnteredPlayMode && SessionState.GetBool(ActiveKey, false))
		{
			SessionState.EraseBool(ActiveKey);
			GameObject runner = new GameObject("Smoke Test");
			UnityEngine.Object.DontDestroyOnLoad(runner);
			runner.AddComponent<CoroutineHost>().StartCoroutine(SessionState.GetBool(VRKey, false) ? session.PlayVR() : session.Play());
		}
		else if (change == PlayModeStateChange.EnteredEditMode && SessionState.GetBool(VRKey, false))
		{
			SessionState.EraseBool(VRKey);
			SetMockHeadset(false);
		}
		if (change == PlayModeStateChange.EnteredEditMode && SessionState.GetInt(ResultKey, -1) >= 0)
		{
			int result = SessionState.GetInt(ResultKey, 1);
			SessionState.EraseInt(ResultKey);
			EditorApplication.Exit(result);
		}
	}

	private sealed class CoroutineHost : MonoBehaviour { }

	private sealed partial class Session
	{
		private readonly List<string> report = new List<string>();

		private readonly Dictionary<string, int> errors = new Dictionary<string, int>();

		private bool failed;

		public IEnumerator Play()
		{
			float start = Time.realtimeSinceStartup;
			while (!LevelManager.IsInitedOnce && Time.realtimeSinceStartup < start + 60f)
			{
				yield return null;
			}
			Check("Room loaded", LevelManager.IsInitedOnce);
			yield return new WaitForSecondsRealtime(5f);
			int firstFrame = Time.frameCount;
			yield return new WaitForSecondsRealtime(1f);
			Check("Frames advance (" + (Time.frameCount - firstFrame) + " in 1 s)", Time.frameCount - firstFrame > 10);

			foreach (LightSwitch lightSwitch in UnityEngine.Object.FindObjectsByType<LightSwitch>())
			{
				lightSwitch.fanController.LightEnabled = true;
			}
			yield return new WaitForSecondsRealtime(3f);
			Quaternion rotation = PlayerVRSetup.PlayerCamera.transform.rotation;
			for (int i = 0; i < 4; i++)
			{
				yield return Capture("room_" + i, Quaternion.Euler(10f, i * 90f, 0f));
			}
			PlayerVRSetup.PlayerCamera.transform.rotation = rotation;

			MainMenu menu = UnityEngine.Object.FindAnyObjectByType<MainMenu>();
			Check("Main menu exists", menu != null);
			if (menu != null)
			{
				menu.SetVisible(true);
				yield return new WaitForSecondsRealtime(2f);
				Check("Main menu opens", menu.GetComponentInChildren<Canvas>() != null);
				yield return Capture("menu", null);
				int page = 0;
				foreach (TabButton tab in menu.GetComponentsInChildren<TabButton>())
				{
					Try("Tab " + tab.name, () => tab.SetSelected(true));
					yield return new WaitForSecondsRealtime(0.7f);
					yield return Capture("tab_" + page++, null);
				}
				menu.SetVisible(false);
			}

			List<Prop> systemProps = PropManager.GetProps("_systems").FindAll(prop => prop.prefab != null);
			Check(systemProps.Count + " game systems available", systemProps.Count > 0);
			Transform view = PlayerVRSetup.PlayerCamera.transform;
			for (int i = 0; i < Mathf.Min(3, systemProps.Count); i++)
			{
				Prop prop = systemProps[i];
				GameObject system = null;
				Try("Spawn system " + prop.prefab.name, () =>
				{
					system = UnityEngine.Object.Instantiate(prop.prefab);
					system.transform.position = view.position + view.forward * 0.9f + view.right * (i - 1) * 0.45f;
					Mirror.NetworkServer.Spawn(system);
				});
				yield return new WaitForSecondsRealtime(0.5f);
				Try("Power system " + prop.prefab.name, () => system.GetComponentInChildren<GameSystemState>().TogglePower());
			}
			yield return new WaitForSecondsRealtime(1f);
			yield return Capture("systems", null);
			// Spout carries the picture from RetroArch to the TVs.
			Try("Spout video plugin loads", () =>
			{
				if (GetRenderEventFunc() == IntPtr.Zero)
				{
					throw new InvalidOperationException("no render function");
				}
			});
			ScreenController[] screens = UnityEngine.Object.FindObjectsByType<ScreenController>();
			Check(screens.Length + " screens in the room", screens.Length > 0);
			yield return new WaitForSecondsRealtime(3f);
			if (screens.Length > 0)
			{
				Transform camera = PlayerVRSetup.PlayerCamera.transform;
				yield return Capture("screen", Quaternion.LookRotation(screens[0].transform.position - camera.position));
			}

			LevelSerializer serializer = UnityEngine.Object.FindAnyObjectByType<LevelSerializer>();
			Check("Level serializer exists", serializer != null);
			if (serializer != null)
			{
				const int slot = 1;
				if (LevelSerializer.SlotHasData(slot))
				{
					report.Add("SKIP  Save and load: slot " + slot + " already holds a room");
				}
				else
				{
					int objects = UnityEngine.Object.FindObjectsByType<Selectable>().Length;
					Try("Save room", () => serializer.Save(slot));
					yield return new WaitForSecondsRealtime(4f);
					Check("Saved room file exists", LevelSerializer.SlotHasData(slot));
					// Same steps as the game's Save / Load menu: reload the level, which then loads the chosen slot.
					int oldSlot = Settings.AutoLoadLevel;
					Settings.AutoLoadLevel = slot;
					Try("Load room", () => LevelManager.ReloadLevel());
					yield return new WaitForSecondsRealtime(12f);
					Settings.AutoLoadLevel = oldSlot;
					int loaded = UnityEngine.Object.FindObjectsByType<Selectable>().Length;
					Check("Loaded room has the saved objects (" + objects + " before, " + loaded + " after)", loaded == objects);
					yield return Capture("after_load", null);
					UnityEngine.Object.FindAnyObjectByType<LevelSerializer>().Clear(slot);
				}
			}
			Finish();
		}

		// Reads the frame the player sees. The supersampling component renders through its own camera,
		// so rendering PlayerCamera by hand would only give a black picture.
		private IEnumerator Capture(string name, Quaternion? rotation)
		{
			Transform camera = PlayerVRSetup.PlayerCamera.transform;
			Quaternion oldRotation = camera.rotation;
			PlayerController[] controllers = UnityEngine.Object.FindObjectsByType<PlayerController>();
			if (rotation.HasValue)
			{
				foreach (PlayerController controller in controllers)
				{
					controller.enabled = false;
				}
				camera.rotation = rotation.Value;
				yield return new WaitForSecondsRealtime(0.5f);
			}
			yield return new WaitForEndOfFrame();
			Texture2D image = ScreenCapture.CaptureScreenshotAsTexture();
			int lit = 0;
			Color32[] pixels = image.GetPixels32();
			foreach (Color32 pixel in pixels)
			{
				if (pixel.r + pixel.g + pixel.b > 24)
				{
					lit++;
				}
			}
			int percent = (int)(100L * lit / pixels.Length);
			Check("Picture " + name + " is not blank (" + percent + "% lit)", percent >= 5);
			File.WriteAllBytes(Path.Combine(OutputDir, name + ".png"), image.EncodeToPNG());
			UnityEngine.Object.Destroy(image);
			if (rotation.HasValue)
			{
				camera.rotation = oldRotation;
				foreach (PlayerController controller in controllers)
				{
					controller.enabled = true;
				}
			}
		}

		private void Check(string name, bool ok)
		{
			failed |= !ok;
			report.Add((ok ? "PASS  " : "FAIL  ") + name);
		}

		private void Try(string name, Action action)
		{
			try
			{
				action();
				Check(name, true);
			}
			catch (Exception exception)
			{
				Check(name + ": " + exception, false);
			}
		}

		public void OnLog(string message, string stack, LogType type)
		{
			// Unity's own Search window can throw while it indexes; that is not the game.
			if (type == LogType.Log || type == LogType.Warning || (message + stack).Contains("UnityEditor.Search."))
			{
				return;
			}
			string key = type + ": " + message + "\n" + stack;
			errors.TryGetValue(key, out int count);
			errors[key] = count + 1;
		}

		private void Finish()
		{
			Application.logMessageReceived -= OnLog;
			failed |= errors.Count > 0;
			foreach (KeyValuePair<string, int> error in errors)
			{
				report.Add("ERROR x" + error.Value + "  " + error.Key);
			}
			report.Insert(0, failed ? "RESULT: FAILED" : "RESULT: PASSED");
			File.WriteAllLines(Path.Combine(OutputDir, "report.txt"), report);
			Debug.Log(string.Join("\n", report));
			if (SessionState.GetBool(ExitKey, false))
			{
				SessionState.EraseBool(ExitKey);
				SessionState.SetInt(ResultKey, failed ? 1 : 0);
			}
			EditorApplication.ExitPlaymode();
		}
	}
}
