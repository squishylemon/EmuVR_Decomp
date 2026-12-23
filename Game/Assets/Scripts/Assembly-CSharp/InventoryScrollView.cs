using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using EmuVR.InputManager;
using UnityEngine;
using UnityEngine.UI;

public class InventoryScrollView : MonoBehaviour
{
	public enum ItemType
	{
		Objects = 0,
		Objects_UGC = 1,
		Screens = 2,
		Systems = 3,
		Games = 4
	}

	[NonSerialized]
	public ItemType itemType;

	[NonSerialized]
	public string medium;

	private readonly Vector2 PIVOT_TOP = new Vector2(0.5f, 1f);

	private readonly Vector2 PIVOT_BOTTOM = new Vector2(0.5f, 0f);

	public GameObject InventoryItemPrefab;

	public RectTransform viewport;

	public RectTransform content;

	private List<InventoryItem> inventoryItemList = new List<InventoryItem>();

	private bool inited;

	private float itemHeight;

	private float itemPaddedHeight;

	private float lastScrollPos = -1f;

	private bool handGrabNextFrame;

	private bool delayLabels;

	private bool instantPopulate;

	private bool shouldRepopulateGames;

	private WaitForSecondsRealtime populateItemsWait = new WaitForSecondsRealtime(0.065f);

	private Coroutine populateItemsCoroutine;

	private void Start()
	{
		GridLayoutGroup component = content.GetComponent<GridLayoutGroup>();
		itemHeight = component.cellSize.y;
		itemPaddedHeight = component.cellSize.y + component.spacing.y;
		if (!inited)
		{
			inited = true;
			CoroutineManager.Stop(populateItemsCoroutine);
			populateItemsCoroutine = CoroutineManager.Start(PopulateItems());
		}
	}

	private void OnEnable()
	{
		if (shouldRepopulateGames)
		{
			inited = true;
			shouldRepopulateGames = false;
			for (int num = inventoryItemList.Count - 1; num >= 0; num--)
			{
				UnityEngine.Object.Destroy(inventoryItemList[num].gameObject);
			}
			inventoryItemList.Clear();
			CoroutineManager.Stop(populateItemsCoroutine);
			populateItemsCoroutine = CoroutineManager.Start(PopulateItems());
		}
	}

	public static void RepopulateAllGames()
	{
		if (!Settings.SortMatchingGames)
		{
			return;
		}
		InventoryScrollView[] componentsInChildren = MainMenu.Instance.GetComponentsInChildren<InventoryScrollView>(true);
		foreach (InventoryScrollView inventoryScrollView in componentsInChildren)
		{
			if (inventoryScrollView.itemType == ItemType.Games)
			{
				inventoryScrollView.shouldRepopulateGames = true;
			}
		}
	}

	private IEnumerator PopulateItems()
	{
		List<Prop> list = null;
		if (itemType == ItemType.Objects)
		{
			list = PropManager.GetProps("Objects").ToList();
			List<Prop> list2 = PropManager.GetProps("Objects (UGC)").ToList();
			if (Settings.UGCSorting < 3 && list2.Count > 0)
			{
				if (Settings.UGCSorting == 0)
				{
					list2.Sort((Prop a, Prop b) => a.name.CompareTo(b.name));
					list2.AddRange(list);
					list = list2;
				}
				else if (Settings.UGCSorting == 1)
				{
					list2.Sort((Prop a, Prop b) => a.name.CompareTo(b.name));
					list.AddRange(list2);
				}
				else
				{
					list.AddRange(list2);
					list.Sort((Prop a, Prop b) => a.name.CompareTo(b.name));
				}
			}
		}
		if (itemType == ItemType.Objects_UGC && Settings.UGCSorting == 3)
		{
			list = PropManager.GetProps("Objects (UGC)").ToList();
			list.Sort((Prop a, Prop b) => a.name.CompareTo(b.name));
		}
		if (itemType == ItemType.Screens)
		{
			List<Prop> source = PropManager.GetProps("Screens").ToList();
			list = source.Where((Prop item) => !item.IsUGC).ToList();
			list.AddRange(from item in source
				where item.IsUGC
				orderby item.name
				select item);
		}
		int itemIndex = 0;
		if (list != null)
		{
			foreach (Prop item in list)
			{
				InventoryItem component = UnityEngine.Object.Instantiate(InventoryItemPrefab, content).GetComponent<InventoryItem>();
				component.prop = item;
				component.SetContainerSize(0.01f);
				inventoryItemList.Add(component);
				lastScrollPos = -1f;
				itemIndex++;
				if (itemIndex % 4 == 0)
				{
					yield return populateItemsWait;
				}
			}
		}
		itemIndex = 0;
		if (itemType == ItemType.Systems)
		{
			list = PropManager.GetProps("Systems");
			List<Prop> list3 = new List<Prop>();
			HashSet<string> hashSet = new HashSet<string>();
			foreach (Prop item2 in list)
			{
				string[] array = item2.media.Split('|');
				if (array[0] != "Generic")
				{
					list3.Add(item2);
					string[] array2 = array;
					foreach (string text in array2)
					{
						hashSet.Add(text.ToLower());
					}
				}
			}
			Prop prop = PropManager.FindSystem("Generic");
			foreach (string item3 in GamesManager.FindScannedMedia())
			{
				if (!hashSet.Contains(item3.ToLower()) && PropManager.FindMedium(item3).media == "Generic")
				{
					list3.Add(new Prop
					{
						name = item3,
						guid = prop.guid,
						media = item3,
						is_system = true,
						prefab = prop.prefab,
						polycount = prop.polycount
					});
				}
			}
			list3.Sort((Prop a, Prop b) => a.name.CompareTo(b.name));
			foreach (Prop item4 in list3)
			{
				InventoryItem component2 = UnityEngine.Object.Instantiate(InventoryItemPrefab, content).GetComponent<InventoryItem>();
				component2.prop = item4;
				component2.medium = item4.media.Split('|')[0];
				component2.SetContainerSize(0.01f);
				inventoryItemList.Add(component2);
				lastScrollPos = -1f;
				int num = itemIndex + 1;
				itemIndex = num;
				if (num % 4 == 0)
				{
					yield return populateItemsWait;
				}
			}
		}
		itemIndex = 0;
		if (itemType != ItemType.Games)
		{
			yield break;
		}
		shouldRepopulateGames = false;
		IOrderedEnumerable<Game> orderedEnumerable = ((!Settings.SortMatchingGames || NetworkManager.IsSinglePlayer) ? (from item in GamesManager.FindGamesOfMedium(medium)
			orderby item.name
			select item) : (from game in GamesManager.FindGamesOfMedium(medium)
			orderby GamesManager.GetCrcDesyncState(game.crc), game.name
			select game));
		instantPopulate = orderedEnumerable.Count() > Settings.InstantPopulateThreshold;
		delayLabels = orderedEnumerable.Count() > Settings.LabelsDelayThreshold;
		foreach (Game item5 in orderedEnumerable)
		{
			if (Settings.SortMatchingGames && shouldRepopulateGames && !content.gameObject.activeInHierarchy)
			{
				yield break;
			}
			InventoryItem component3 = UnityEngine.Object.Instantiate(InventoryItemPrefab, content).GetComponent<InventoryItem>();
			component3.medium = medium;
			component3.gamePath = item5.path;
			component3.delayLabel = delayLabels;
			component3.SetContainerSize(0.01f);
			inventoryItemList.Add(component3);
			lastScrollPos = -1f;
			if (!instantPopulate)
			{
				int num = itemIndex + 1;
				itemIndex = num;
				if (num % 4 == 0)
				{
					yield return populateItemsWait;
				}
			}
		}
	}

	private void Update()
	{
		if ((bool)VRInputModule.Selected && VRInputModule.Selected.transform.IsChildOf(base.transform) && (InputManager.GetButtonUp(EmuVR.InputManager.Button.GrabObject) || handGrabNextFrame))
		{
			InventoryItem componentInParent = VRInputModule.Selected.GetComponentInParent<InventoryItem>();
			if ((object)componentInParent != null)
			{
				componentInParent.GrabInstance(handGrabNextFrame);
			}
		}
		handGrabNextFrame = HandPointer.GetPointingHandGrabDown();
	}

	private void LateUpdate()
	{
		if (!content.gameObject.activeInHierarchy)
		{
			return;
		}
		float num = (float)(int)(content.anchoredPosition.y * 1000f) / 1000f;
		if (lastScrollPos == num)
		{
			return;
		}
		float num2 = num / itemPaddedHeight * 4f;
		float num3 = num2 - 8f;
		float num4 = num2 + 12f;
		for (int i = 0; i < inventoryItemList.Count; i++)
		{
			InventoryItem inventoryItem = inventoryItemList[i];
			if (inventoryItem.rectTransform == null)
			{
				return;
			}
			if ((float)i < num3 || (float)i > num4)
			{
				inventoryItem.SetContainerSize(0f);
				continue;
			}
			float num5 = 0f - num - inventoryItem.rectTransform.anchoredPosition.y;
			float num6 = 1f;
			if (num5 < viewport.rect.height / 2f)
			{
				if (inventoryItem.container.pivot != PIVOT_BOTTOM)
				{
					inventoryItem.container.pivot = PIVOT_BOTTOM;
				}
				num5 += itemHeight * 0.5f;
				num6 = Mathf.Clamp01(num5 / itemPaddedHeight);
			}
			else
			{
				if (inventoryItem.container.pivot != PIVOT_TOP)
				{
					inventoryItem.container.pivot = PIVOT_TOP;
				}
				num5 = viewport.rect.height - num5 + itemHeight * 0.5f;
				num6 = Mathf.Clamp01(num5 / itemPaddedHeight);
			}
			Vector3 anchoredPosition3D = inventoryItem.rectTransform.anchoredPosition3D;
			anchoredPosition3D.z = (1f - num6) * (1f - num6) * 60f;
			inventoryItem.rectTransform.anchoredPosition3D = anchoredPosition3D;
			inventoryItem.SetContainerSize(num6);
		}
		lastScrollPos = num;
	}
}
