using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

public class SaveMenu : MonoBehaviour
{
	private const string counterText = "Items in this room: <color=#A7CBD9><b>{0}</b></color>\n<size=12><color=#A7CBD9><b>{1}</b></color> object{2}, <color=#A7CBD9><b>{3}</b></color> system{4} and <color=#A7CBD9><b>{5}</b></color> game{6}.</size>";

	private static SaveMenu instance;

	public Text counter;

	private Transform scrollView;

	private Transform firstSlot;

	private Transform lastSlot;

	private RectTransform centerOffsetOverrider;

	private float lastPosition;

	private void Awake()
	{
		instance = this;
		firstSlot = GetComponentsInChildren<SaveSlot>()[1].transform;
		for (int i = 0; i < Settings.MaxSaveSlots; i++)
		{
			lastSlot = Object.Instantiate(firstSlot.gameObject, firstSlot.transform.parent).transform;
		}
		scrollView = firstSlot.transform.parent.parent.parent;
		centerOffsetOverrider = new GameObject("CenterOffsetOverrider").AddComponent<RectTransform>();
		centerOffsetOverrider.gameObject.AddComponent<LayoutElement>().ignoreLayout = true;
		centerOffsetOverrider.gameObject.AddComponent<CanvasGroup>().blocksRaycasts = false;
		centerOffsetOverrider.gameObject.AddComponent<Image>().color = Color.clear;
		centerOffsetOverrider.SetParent(firstSlot.transform.parent);
		centerOffsetOverrider.localPosition = Vector3.zero;
		centerOffsetOverrider.localRotation = Quaternion.identity;
		centerOffsetOverrider.localScale = Vector3.one;
	}

	private void OnEnable()
	{
		RefreshItemCounter();
	}

	private void Update()
	{
		if (lastPosition != firstSlot.transform.position.y)
		{
			lastPosition = firstSlot.transform.position.y;
			float num = (firstSlot.transform.position.y + lastSlot.transform.position.y) / 2f;
			float y = ((scrollView.position.y - num > 0f) ? (scrollView.position.y - lastSlot.transform.position.y) : (scrollView.position.y - firstSlot.transform.position.y));
			centerOffsetOverrider.position = new Vector3(centerOffsetOverrider.position.x, y, centerOffsetOverrider.position.z);
		}
	}

	public static void RefreshItemCounter(bool delay = false)
	{
		if (instance == null || !instance.isActiveAndEnabled)
		{
			return;
		}
		int num = 0;
		int num2 = 0;
		int num3 = 0;
		int num4 = 0;
		foreach (KeyValuePair<string, List<GameObject>> spawnedHash in PropManager.spawnedHashes)
		{
			Prop prop;
			if (PropManager.GetProp(spawnedHash.Key, out prop))
			{
				List<GameObject> value = spawnedHash.Value;
				if (prop.type == "System")
				{
					num2 += value.Count;
				}
				else if (prop.type == "Media")
				{
					num3 += value.Count;
				}
				else
				{
					num += value.Count;
				}
				num4 += value.Count;
			}
		}
		instance.counter.text = string.Format("Items in this room: <color=#A7CBD9><b>{0}</b></color>\n<size=12><color=#A7CBD9><b>{1}</b></color> object{2}, <color=#A7CBD9><b>{3}</b></color> system{4} and <color=#A7CBD9><b>{5}</b></color> game{6}.</size>", num4, num, (num == 1) ? "" : "s", num2, (num2 == 1) ? "" : "s", num3, (num3 == 1) ? "" : "s");
	}
}
