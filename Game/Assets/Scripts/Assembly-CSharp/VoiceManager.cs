using System.Collections.Generic;
using Dissonance;
using Dissonance.Integrations.MirrorIgnorance;
using Mirror;
using UnityEngine;
using UnityEngine.Audio;

public class VoiceManager : MonoBehaviour
{
	private static VoiceManager Instance;

	public static float DuckingMultiplier = 1f;

	private static bool _isVoiceEnabled = true;

	private static float _micVolume;

	private static AudioMixer _audioMixer = Resources.Load<AudioMixer>("Audio Mixers/AudioMixer");

	private static float _voiceVolume;

	private static VoiceBroadcastTrigger voiceBroadcastTrigger;

	private static List<AudioSource> audioSources = new List<AudioSource>();

	private static List<string> mutedPlayers = new List<string>();

	private static float prevVoiceFalloff;

	public static bool IsMuted
	{
		get
		{
			return DissonanceComms.Instance.IsMuted;
		}
	}

	public static bool IsVoiceEnabled
	{
		get
		{
			return _isVoiceEnabled;
		}
		set
		{
			if (_isVoiceEnabled != value)
			{
				_isVoiceEnabled = value;
				if (Settings.VoiceEnabled != value)
				{
					Settings.VoiceEnabled = value;
				}
				MirrorIgnoranceCommsNetwork.Instance.enabled = NetworkServer.active || _isVoiceEnabled;
				MirrorIgnoranceCommsNetwork.Reconnect();
				if (NetworkServer.active)
				{
					MirrorIgnorancePlayer.ReconnectVoices();
				}
			}
		}
	}

	public static float MicVolume
	{
		get
		{
			return _micVolume;
		}
		set
		{
			if (_micVolume != value)
			{
				_micVolume = value;
				Settings.MicVolume = value;
				if ((bool)voiceBroadcastTrigger)
				{
					voiceBroadcastTrigger.ActivationFader.Volume = value;
				}
			}
		}
	}

	public static float VoiceVolume
	{
		get
		{
			return _voiceVolume;
		}
		set
		{
			if (_voiceVolume != value)
			{
				Settings.VoiceVolume = value;
			}
			_voiceVolume = value;
			_audioMixer.SetFloat("Voice-Volume", (value != 0f) ? (40f * Mathf.Log10(value)) : (-144f));
		}
	}

	public static void Init()
	{
		if ((bool)DissonanceComms.Instance)
		{
			if (!NetworkServer.active)
			{
				MirrorIgnoranceCommsNetwork.Instance.enabled = IsVoiceEnabled;
				MirrorIgnoranceCommsNetwork.Reconnect();
			}
			return;
		}
		GameObject obj = new GameObject("VoiceManager");
		Instance = obj.AddComponent<VoiceManager>();
		obj.AddComponent<DissonanceComms>();
		obj.AddComponent<MirrorIgnoranceCommsNetwork>();
		Object.DontDestroyOnLoad(obj);
		IsVoiceEnabled = Settings.VoiceEnabled;
		DissonanceComms.Instance.IsMuted = Settings.Muted;
		_micVolume = Settings.MicVolume;
		_voiceVolume = Settings.VoiceVolume;
		_audioMixer.SetFloat("Voice-Volume", (_voiceVolume != 0f) ? (40f * Mathf.Log10(_voiceVolume)) : (-144f));
		prevVoiceFalloff = Settings.VoiceFalloff;
		if (IsVoiceEnabled && VoiceVolume < 0.1f)
		{
			VoiceVolume = 0.3f;
		}
		string text = Settings.MutedPlayers;
		if (!string.IsNullOrEmpty(text))
		{
			mutedPlayers = new List<string>(text.Split(','));
		}
		DissonanceComms.Instance.OnPlayerJoinedSession += ReloadVoiceFalloff;
	}

	private void Update()
	{
		if (voiceBroadcastTrigger == null && NetworkPlayer.Instance != null)
		{
			voiceBroadcastTrigger = NetworkPlayer.Instance.GetComponent<VoiceBroadcastTrigger>();
			voiceBroadcastTrigger.ActivationFader.Volume = MicVolume;
		}
		if (!NetworkManager.IsSinglePlayer && IsVoiceEnabled && Settings.Ducking < 1f)
		{
			float num = 0f;
			foreach (SessionPlayer value in SessionPlayer.Players.Values)
			{
				NetworkPlayer networkPlayer = value.networkPlayer;
				if ((object)networkPlayer != null && networkPlayer.isReady && value.networkPlayer.voiceAmplitude > 0f)
				{
					if (!value.networkPlayer.isLocalPlayer)
					{
						float voiceAmplitude = value.networkPlayer.voiceAmplitude;
					}
					else
					{
						float voiceAmplitude2 = value.networkPlayer.voiceAmplitude;
					}
					if (num < value.networkPlayer.voiceAmplitude)
					{
						num = value.networkPlayer.voiceAmplitude;
					}
				}
			}
			if (num > 0f)
			{
				num *= 30f * VoiceVolume;
			}
			num = Mathf.Clamp(1f - num, Settings.Ducking, 1f);
			DuckingMultiplier = Mathf.MoveTowards(DuckingMultiplier, num, (float)((!(DuckingMultiplier > num)) ? 1 : 8) * Time.deltaTime);
		}
		else if (DuckingMultiplier < 1f)
		{
			DuckingMultiplier = Mathf.MoveTowards(DuckingMultiplier, 1f, Time.deltaTime);
		}
		if (prevVoiceFalloff != Settings.VoiceFalloff)
		{
			prevVoiceFalloff = Settings.VoiceFalloff;
			ReloadVoiceFalloff(null);
		}
	}

	public static void SetMuted(bool muted)
	{
		if (DissonanceComms.Instance.IsMuted != muted)
		{
			DissonanceComms.Instance.IsMuted = muted;
			Settings.Muted = muted;
		}
	}

	public static void SetLocallyMuted(string identifier, bool mute)
	{
		if (mutedPlayers.Contains(identifier) != mute)
		{
			if (mute)
			{
				mutedPlayers.Add(identifier);
			}
			else
			{
				mutedPlayers.Remove(identifier);
			}
			Settings.MutedPlayers = string.Join(",", mutedPlayers);
		}
	}

	public static bool GetLocallyMuted(string identifier)
	{
		return mutedPlayers.Contains(identifier);
	}

	private static void ReloadVoiceFalloff(VoicePlayerState state)
	{
		Instance.GetComponentsInChildren(true, audioSources);
		foreach (AudioSource audioSource in audioSources)
		{
			audioSource.minDistance = Settings.VoiceFalloff;
		}
	}
}
