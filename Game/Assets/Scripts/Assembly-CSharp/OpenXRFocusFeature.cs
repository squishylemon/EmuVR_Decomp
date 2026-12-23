using UnityEngine.XR.OpenXR.Features;

// Tells the game when the headset's own menu opens and takes the input, as OpenVR's dashboard events did.
#if UNITY_EDITOR
[UnityEditor.XR.OpenXR.Features.OpenXRFeature(UiName = "EmuVR Input Focus", BuildTargetGroups = new[] { UnityEditor.BuildTargetGroup.Standalone }, Company = "EmuVR", Desc = "Pauses game input while the headset's own menu is open.", Version = "1.0.0", FeatureId = featureId)]
#endif
public class OpenXRFocusFeature : OpenXRFeature
{
	public const string featureId = "com.emuvr.inputfocus";

	// XR_SESSION_STATE_FOCUSED
	private const int FOCUSED = 5;

	private bool lostFocus;

	protected override void OnSessionStateChange(int oldState, int newState)
	{
		// The first time the session gains focus is the normal start-up, not a return to the game.
		if (newState == FOCUSED && lostFocus)
		{
			lostFocus = false;
			SteamVR_Events.InputFocus.Send(true);
		}
		else if (oldState == FOCUSED && newState != FOCUSED)
		{
			lostFocus = true;
			SteamVR_Events.InputFocus.Send(false);
		}
	}

	protected override void OnSessionDestroy(ulong xrSession)
	{
		lostFocus = false;
	}
}
