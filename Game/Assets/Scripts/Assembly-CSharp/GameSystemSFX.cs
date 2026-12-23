using UnityEngine;

public class GameSystemSFX : MonoBehaviour
{
	public enum Sounds
	{
		powerButton = 0,
		resetButton = 1,
		ejectButton = 2,
		open = 3,
		close = 4,
		insert = 5,
		remove = 6
	}

	private const float MIN_VOLUME = 0.9f;

	private const float MAX_VOLUME = 1f;

	private const float MIN_PITCH = 0.9f;

	private const float MAX_PITCH = 1.05f;

	[SerializeField]
	private AudioClip powerButton;

	[SerializeField]
	private AudioClip resetButton;

	[SerializeField]
	private AudioClip ejectButton;

	[SerializeField]
	private AudioClip open;

	[SerializeField]
	private AudioClip close;

	[SerializeField]
	private AudioClip insert;

	[SerializeField]
	private AudioClip remove;

	private AudioClip[] clips;

	private float[] lastPlayTimes;

	private bool enableVariations;

	private AudioSource audioSource;

	private void Awake()
	{
		audioSource = GetComponent<AudioSource>();
		if (audioSource == null)
		{
			audioSource = base.gameObject.AddComponent<AudioSource>();
			audioSource.spatialBlend = 0.9f;
		}
		audioSource.playOnAwake = false;
		clips = new AudioClip[7] { powerButton, resetButton, ejectButton, open, close, insert, remove };
		lastPlayTimes = new float[clips.Length];
		enableVariations = GetComponent<UGCInfo>() == null;
	}

	public void PlaySound(Sounds sound)
	{
		if (Time.time - lastPlayTimes[(int)sound] < 0.04f)
		{
			return;
		}
		lastPlayTimes[(int)sound] = Time.time;
		AudioClip audioClip = clips[(int)sound];
		if (audioClip != null)
		{
			if (enableVariations)
			{
				audioSource.pitch = Random.Range(0.9f, 1.05f);
				audioSource.volume = Random.Range(0.9f, 1f);
			}
			audioSource.PlayOneShot(audioClip);
		}
	}
}
