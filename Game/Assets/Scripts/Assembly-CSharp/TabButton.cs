using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class TabButton : MonoBehaviour
{
	private static TabButton selectedTab;

	public bool isSelected;

	[SerializeField]
	private GameObject leftPanel;

	[SerializeField]
	private GameObject rightPanel;

	private Button button;

	private TextMeshProUGUI title;

	private ColorBlock selectedColorBlock;

	private ColorBlock disabledColorBlock;

	private Color selectedTextColor;

	private Color disabledTextColor;

	private void Awake()
	{
		button = GetComponent<Button>();
		title = GetComponentInChildren<TextMeshProUGUI>();
		if (isSelected)
		{
			selectedTab = this;
		}
		selectedColorBlock = button.colors;
		disabledColorBlock = button.colors;
		disabledColorBlock.normalColor = button.colors.disabledColor;
		selectedTextColor = title.color;
		disabledTextColor = title.color;
		disabledTextColor.a = 0.3f;
		button.colors = (isSelected ? selectedColorBlock : disabledColorBlock);
		title.color = (isSelected ? selectedTextColor : disabledTextColor);
	}

	public void Clicked()
	{
		SetSelected(true);
	}

	public void SetSelected(bool selected)
	{
		if (isSelected == selected)
		{
			return;
		}
		if (selected)
		{
			if ((bool)selectedTab)
			{
				selectedTab.SetSelected(false);
			}
			selectedTab = this;
		}
		isSelected = selected;
		button.colors = (selected ? selectedColorBlock : disabledColorBlock);
		title.color = (selected ? selectedTextColor : disabledTextColor);
		leftPanel.SetActive(selected);
		rightPanel.SetActive(selected);
	}
}
