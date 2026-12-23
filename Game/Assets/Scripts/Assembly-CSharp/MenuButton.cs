using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class MenuButton : MonoBehaviour
{
	private static MenuButton selectedButton;

	[SerializeField]
	private Button button;

	[SerializeField]
	private Color selectedColor;

	[SerializeField]
	private TextMeshProUGUI title;

	[SerializeField]
	private GameObject leftArrow;

	[SerializeField]
	private GameObject rightArrow;

	[SerializeField]
	private GameObject panel;

	[SerializeField]
	private bool startSelected;

	private ColorBlock originalColorBlock;

	private ColorBlock selectedColorBlock;

	public bool isSelected
	{
		get
		{
			return selectedButton == this;
		}
	}

	public bool interactable
	{
		get
		{
			return button.interactable;
		}
		set
		{
			button.interactable = value;
		}
	}

	private void Awake()
	{
		originalColorBlock = button.colors;
		selectedColorBlock = button.colors;
		selectedColorBlock.normalColor = selectedColor;
		selectedColorBlock.highlightedColor = selectedColor;
		selectedColorBlock.disabledColor = selectedColor * 0.4f;
		if (startSelected)
		{
			Select();
		}
	}

	private void Update()
	{
		if ((bool)title && title.alpha == 1f != button.IsInteractable())
		{
			title.alpha = (button.IsInteractable() ? 1f : 0.4f);
		}
	}

	public void Select()
	{
		if ((bool)selectedButton)
		{
			selectedButton.panel.SetActive(false);
			selectedButton.rightArrow.SetActive(false);
			selectedButton.button.colors = selectedButton.originalColorBlock;
		}
		panel.SetActive(true);
		rightArrow.SetActive(true);
		button.colors = selectedColorBlock;
		selectedButton = this;
	}
}
