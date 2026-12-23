using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

public class InputFieldSelectable : InputField
{
	private bool wasFocused;

	private bool justSelected;

	private float lastSelectedTime = -1f;

	private int selectionStart;

	private int selectionEnd;

	private int lastSelectionStart;

	private int lastSelectionEnd;

	public override void OnPointerDown(PointerEventData eventData)
	{
		int drawStart = m_DrawStart;
		base.OnPointerDown(eventData);
		if (!wasFocused || Time.realtimeSinceStartup - lastSelectedTime < 0.4f)
		{
			selectionStart = 0;
			selectionEnd = base.text.Length;
			lastSelectedTime = -1f;
		}
		else
		{
			Vector2 localPoint;
			RectTransformUtility.ScreenPointToLocalPointInRectangle(base.textComponent.rectTransform, eventData.position, eventData.pressEventCamera, out localPoint);
			selectionStart = GetCharacterIndexFromPosition(localPoint) + drawStart;
			selectionEnd = selectionStart;
			lastSelectedTime = Time.realtimeSinceStartup;
		}
		justSelected = true;
	}

	public override void OnSelect(BaseEventData eventData)
	{
		base.OnSelect(eventData);
		if (!(eventData is PointerEventData))
		{
			selectionStart = lastSelectionStart;
			selectionEnd = lastSelectionEnd;
		}
		justSelected = true;
	}

	protected override void LateUpdate()
	{
		base.LateUpdate();
		if (justSelected)
		{
			base.selectionAnchorPosition = selectionStart;
			base.selectionFocusPosition = selectionEnd;
			ForceLabelUpdate();
			justSelected = false;
		}
		if (base.isFocused)
		{
			lastSelectionStart = base.selectionAnchorPosition;
			lastSelectionEnd = base.selectionFocusPosition;
		}
		wasFocused = base.isFocused;
	}

	public void InputText(string newText)
	{
		if (base.text.Length > 0)
		{
			base.text = base.text.Substring(0, lastSelectionStart) + newText + base.text.Substring(lastSelectionEnd, base.text.Length - lastSelectionEnd);
		}
		else
		{
			base.text = newText;
		}
		justSelected = true;
		lastSelectionStart += newText.Length;
		lastSelectionEnd = lastSelectionStart;
	}

	public void Backspace()
	{
		if (lastSelectionEnd != lastSelectionStart)
		{
			InputText("");
		}
		else if (base.text.Length > 0 && lastSelectionStart > 0)
		{
			base.text = base.text.Substring(0, lastSelectionStart - 1) + base.text.Substring(lastSelectionEnd, base.text.Length - lastSelectionEnd);
			justSelected = true;
			lastSelectionStart--;
			lastSelectionEnd = lastSelectionStart;
		}
	}
}
