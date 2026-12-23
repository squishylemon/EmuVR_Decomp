using System;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;

public class VirtualKey : MonoBehaviour, IPointerDownHandler, IEventSystemHandler, IPointerEnterHandler
{
	public TextMeshProUGUI label;

	[NonSerialized]
	public VirtualKeyboard virtualKeyboard;

	public void OnPointerDown(PointerEventData eventData)
	{
		VirtualKeyboard.InputField.ActivateInputField();
		if (!(label == null))
		{
			if (label.text.Length == 1)
			{
				VirtualKeyboard.InputField.InputText(label.text);
			}
			else if (label.text == "Backspace")
			{
				VirtualKeyboard.InputField.Backspace();
			}
			else if (label.text == "Clear")
			{
				VirtualKeyboard.InputField.text = string.Empty;
			}
			else if (label.text.EqualsIgnoreCase("shift"))
			{
				virtualKeyboard.ToggleCapslock();
			}
			virtualKeyboard.PlayClip(true);
			VibrationManager.VibrateActiveHand(0.3f, 50);
		}
	}

	public void OnPointerEnter(PointerEventData eventData)
	{
		virtualKeyboard.PlayClip(false);
		VibrationManager.VibrateActiveHand(0.05f, 7);
	}
}
