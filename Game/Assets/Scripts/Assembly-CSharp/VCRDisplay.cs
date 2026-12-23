using System;
using TMPro;
using UnityEngine;

public class VCRDisplay : MonoBehaviour
{
	public bool _12HoursMode;

	public GameObject play;

	public GameObject am;

	public GameObject pm;

	public TextMeshProUGUI hourText;

	public TextMeshProUGUI hoursText;

	public TextMeshProUGUI minutesText;

	public GameObject colon;

	public GameObject playIcon;

	private GameSystem gameSystem;

	private int hours = -1;

	private int minutes = -1;

	private int seconds = -1;

	private void Start()
	{
		gameSystem = GetComponentInParent<GameSystem>();
		play.SetActive(false);
		playIcon.SetActive(false);
		hours = (minutes = (seconds = -1));
	}

	private void Update()
	{
		GameSystem obj = gameSystem;
		if ((((object)obj != null) ? obj.SystemState : null) != null && gameSystem.SystemState.IsOn != play.activeSelf)
		{
			play.SetActive(gameSystem.SystemState.IsOn);
			playIcon.SetActive(gameSystem.SystemState.IsOn);
			hours = (minutes = (seconds = -1));
		}
		if (play.activeSelf)
		{
			if (!colon.activeSelf)
			{
				colon.SetActive(true);
			}
			if (am.activeSelf)
			{
				am.SetActive(false);
			}
			if (pm.activeSelf)
			{
				pm.SetActive(false);
			}
			TimeSpan timeSpan = TimeSpan.FromSeconds(gameSystem.videoTime);
			if (hours != timeSpan.Hours)
			{
				hours = timeSpan.Hours % 10;
				hourText.text = hours.ToString("0:");
				hourText.gameObject.SetActive(hours > 0);
			}
			if (minutes != timeSpan.Minutes)
			{
				minutes = timeSpan.Minutes;
				hoursText.text = minutes.ToString("00");
			}
			if (seconds != timeSpan.Seconds)
			{
				seconds = timeSpan.Seconds;
				minutesText.text = seconds.ToString("00");
			}
			return;
		}
		if (hourText.gameObject.activeSelf)
		{
			hourText.gameObject.SetActive(false);
		}
		bool flag = DateTime.Now.Second % 2 == 0;
		if (colon.activeSelf != flag)
		{
			colon.SetActive(flag);
		}
		if (hours != TimeManager.TimeSpan.Hours)
		{
			hours = TimeManager.TimeSpan.Hours;
			if (_12HoursMode)
			{
				DateTime dateTime = default(DateTime).Add(TimeManager.TimeSpan);
				hoursText.text = dateTime.ToString("hh");
				bool flag2 = dateTime.ToString("tt").Equals("AM");
				am.SetActive(flag2);
				pm.SetActive(!flag2);
			}
			else
			{
				hoursText.text = hours.ToString("00");
			}
		}
		if (minutes != TimeManager.TimeSpan.Minutes)
		{
			minutes = TimeManager.TimeSpan.Minutes;
			minutesText.text = minutes.ToString("00");
		}
	}
}
