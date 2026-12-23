using UnityEngine;

public class SettingsWizard : MonoBehaviour
{
	private int value;

	private void Awake()
	{
		if (Settings.NoFilePermission)
		{
			base.transform.Find("FilePermissionWarning").gameObject.SetActive(true);
			return;
		}
		value = Settings.RandomEvents;
		if (value >= 0)
		{
			Object.Destroy(base.gameObject);
		}
	}

	public void SetValue(int value)
	{
		this.value = value;
	}

	public void Confirm()
	{
		Settings.RandomEvents = value;
		Object.Destroy(base.gameObject);
	}
}
