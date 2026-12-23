using System;
using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

public class LobbyPlayer : MonoBehaviour
{
	private enum VoiceMode
	{
		Disabled = 0,
		Enabled = 1,
		SelfMuted = 2,
		Muted = 3,
		Unready = 4
	}

	public static List<LobbyPlayer> LobbyPlayers = new List<LobbyPlayer>();

	[NonSerialized]
	public SessionPlayer sessionPlayer;

	[SerializeField]
	private Image background;

	[SerializeField]
	private Image playerColor;

	[SerializeField]
	private Text nickname;

	[SerializeField]
	private Text ping;

	[SerializeField]
	private Button kick;

	[SerializeField]
	private Button ban;

	[SerializeField]
	private Color highlightColor;

	[SerializeField]
	private Image loadingIcon;

	[SerializeField]
	private Text loadingPercentage;

	[SerializeField]
	private RectTransform loadingBar;

	[SerializeField]
	private Button mute;

	[SerializeField]
	private Image voiceIcon;

	[SerializeField]
	private TextMeshProUGUI muteTooltip;

	[SerializeField]
	private Sprite voiceDisabledIcon;

	[SerializeField]
	private Sprite voiceEnabledIcon;

	[SerializeField]
	private Sprite voiceSelfMutedIcon;

	[SerializeField]
	private Sprite voiceMutedIcon;

	private Sprite[] voiceIcons;

	private VoiceMode voiceMode = (VoiceMode)(-1);

	private float voiceAmplitude;

	private Color defaultColor;

	private bool isReadyLobby = true;

	private float readyProgress;

	private int pingValue = -1;

	private float hue = -1f;

	private void Awake()
	{
		defaultColor = background.color;
		nickname.text = "";
		ping.text = "";
		kick.gameObject.SetActive(false);
		ban.gameObject.SetActive(false);
		voiceIcons = new Sprite[5] { voiceDisabledIcon, voiceEnabledIcon, voiceSelfMutedIcon, voiceMutedIcon, voiceDisabledIcon };
		kick.onClick.AddListener(OnClickKick);
		ban.onClick.AddListener(OnClickBan);
		mute.onClick.AddListener(OnClickMute);
		base.gameObject.AddListener(EventTriggerType.PointerEnter, (BaseEventData data) =>
		{
			OnPointerEnter((PointerEventData)data);
		});
		base.gameObject.AddListener(EventTriggerType.PointerExit, (BaseEventData data) =>
		{
			OnPointerExit((PointerEventData)data);
		});
	}

	private void OnEnable()
	{
		voiceIcon.enabled = false;
		CoroutineManager.Instance.Invoke(() =>
		{
			if ((bool)voiceIcon)
			{
				voiceIcon.enabled = true;
			}
		}, 0.3f);
	}

	private void Update()
	{
		if (!SessionPlayer.Players.ContainsValue(sessionPlayer))
		{
			LobbyPlayers.Remove(this);
			UnityEngine.Object.Destroy(base.gameObject);
			return;
		}
		if (isReadyLobby != sessionPlayer.isReadyLobby)
		{
			isReadyLobby = sessionPlayer.isReadyLobby;
			if (isReadyLobby)
			{
				loadingIcon.gameObject.SetActive(false);
				loadingPercentage.gameObject.SetActive(false);
				loadingBar.parent.gameObject.SetActive(false);
			}
			else
			{
				playerColor.gameObject.SetActive(false);
				mute.gameObject.SetActive(false);
				ping.gameObject.SetActive(false);
				loadingIcon.gameObject.SetActive(true);
				loadingPercentage.gameObject.SetActive(true);
				loadingPercentage.text = "1<size=9>%</size>";
				loadingBar.parent.gameObject.SetActive(true);
				loadingBar.localScale = new Vector3(0f, 1f, 1f);
				voiceAmplitude = 0f;
				UpdateBackgroundColor();
			}
		}
		if (loadingIcon.gameObject.activeSelf)
		{
			loadingIcon.rectTransform.localRotation = Quaternion.Euler(0f, 0f, Mathf.Floor(Time.realtimeSinceStartup * 6f % 12f) * -30f);
		}
		if (!isReadyLobby && readyProgress != sessionPlayer.readyProgress && sessionPlayer.readyProgress != 1f)
		{
			readyProgress = sessionPlayer.readyProgress;
			loadingPercentage.text = string.Format("{0}<size=9>%</size>", Mathf.RoundToInt(Mathf.Clamp(readyProgress, 0.01f, 0.99f) * 100f));
			loadingBar.localScale = new Vector3(readyProgress, 1f, 1f);
		}
		if (isReadyLobby && !playerColor.gameObject.activeSelf)
		{
			playerColor.gameObject.SetActive(true);
			mute.gameObject.SetActive(true);
		}
		if (!SessionPlayer.IsReady && this.voiceMode != VoiceMode.Unready)
		{
			this.voiceMode = VoiceMode.Unready;
			voiceIcon.sprite = voiceIcons[(int)this.voiceMode];
			muteTooltip.text = "Voice chat is disabled until you finish\ndownloading UGC from the server.";
		}
		if (nickname.text != sessionPlayer.playerName)
		{
			nickname.text = sessionPlayer.playerName;
		}
		if (!isReadyLobby || !SessionPlayer.IsReady)
		{
			return;
		}
		if (hue != sessionPlayer.networkPlayer.Hue)
		{
			hue = sessionPlayer.networkPlayer.Hue;
			playerColor.color = Color.HSVToRGB(hue, 0.8f, 0.7f);
		}
		if (!ping.gameObject.activeSelf)
		{
			ping.gameObject.SetActive(true);
		}
		if (pingValue != sessionPlayer.networkPlayer.ping)
		{
			pingValue = sessionPlayer.networkPlayer.ping;
			ping.text = pingValue + " ms";
		}
		VoiceMode voiceMode = ((!sessionPlayer.networkPlayer.isLocallyMuted && (!sessionPlayer.networkPlayer.isLocalPlayer || !sessionPlayer.networkPlayer.isVoiceEnabled || !VoiceManager.IsMuted)) ? ((sessionPlayer.networkPlayer.isVoiceEnabled && !sessionPlayer.networkPlayer.isDeafened) ? ((!sessionPlayer.networkPlayer.isMuted) ? VoiceMode.Enabled : VoiceMode.SelfMuted) : VoiceMode.Disabled) : VoiceMode.Muted);
		if (this.voiceMode != voiceMode)
		{
			this.voiceMode = voiceMode;
			voiceIcon.sprite = voiceIcons[(int)this.voiceMode];
			string text = ((!sessionPlayer.networkPlayer.isLocalPlayer) ? "Click to mute or unmute this player\njust for you. They won't know.\n<i>* This is saved between sessions.</i>\n\n" : "Click to mute or unmute your own mic.\n<i>* Saved separately for VR / desktop mode.</i>\n\n");
			switch (this.voiceMode)
			{
			case VoiceMode.Muted:
				text = ((!sessionPlayer.networkPlayer.isLocalPlayer) ? (text + "This player is currently muted only\nfor you. They can still hear you if you\n(and them) have enabled voice chat\nand you haven't muted your mic.") : (text + "You've muted your mic. You can hear\nothers but they can't hear you."));
				break;
			case VoiceMode.Disabled:
				text = ((!sessionPlayer.networkPlayer.isLocalPlayer) ? (text + "This player has disabled voice chat.\nThey can't speak or hear anyone.") : (text + "You've disabled voice chat.\nYou can't speak or hear other players."));
				break;
			case VoiceMode.SelfMuted:
				if (!sessionPlayer.networkPlayer.isLocalPlayer)
				{
					text += "This player has muted their mic,\nbut they can still hear you\n(if you haven't disabled voice\nchat or muted your mic).";
				}
				break;
			case VoiceMode.Enabled:
				text = ((!sessionPlayer.networkPlayer.isLocalPlayer) ? (text + "This player has enabled voice chat.") : (text + "You've enabled voice chat."));
				break;
			}
			muteTooltip.text = text;
			if (sessionPlayer.networkPlayer.isLocalPlayer && this.voiceMode == VoiceMode.Disabled)
			{
				voiceAmplitude = 0f;
				UpdateBackgroundColor();
			}
		}
		if (this.voiceMode == VoiceMode.Enabled && voiceAmplitude != sessionPlayer.networkPlayer.voiceAmplitude)
		{
			float num = ((sessionPlayer.networkPlayer.voiceAmplitude <= 0f) ? 0f : Mathf.Sqrt(Mathf.Clamp01(sessionPlayer.networkPlayer.voiceAmplitude * 20f)));
			if (voiceAmplitude != num)
			{
				voiceAmplitude = num;
				UpdateBackgroundColor();
			}
		}
	}

	private void OnClickMute()
	{
		if (!isReadyLobby || !SessionPlayer.IsReady)
		{
			return;
		}
		if (sessionPlayer.networkPlayer.isLocalPlayer)
		{
			if (VoiceManager.IsVoiceEnabled)
			{
				VoiceManager.SetMuted(!VoiceManager.IsMuted);
			}
			else
			{
				VoiceManager.IsVoiceEnabled = true;
			}
		}
		else
		{
			NetworkPlayer networkPlayer = sessionPlayer.networkPlayer;
			networkPlayer.isLocallyMuted = !networkPlayer.isLocallyMuted;
			VoiceManager.SetLocallyMuted(sessionPlayer.deviceIdentifier, sessionPlayer.networkPlayer.isLocallyMuted);
		}
	}

	private void UpdateBackgroundColor()
	{
		if (mute.enabled)
		{
			background.color = highlightColor.ChangeAlpha(highlightColor.a + voiceAmplitude * 0.2f);
		}
		else
		{
			background.color = defaultColor.ChangeAlpha(defaultColor.a + voiceAmplitude * 0.1f);
		}
	}

	private void OnClickKick()
	{
		if (sessionPlayer.playerIndex >= 1)
		{
			kick.gameObject.SetActive(false);
			ban.gameObject.SetActive(false);
			NetworkManager.NetworkLog("You've been kicked from this room.", true, sessionPlayer.playerIndex);
			NetworkManager.NetworkLog(sessionPlayer.playerName + " was kicked.", true, sessionPlayer.playerIndex - 100);
			this.Invoke(() =>
			{
				sessionPlayer.conn.Disconnect();
			}, 0.5f);
		}
	}

	private void OnClickBan()
	{
		if (sessionPlayer.playerIndex >= 1)
		{
			kick.gameObject.SetActive(false);
			ban.gameObject.SetActive(false);
			NetworkManager.NetworkLog("You've been banned from this room. (My mom said we can't be friends anymore.)", true, sessionPlayer.playerIndex);
			NetworkManager.NetworkLog(sessionPlayer.playerName + " was banned.", true, sessionPlayer.playerIndex - 100);
			NetworkManager.BanPlayer(sessionPlayer);
			this.Invoke(() =>
			{
				sessionPlayer.conn.Disconnect();
			}, 0.5f);
		}
	}

	public void OnPointerEnter(PointerEventData data)
	{
		mute.image.enabled = true;
		mute.enabled = true;
		voiceIcon.color = voiceIcon.color.ChangeAlpha(1f);
		UpdateBackgroundColor();
		if (!NetworkManager.IsClientOnly && sessionPlayer.playerIndex > 0)
		{
			kick.gameObject.SetActive(true);
			ban.gameObject.SetActive(true);
		}
	}

	public void OnPointerExit(PointerEventData data)
	{
		mute.image.enabled = false;
		mute.enabled = false;
		voiceIcon.color = voiceIcon.color.ChangeAlpha(0.5f);
		UpdateBackgroundColor();
		if (kick.gameObject.activeSelf)
		{
			kick.gameObject.SetActive(false);
			ban.gameObject.SetActive(false);
		}
	}

	private void OnDisable()
	{
		OnPointerExit(null);
	}
}
