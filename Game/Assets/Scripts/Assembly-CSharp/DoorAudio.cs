using UnityEngine;

public class DoorAudio : MonoBehaviour
{
	public enum Sound
	{
		Joined = 0,
		Left = 1,
		Joining = 2,
		Aborted = 3
	}

	private static DoorAudio Instance;

	private static float[] lastPlayedTime = new float[4];

	private static AudioClip[] soundClips;

	[SerializeField]
	private AudioSource audioSource;

	[SerializeField]
	private AudioClip doorOpen;

	[SerializeField]
	private AudioClip doorClose;

	[SerializeField]
	private AudioClip knock;

	[SerializeField]
	private AudioClip steps;

	private void Awake()
	{
		if ((bool)Instance)
		{
			Object.Destroy(base.gameObject);
			return;
		}
		Instance = this;
		base.transform.SetParent(null);
		soundClips = new AudioClip[4] { doorOpen, doorClose, knock, steps };
		Object.DontDestroyOnLoad(base.gameObject);
	}

	public static void Play(Sound sound)
	{
		if ((bool)Instance)
		{
			if (Time.realtimeSinceStartup - lastPlayedTime[(int)sound] > 0.3f)
			{
				lastPlayedTime[(int)sound] = Time.realtimeSinceStartup;
				Instance.audioSource.PlayOneShot(soundClips[(int)sound]);
			}
		}
	}
}
