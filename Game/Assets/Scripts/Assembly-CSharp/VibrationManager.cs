using UnityEngine;

public class VibrationManager : MonoBehaviour
{
	private struct ClipCache
	{
		public byte force;

		public int time;

		public OVRHapticsClip clip;
	}

	private const int OCULUS_HAPTICS_FREQUENCY = 320;

	private static ClipCache[] clipCaches = new ClipCache[2];

	public static void Vibrate(HandType handType, float force = 0.18f, int time = 19)
	{
		time = Mathf.Clamp(time, 19, 800);
		force = Mathf.Clamp(force, 0.17f, 1f);
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			byte b = (byte)(force * 255f);
			ClipCache clipCache = clipCaches[(int)handType];
			if (clipCache.clip != null && clipCache.force == b && clipCache.time == time)
			{
				OVRHaptics.Channels[(int)handType].Mix(clipCache.clip);
				return;
			}
			int num = (int)((float)time / 1000f * 320f + 0.5f);
			byte[] array = new byte[num];
			for (int i = 0; i < num; i++)
			{
				array[i] = (byte)((i % 2 != 0) ? b : 0);
			}
			OVRHapticsClip clip = new OVRHapticsClip(array, array.Length);
			OVRHaptics.Channels[(int)handType].Mix(clip);
			clipCaches[(int)handType].force = b;
			clipCaches[(int)handType].time = time;
			clipCaches[(int)handType].clip = clip;
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			SteamVRInput.Vibrate(handType, force, time);
		}
	}

	public static void VibrateActiveHand(float force = 0.18f, int time = 19)
	{
		HandPointer lastTriggeredHand = HandPointer.LastTriggeredHand;
		if ((object)lastTriggeredHand != null && lastTriggeredHand.raycasting)
		{
			Vibrate(HandPointer.LastTriggeredHand.handType, force, time);
		}
	}
}
