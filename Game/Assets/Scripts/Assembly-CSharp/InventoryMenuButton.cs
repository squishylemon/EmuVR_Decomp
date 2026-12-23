using System;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class InventoryMenuButton : MonoBehaviour
{
	public TextMeshProUGUI title;

	[SerializeField]
	private Button button;

	[SerializeField]
	private Color selectedColor;

	[SerializeField]
	private GameObject leftArrow;

	[SerializeField]
	private GameObject rightArrow;

	private ColorBlock originalColorBlock;

	private ColorBlock selectedColorBlock;

	private Color normalColor;

	[NonSerialized]
	public InventoryMenu owner;

	[NonSerialized]
	public InventoryScrollView inventoryScrollView;

	[NonSerialized]
	public InventoryScrollView.ItemType itemType;

	[NonSerialized]
	public string medium;

	private void Awake()
	{
		originalColorBlock = button.colors;
		selectedColorBlock = button.colors;
		selectedColorBlock.normalColor = selectedColor;
		selectedColorBlock.highlightedColor = selectedColor;
	}

	public void Clicked()
	{
		owner.Selected = this;
	}

	public void SetSelected(bool selected)
	{
		button.colors = (selected ? selectedColorBlock : originalColorBlock);
		rightArrow.SetActive(selected);
	}
}
