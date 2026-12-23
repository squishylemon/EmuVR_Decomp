using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

public class InventoryMenu : MonoBehaviour
{
	private static bool reloadInventory = true;

	public GameObject menuButtonPrefab;

	public GameObject inventoryScrollViewPrefab;

	public RectTransform content;

	public RectTransform targetContainer;

	private List<InventoryMenuButton> menuButtonList = new List<InventoryMenuButton>();

	private InventoryMenuButton _selected;

	public InventoryMenuButton Selected
	{
		get
		{
			return _selected;
		}
		set
		{
			if (_selected != value)
			{
				if (_selected != null)
				{
					HideInventory(_selected);
					_selected.SetSelected(false);
				}
				_selected = value;
				if (_selected != null)
				{
					_selected.SetSelected(true);
					ShowInventory(_selected);
				}
			}
		}
	}

	private void Awake()
	{
		targetContainer.GetComponentInChildren<InventoryScrollView>().gameObject.SetActive(false);
	}

	private void OnEnable()
	{
		if (!reloadInventory)
		{
			return;
		}
		reloadInventory = false;
		InventoryMenuButton[] componentsInChildren = GetComponentsInChildren<InventoryMenuButton>();
		foreach (InventoryMenuButton obj in componentsInChildren)
		{
			InventoryScrollView inventoryScrollView = obj.inventoryScrollView;
			Object.DestroyImmediate(((object)inventoryScrollView != null) ? inventoryScrollView.gameObject : null);
			Object.DestroyImmediate(obj.gameObject);
		}
		menuButtonList.Clear();
		InventoryScrollView.ItemType[] array = new InventoryScrollView.ItemType[4]
		{
			InventoryScrollView.ItemType.Objects,
			InventoryScrollView.ItemType.Objects_UGC,
			InventoryScrollView.ItemType.Screens,
			InventoryScrollView.ItemType.Systems
		};
		for (int i = 0; i < array.Length; i++)
		{
			InventoryScrollView.ItemType itemType = array[i];
			if (itemType != InventoryScrollView.ItemType.Objects_UGC || (Settings.UGCSorting >= 3 && PropManager.HasUGC))
			{
				InventoryMenuButton component = Object.Instantiate(menuButtonPrefab, content).GetComponent<InventoryMenuButton>();
				component.title.SetText(itemType.ToString());
				component.itemType = itemType;
				component.owner = this;
				menuButtonList.Add(component);
				if (itemType == InventoryScrollView.ItemType.Objects_UGC)
				{
					component.title.SetText("Objects (UGC)");
				}
			}
		}
		foreach (string item in from item in GamesManager.FindScannedMedia()
			orderby item
			select item)
		{
			InventoryMenuButton component2 = Object.Instantiate(menuButtonPrefab, content).GetComponent<InventoryMenuButton>();
			component2.title.SetText(item);
			component2.itemType = InventoryScrollView.ItemType.Games;
			component2.medium = item;
			component2.owner = this;
			menuButtonList.Add(component2);
			InventoryScrollView component3 = Object.Instantiate(inventoryScrollViewPrefab, targetContainer).GetComponent<InventoryScrollView>();
			component3.gameObject.name = item;
			component3.itemType = InventoryScrollView.ItemType.Games;
			component3.medium = item;
			component2.inventoryScrollView = component3;
			component3.gameObject.SetActive(false);
		}
		StartCoroutine(AutoSelectFirst());
	}

	private IEnumerator AutoSelectFirst()
	{
		yield return null;
		Selected = menuButtonList.First((InventoryMenuButton item) => item.itemType == InventoryScrollView.ItemType.Systems);
	}

	private void HideInventory(InventoryMenuButton selected)
	{
		if (selected.inventoryScrollView != null)
		{
			selected.inventoryScrollView.gameObject.SetActive(false);
		}
	}

	private void ShowInventory(InventoryMenuButton selected)
	{
		if (selected.inventoryScrollView != null)
		{
			selected.inventoryScrollView.gameObject.SetActive(true);
			return;
		}
		InventoryScrollView component = Object.Instantiate(inventoryScrollViewPrefab, targetContainer).GetComponent<InventoryScrollView>();
		component.gameObject.name = selected.title.text;
		component.itemType = selected.itemType;
		component.medium = selected.medium;
		selected.inventoryScrollView = component;
	}

	public static void ReloadInventory()
	{
		reloadInventory = true;
	}
}
