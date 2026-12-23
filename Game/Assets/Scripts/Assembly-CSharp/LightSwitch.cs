using EmuVR.InputManager;
using UnityEngine;

public class LightSwitch : MonoBehaviour, ISelectableMessage
{
	public FanController fanController;

	public AudioSource audioSource;

	public Transform button;

	public Vector3 rotationOn;

	public Vector3 rotationOff;

	private void Awake()
	{
		fanController.lightSwitch = this;
	}

	private void Update()
	{
		if (fanController.LightEnabled && SelectableManager.SelectedObject == base.gameObject && !InputManager.GetButton(Button.UberModifier))
		{
			if (InputManager.GetButtonDown(Button.VolumeUp))
			{
				fanController.CmdChangeDimmer(true);
			}
			else if (InputManager.GetButtonDown(Button.VolumeDown))
			{
				fanController.CmdChangeDimmer(false);
			}
		}
	}

	public void SetSwitchState(bool isOn)
	{
		button.localRotation = Quaternion.Euler(isOn ? rotationOn : rotationOff);
	}

	public void PlaySwitchSound()
	{
		audioSource.Play();
	}

	public void Action1()
	{
		fanController.LightEnabled = !fanController.LightEnabled;
	}

	public void OnGestureMessage(FingerGestureMessage message)
	{
		if (message.Validate(GestureActionType.PowerOn))
		{
			if (fanController.LightEnabled != message.forward)
			{
				fanController.LightEnabled = message.forward;
			}
			else
			{
				message.Fail();
			}
		}
	}
}
