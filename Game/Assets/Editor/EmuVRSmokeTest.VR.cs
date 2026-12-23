using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Runtime.InteropServices;
using EmuVR.InputManager;
using UnityEditor;
using UnityEditor.Build;
using UnityEditor.Build.Reporting;
using UnityEngine;
using UnityEngine.XR;
using UnityEngine.XR.OpenXR;
using UnityEngine.XR.OpenXR.Features;
using UnityEngine.XR.OpenXR.Features.ConformanceAutomation;
using UnityEngine.XR.OpenXR.NativeTypes;

/// <summary>
/// VR part of the smoke test. It runs the game on the OpenXR package's mock headset, so no hardware is needed.
/// Command line: Unity.exe -projectPath Game -executeMethod EmuVRSmokeTest.RunVRAndExit. Results: Game/Logs/SmokeTestVR.
/// Add -vrcontroller ValveIndex, HTCVive, MicrosoftMotion or HPReverbG2 to only check that controller; the full test uses Oculus Touch.
/// </summary>
public static partial class EmuVRSmokeTest
{
	private const string RuntimeVariable = "XR_RUNTIME_JSON";

	private const string OldRuntimeKey = "EmuVRSmokeTest.OldRuntime";

	private const string Left = "/user/hand/left";

	private const string Right = "/user/hand/right";

	private const string DefaultController = "OculusTouch";

	private const int Stereo = 2;

	private const int Focused = 5;

	private const int Visible = 4;

	// Turned on in Assets/XR/Settings; the test puts them back afterwards.
	private static readonly string[] ControllerProfiles = { "OculusTouchControllerProfile", "MetaQuestTouchPlusControllerProfile", "MetaQuestTouchProControllerProfile", "ValveIndexControllerProfile", "HTCViveControllerProfile", "MicrosoftMotionControllerProfile", "HPReverbG2ControllerProfile" };

	private static readonly Dictionary<string, int> mockCalls = new Dictionary<string, int>();

	[DllImport("mock_api")]
	private static extern void MockRuntime_SetView(int viewConfiguration, int view, Vector3 position, Quaternion orientation, Vector4 fov);

	[MenuItem("EmuVR/Run VR Smoke Test (Mock Headset)")]
	public static void RunVR()
	{
		SessionState.SetBool(VRKey, true);
		SetMockHeadset(true);
		StartTest();
	}

	public static void RunVRAndExit()
	{
		SessionState.SetBool(ExitKey, true);
		RunVR();
	}

	private static string Controller
	{
		get
		{
			string[] args = Environment.GetCommandLineArgs();
			int index = Array.IndexOf(args, "-vrcontroller");
			return (index >= 0 && index + 1 < args.Length) ? args[index + 1] : DefaultController;
		}
	}

	private static Type MockType => Type.GetType("UnityEngine.XR.OpenXR.Features.Mock.MockRuntime, Unity.XR.OpenXR.Features.MockRuntime", true);

	// Unity may save these settings while the test runs, so they must be put back: a build with the mock headset would ignore the real one.
	private static void SetMockHeadset(bool enabled)
	{
		SetMockFeatures(enabled);
		if (enabled)
		{
			SessionState.SetString(OldRuntimeKey, Environment.GetEnvironmentVariable(RuntimeVariable) ?? "");
			Environment.SetEnvironmentVariable(RuntimeVariable, Path.GetFullPath("Packages/com.unity.xr.openxr/Runtime/MockRuntime/unity-mock-runtime.json"));
		}
		else
		{
			Environment.SetEnvironmentVariable(RuntimeVariable, SessionState.GetString(OldRuntimeKey, ""));
		}
	}

	// A test that was cut short leaves the mock headset on; never build with it.
	private sealed class RemoveMockHeadsetFromBuild : IPreprocessBuildWithReport
	{
		public int callbackOrder => int.MinValue;

		public void OnPreprocessBuild(BuildReport report)
		{
			SetMockFeatures(false);
		}
	}

	private static void SetMockFeatures(bool enabled)
	{
		foreach (OpenXRFeature feature in OpenXRSettings.GetSettingsForBuildTargetGroup(BuildTargetGroup.Standalone).GetFeatures<OpenXRFeature>())
		{
			if (feature.GetType() == MockType || feature is ConformanceAutomationFeature)
			{
				feature.enabled = enabled;
			}
			// The mock headset cannot switch controllers, so only offer it the one to test.
			else if (feature is OpenXRInteractionFeature && ControllerProfiles.Contains(feature.GetType().Name))
			{
				feature.enabled = !enabled || feature.GetType().Name == Controller + "ControllerProfile";
			}
			else
			{
				continue;
			}
			EditorUtility.SetDirty(feature);
		}
		if (!enabled)
		{
			AssetDatabase.SaveAssets();
		}
	}

	private static XrResult CountCall(string function)
	{
		mockCalls.TryGetValue(function, out int count);
		mockCalls[function] = count + 1;
		return XrResult.Success;
	}

	private sealed partial class Session
	{
		public IEnumerator PlayVR()
		{
			mockCalls.Clear();
			MethodInfo setCallback = MockType.GetMethods().First(method => method.Name == "SetFunctionCallback" && method.GetParameters().Length == 2 && method.GetParameters()[1].ParameterType.Name == "BeforeFunctionDelegate");
			Delegate counter = Delegate.CreateDelegate(setCallback.GetParameters()[1].ParameterType, typeof(EmuVRSmokeTest).GetMethod("CountCall", BindingFlags.Static | BindingFlags.NonPublic));
			setCallback.Invoke(null, new object[] { "xrApplyHapticFeedback", counter });

			Vector3 headPosition = new Vector3(0f, 1.6f, 0f);
			SetHead(headPosition, Quaternion.identity);
			float start = Time.realtimeSinceStartup;
			while (!LevelManager.IsInitedOnce && Time.realtimeSinceStartup < start + 60f)
			{
				yield return null;
			}
			Check("Room loaded", LevelManager.IsInitedOnce);
			Check("Game is in VR mode (" + PlayerVRSetup.VRMode + ")", PlayerVRSetup.VREnabled);
			if (!PlayerVRSetup.VREnabled)
			{
				Finish();
				yield break;
			}
			// An empty profile path means the controller that is in use.
			ConformanceAutomationFeature.ConformanceAutomationSetActive(null, Left, true);
			ConformanceAutomationFeature.ConformanceAutomationSetActive(null, Right, true);
			SetHand(Left, new Vector3(-0.2f, 1.2f, 0.35f));
			SetHand(Right, new Vector3(0.2f, 1.2f, 0.35f));
			yield return new WaitForSecondsRealtime(4f);

			if (Controller != DefaultController)
			{
				yield return CheckOtherController();
				Finish();
				yield break;
			}
			int firstFrame = Time.frameCount;
			yield return new WaitForSecondsRealtime(1f);
			Check("Frames advance (" + (Time.frameCount - firstFrame) + " in 1 s)", Time.frameCount - firstFrame > 10);
			Check("Headset display is running (" + XRSettings.eyeTextureWidth + "x" + XRSettings.eyeTextureHeight + " per eye, " + XRSettings.stereoRenderingMode + ")", XRSettings.isDeviceActive && XRSettings.eyeTextureWidth > 0);
			List<XRInputSubsystem> inputs = new List<XRInputSubsystem>();
			SubsystemManager.GetSubsystems(inputs);
			Check("Heights are measured from the floor (" + inputs[0].GetTrackingOriginMode() + ")", inputs[0].GetTrackingOriginMode() == TrackingOriginModeFlags.Floor);

			Camera camera = PlayerVRSetup.PlayerCamera;
			Check("VR camera is stereo", camera.stereoEnabled);
			Vector3 eyes = camera.GetStereoViewMatrix(Camera.StereoscopicEye.Left).inverse.GetColumn(3) - camera.GetStereoViewMatrix(Camera.StereoscopicEye.Right).inverse.GetColumn(3);
			Check("Eyes are apart (" + eyes.magnitude.ToString("f3") + " m)", eyes.magnitude > 0.03f && eyes.magnitude < 0.12f);

			foreach (LightSwitch lightSwitch in UnityEngine.Object.FindObjectsByType<LightSwitch>())
			{
				lightSwitch.fanController.LightEnabled = true;
			}
			yield return new WaitForSecondsRealtime(2f);
			for (int i = 0; i < 4; i++)
			{
				SetHead(headPosition, Quaternion.Euler(10f, i * 90f, 0f));
				yield return new WaitForSecondsRealtime(0.5f);
				yield return CaptureEyes("vr_room_" + i);
			}
			SetHead(headPosition, Quaternion.identity);
			yield return new WaitForSecondsRealtime(0.3f);
			Vector3 before = camera.transform.localPosition;
			SetHead(headPosition + new Vector3(0.1f, 0.2f, 0.3f), Quaternion.identity);
			yield return new WaitForSecondsRealtime(0.5f);
			Vector3 moved = camera.transform.localPosition - before;
			Check("Head movement moves the camera " + moved.ToString("f3"), (moved - new Vector3(0.1f, 0.2f, 0.3f)).magnitude < 0.02f);
			SetHead(headPosition, Quaternion.identity);

			Check("Controllers are recognised (" + OpenXRDevice.GetControllerType(1) + ", touch mode " + SteamVRInput.TouchMode + ")", OpenXRDevice.IsConnected(1) && OpenXRDevice.IsConnected(2) && OpenXRDevice.GetControllerType(1) == "oculus_touch" && SteamVRInput.TouchMode);
			for (int i = 0; i < 2; i++)
			{
				HandGrabber hand = HandGrabber.HandGrabbers[i];
				bool isLeft = hand.HandType == HandType.Left;
				string path = isLeft ? Left : Right;
				Vector3 from = hand.transform.position;
				Vector3 rest = new Vector3(isLeft ? -0.2f : 0.2f, 1.2f, 0.35f);
				Vector3 step = new Vector3(0f, 0.15f, 0.1f);
				SetHand(path, rest + step);
				yield return new WaitForSecondsRealtime(0.6f);
				Vector3 expected = PlayerVRSetup.PlayerRig.TransformVector(step);
				Vector3 actual = hand.transform.position - from;
				Check(hand.HandType + " hand follows its controller " + actual.ToString("f3"), (actual - expected).magnitude < 0.04f);
				float distance = Vector3.Distance(hand.transform.position, PlayerVRSetup.PlayerRig.TransformPoint(rest + step));
				Check(hand.HandType + " hand is at the grip (" + distance.ToString("f3") + " m away)", distance < 0.15f);
				SetHand(path, rest);
			}
			yield return new WaitForSecondsRealtime(0.5f);
			SetHead(headPosition, Quaternion.Euler(35f, 0f, 0f));
			yield return new WaitForSecondsRealtime(0.5f);
			yield return CaptureEyes("vr_hands");
			SetHead(headPosition, Quaternion.identity);

			yield return CheckButton(Left, "/input/x/click", SteamVRInput.TouchButton.X);
			yield return CheckButton(Left, "/input/y/click", SteamVRInput.TouchButton.Y);
			yield return CheckButton(Right, "/input/a/click", SteamVRInput.TouchButton.A);
			yield return CheckButton(Right, "/input/b/click", SteamVRInput.TouchButton.B);
			yield return CheckButton(Left, "/input/thumbstick/click", SteamVRInput.TouchButton.LThumbstick);
			yield return CheckButton(Right, "/input/thumbstick/click", SteamVRInput.TouchButton.RThumbstick);
			yield return CheckAxis(Left, "/input/trigger/value", SteamVRInput.TouchButton.LTrigger, SteamVRInput.TouchAxis.LTrigger);
			yield return CheckAxis(Right, "/input/trigger/value", SteamVRInput.TouchButton.RTrigger, SteamVRInput.TouchAxis.RTrigger);
			yield return CheckAxis(Left, "/input/squeeze/value", SteamVRInput.TouchButton.LGrip, SteamVRInput.TouchAxis.LGrip);
			yield return CheckAxis(Right, "/input/squeeze/value", SteamVRInput.TouchButton.RGrip, SteamVRInput.TouchAxis.RGrip);
			ConformanceAutomationFeature.ConformanceAutomationSetVec2(Left, Left + "/input/thumbstick", new Vector2(0f, 0.9f));
			Vector3 rigPosition = PlayerVRSetup.PlayerRig.position;
			yield return new WaitForSecondsRealtime(0.5f);
			Vector2 stick = SteamVRInput.GetAnalog(HandType.Left);
			ConformanceAutomationFeature.ConformanceAutomationSetVec2(Left, Left + "/input/thumbstick", Vector2.zero);
			Check("Left stick reaches the game " + stick, stick.y > 0.7f && Mathf.Abs(stick.x) < 0.1f);
			report.Add("INFO  Left stick moved the player " + (PlayerVRSetup.PlayerRig.position - rigPosition).ToString("f2") + " (teleport mode " + Settings.TeleportMode + ")");

			int pulses = Calls("xrApplyHapticFeedback");
			VibrationManager.Vibrate(HandType.Right, 0.8f, 200);
			yield return new WaitForSecondsRealtime(0.5f);
			Check("Vibration reaches the controller (" + (Calls("xrApplyHapticFeedback") - pulses) + " pulses)", Calls("xrApplyHapticFeedback") > pulses);

			yield return CheckGrab();

			MainMenu menu = UnityEngine.Object.FindAnyObjectByType<MainMenu>();
			Check("Main menu exists", menu != null);
			if (menu != null)
			{
				menu.SetVisible(true);
				yield return new WaitForSecondsRealtime(2f);
				yield return CaptureEyes("vr_menu");
				menu.SetVisible(false);
			}

			MethodInfo changeState = MockType.GetMethod("TransitionToState");
			Type stateType = changeState.GetParameters()[0].ParameterType;
			changeState.Invoke(null, new object[] { Enum.ToObject(stateType, Visible), true });
			yield return new WaitForSecondsRealtime(0.5f);
			Check("Opening the headset's menu takes input away", !PlayerVRSetup.HasInputFocus);
			changeState.Invoke(null, new object[] { Enum.ToObject(stateType, Focused), true });
			yield return new WaitForSecondsRealtime(0.5f);
			Check("Closing the headset's menu gives input back", PlayerVRSetup.HasInputFocus);
			Finish();
		}

		private IEnumerator CheckOtherController()
		{
			string type = OpenXRDevice.GetControllerType(OpenXRDevice.LEFT_INDEX);
			Dictionary<string, string> names = new Dictionary<string, string> { { "ValveIndex", "knuckles" }, { "HTCVive", "vive_controller" }, { "MicrosoftMotion", "holographic_controller" }, { "HPReverbG2", "hpmotioncontroller" } };
			bool isVive = Controller == "HTCVive";
			Check("Controllers are recognised (" + type + ", touch mode " + SteamVRInput.TouchMode + ")", type == names[Controller] && SteamVRInput.TouchMode == !isVive);
			for (int i = 0; i < 2; i++)
			{
				string hand = (i == 0) ? Left : Right;
				int offset = i * 1000;
				switch (Controller)
				{
				case "ValveIndex":
					yield return CheckButton(hand, "/input/a/click", (SteamVRInput.TouchButton)(7 + offset));
					yield return CheckButton(hand, "/input/b/click", (SteamVRInput.TouchButton)(1 + offset));
					break;
				case "HPReverbG2":
					yield return CheckButton(hand, (i == 0) ? "/input/x/click" : "/input/a/click", (SteamVRInput.TouchButton)(7 + offset));
					yield return CheckButton(hand, (i == 0) ? "/input/y/click" : "/input/b/click", (SteamVRInput.TouchButton)(1 + offset));
					break;
				case "MicrosoftMotion":
					yield return CheckButton(hand, "/input/trackpad/click", (SteamVRInput.TouchButton)(7 + offset));
					yield return CheckButton(hand, "/input/menu/click", (SteamVRInput.TouchButton)(1 + offset));
					break;
				}
				if (isVive)
				{
					yield return CheckInput(hand, "/input/menu/click", true, "LMenu", offset, () => SteamVRInput.Get((SteamVRInput.Button)(1 + offset)));
					yield return CheckInput(hand, "/input/squeeze/click", true, "LGrip", offset, () => SteamVRInput.Get((SteamVRInput.Button)(2 + offset)));
					yield return CheckInput(hand, "/input/trackpad/click", true, "LTouchPad", offset, () => SteamVRInput.Get((SteamVRInput.Button)(32 + offset)));
					yield return CheckInput(hand, "/input/trigger/value", false, "LTrigger", offset, () => SteamVRInput.GetTriggerValue((HandType)i) > 0.8f);
					yield return CheckStick(hand, "/input/trackpad");
				}
				else
				{
					yield return CheckButton(hand, "/input/thumbstick/click", (SteamVRInput.TouchButton)(32 + offset));
					yield return CheckAxis(hand, "/input/trigger/value", (SteamVRInput.TouchButton)(33 + offset), (SteamVRInput.TouchAxis)(i * 2));
					bool analogGrip = Controller != "MicrosoftMotion";
					yield return CheckInput(hand, analogGrip ? "/input/squeeze/value" : "/input/squeeze/click", !analogGrip, "Grip", offset, () => SteamVRInput.Get((SteamVRInput.TouchButton)(66 + offset)));
					yield return CheckStick(hand, "/input/thumbstick");
				}
			}
			SetHead(new Vector3(0f, 1.6f, 0f), Quaternion.Euler(35f, 0f, 0f));
			yield return new WaitForSecondsRealtime(0.5f);
			yield return CaptureEyes("vr_hands_" + Controller);
		}

		private IEnumerator CheckInput(string hand, string input, bool isButton, string name, int offset, Func<bool> read)
		{
			bool before = read();
			for (int step = 1; step >= 0; step--)
			{
				if (isButton)
				{
					ConformanceAutomationFeature.ConformanceAutomationSetBool(hand, hand + input, step == 1);
				}
				else
				{
					ConformanceAutomationFeature.ConformanceAutomationSetFloat(hand, hand + input, step);
				}
				yield return new WaitForSecondsRealtime(0.2f);
				if (step == 1)
				{
					Check("Input " + name + " of the " + ((offset == 0) ? "left" : "right") + " hand is pressed", !before && read());
				}
			}
			Check("Input " + name + " of the " + ((offset == 0) ? "left" : "right") + " hand is released", !read());
		}

		private IEnumerator CheckStick(string hand, string input)
		{
			int device = (hand == Left) ? OpenXRDevice.LEFT_INDEX : OpenXRDevice.RIGHT_INDEX;
			ConformanceAutomationFeature.ConformanceAutomationSetVec2(hand, hand + input, new Vector2(0f, 0.9f));
			yield return new WaitForSecondsRealtime(0.2f);
			Valve.VR.VRControllerAxis_t axis = OpenXRDevice.GetState(device).rAxis0;
			ConformanceAutomationFeature.ConformanceAutomationSetVec2(hand, hand + input, Vector2.zero);
			yield return new WaitForSecondsRealtime(0.2f);
			Check("Stick or touchpad " + hand + input + " (" + axis.x.ToString("f2") + ", " + axis.y.ToString("f2") + ")", axis.y > 0.7f && Mathf.Abs(axis.x) < 0.1f);
		}

		private static int Calls(string function)
		{
			mockCalls.TryGetValue(function, out int count);
			return count;
		}

		private static void SetHead(Vector3 position, Quaternion rotation)
		{
			for (int eye = 0; eye < 2; eye++)
			{
				Vector3 offset = rotation * new Vector3((eye == 0) ? -0.032f : 0.032f, 0f, 0f);
				MockRuntime_SetView(Stereo, eye, position + offset, rotation, new Vector4(-0.8f, 0.8f, 0.8f, -0.8f));
			}
			MethodInfo setSpace = MockType.GetMethods().First(method => method.Name == "SetSpace" && method.GetParameters()[0].ParameterType.Name == "XrReferenceSpaceType");
			ParameterInfo[] parameters = setSpace.GetParameters();
			// The headset's own pose is the "view" space (1); all four location flags set means valid and tracked.
			setSpace.Invoke(null, new object[] { Enum.ToObject(parameters[0].ParameterType, 1), position, rotation, Enum.ToObject(parameters[3].ParameterType, 15) });
		}

		private static void SetHand(string hand, Vector3 position)
		{
			ConformanceAutomationFeature.ConformanceAutomationSetPose(hand, hand + "/input/grip/pose", position, Quaternion.identity);
			ConformanceAutomationFeature.ConformanceAutomationSetPose(hand, hand + "/input/aim/pose", position, Quaternion.identity);
		}

		private IEnumerator CheckButton(string hand, string input, SteamVRInput.TouchButton button)
		{
			bool before = SteamVRInput.Get(button);
			ConformanceAutomationFeature.ConformanceAutomationSetBool(hand, hand + input, true);
			yield return new WaitForSecondsRealtime(0.2f);
			bool pressed = SteamVRInput.Get(button);
			ConformanceAutomationFeature.ConformanceAutomationSetBool(hand, hand + input, false);
			yield return new WaitForSecondsRealtime(0.2f);
			Check("Button " + button + " (" + before + ", " + pressed + ", " + SteamVRInput.Get(button) + ")", !before && pressed && !SteamVRInput.Get(button));
		}

		private IEnumerator CheckAxis(string hand, string input, SteamVRInput.TouchButton button, SteamVRInput.TouchAxis axis)
		{
			ConformanceAutomationFeature.ConformanceAutomationSetFloat(hand, hand + input, 0.9f);
			yield return new WaitForSecondsRealtime(0.2f);
			bool pressed = SteamVRInput.Get(button);
			float value = SteamVRInput.GetAxis(axis);
			ConformanceAutomationFeature.ConformanceAutomationSetFloat(hand, hand + input, 0f);
			yield return new WaitForSecondsRealtime(0.2f);
			Check("Axis " + axis + " (" + value.ToString("f2") + ", pressed " + pressed + ")", value > 0.8f && pressed && !SteamVRInput.Get(button));
		}

		// Puts a game system in front of the right hand, grabs it, lifts it and lets go.
		private IEnumerator CheckGrab()
		{
			HandGrabber hand = HandGrabber.HandGrabbers.First(grabber => grabber.HandType == HandType.Right);
			Prop prop = PropManager.GetProps("_systems").Find(candidate => candidate.prefab != null);
			GameObject system = UnityEngine.Object.Instantiate(prop.prefab);
			system.transform.position = hand.transform.position;
			Rigidbody body = system.GetComponentInChildren<Rigidbody>();
			body.useGravity = false;
			Mirror.NetworkServer.Spawn(system);
			yield return new WaitForSecondsRealtime(0.5f);
			body.position = hand.transform.position;
			yield return new WaitForSecondsRealtime(0.5f);
			ConformanceAutomationFeature.ConformanceAutomationSetFloat(Right, Right + "/input/squeeze/value", 1f);
			yield return new WaitForSecondsRealtime(0.5f);
			bool grabbed = hand.GrabbedObject != null;
			Check("Squeezing the grip grabs an object (" + (grabbed ? hand.GrabbedObject.name : "nothing") + ")", grabbed);
			if (grabbed)
			{
				Transform held = hand.GrabbedObject.transform;
				float height = held.position.y;
				SetHand(Right, new Vector3(0.2f, 1.4f, 0.35f));
				yield return new WaitForSecondsRealtime(0.6f);
				Check("The object moves with the hand (" + (held.position.y - height).ToString("f3") + " m up)", held.position.y - height > 0.12f);
				yield return CaptureEyes("vr_grab");
			}
			ConformanceAutomationFeature.ConformanceAutomationSetFloat(Right, Right + "/input/squeeze/value", 0f);
			yield return new WaitForSecondsRealtime(0.5f);
			Check("Releasing the grip drops the object", hand.GrabbedObject == null);
			SetHand(Right, new Vector3(0.2f, 1.2f, 0.35f));
			Mirror.NetworkServer.Destroy(system);
		}

		private IEnumerator CaptureEyes(string name)
		{
			yield return new WaitForEndOfFrame();
			Texture2D image = ScreenCapture.CaptureScreenshotAsTexture(ScreenCapture.StereoScreenCaptureMode.BothEyes);
			Color32[] pixels = image.GetPixels32();
			int half = image.width / 2;
			int[] lit = new int[2];
			int different = 0;
			for (int y = 0; y < image.height; y++)
			{
				for (int x = 0; x < half; x++)
				{
					Color32 left = pixels[y * image.width + x];
					Color32 right = pixels[y * image.width + x + half];
					lit[0] += (left.r + left.g + left.b > 24) ? 1 : 0;
					lit[1] += (right.r + right.g + right.b > 24) ? 1 : 0;
					different += (Mathf.Abs(left.r - right.r) + Mathf.Abs(left.g - right.g) + Mathf.Abs(left.b - right.b) > 24) ? 1 : 0;
				}
			}
			int total = half * image.height;
			int leftLit = (int)(100L * lit[0] / total);
			int rightLit = (int)(100L * lit[1] / total);
			int percent = (int)(100L * different / total);
			// Both eyes see the same room from slightly different places.
			Check("Picture " + name + " (" + image.width + "x" + image.height + ", lit " + leftLit + "% and " + rightLit + "%, " + percent + "% differs)", leftLit >= 5 && rightLit >= 5 && Mathf.Abs(leftLit - rightLit) < 15 && percent > 0 && percent < 60);
			File.WriteAllBytes(Path.Combine(OutputDir, name + ".png"), image.EncodeToPNG());
			UnityEngine.Object.Destroy(image);
		}
	}
}
