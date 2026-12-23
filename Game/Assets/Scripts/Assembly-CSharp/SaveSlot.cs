using System;
using System.Collections;
using Mirror;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.UI;

public class SaveSlot : MonoBehaviour
{
	[SerializeField]
	private Text title;

	[SerializeField]
	private Image panelImage;

	[SerializeField]
	private RawImage thumbnail;

	[SerializeField]
	private RectTransform buttonsPanel;

	[SerializeField]
	private Button saveButton;

	[SerializeField]
	private Button loadButton;

	[SerializeField]
	private Button clearButton;

	[SerializeField]
	private Button newButton;

	[SerializeField]
	private RectTransform saveDialog;

	[SerializeField]
	private RectTransform loadDialog;

	[SerializeField]
	private RectTransform clearDialog;

	[SerializeField]
	private RectTransform newDialog;

	[SerializeField]
	private Dropdown newSpawnGames;

	[SerializeField]
	private Toggle newSpawnObjects;

	[SerializeField]
	private Image flash;

	[SerializeField]
	private Color highlightColor;

	[SerializeField]
	private Color autoLoadColor;

	private RectTransform rectTransform;

	private ScrollRect scrollRect;

	private int slotIndex;

	private Color defaultColor;

	private int prevAutoLoadLevel = -1;

	private bool shouldRecenter;

	private bool isLoadingLevel;

	private static bool firstRecenter = true;

	private static SaveSlot previousPointed;

	private static AudioClip flashSound;

	private bool IsAutoLoading
	{
		get
		{
			return Settings.AutoLoadLevel == slotIndex;
		}
	}

	private void Awake()
	{
		rectTransform = GetComponent<RectTransform>();
		scrollRect = GetComponentInParent<ScrollRect>();
		if (flashSound == null)
		{
			flashSound = Resources.Load<AudioClip>("flash");
		}
		base.gameObject.AddListener(EventTriggerType.PointerEnter, (BaseEventData data) =>
		{
			OnPointerEnter((PointerEventData)data);
		});
		buttonsPanel.gameObject.SetActive(false);
		slotIndex = base.transform.GetSiblingIndex();
		defaultColor = panelImage.color;
		if (slotIndex > 0)
		{
			ShowThumbnail(true);
		}
	}

	private void Start()
	{
		RefreshSlot();
	}

	private void LateUpdate()
	{
		if (Settings.AutoLoadLevel != prevAutoLoadLevel)
		{
			RefreshSlot();
		}
		if (shouldRecenter)
		{
			if (firstRecenter)
			{
				firstRecenter = false;
				Canvas.ForceUpdateCanvases();
			}
			float num = rectTransform.rect.yMin - rectTransform.anchoredPosition.y - scrollRect.content.anchoredPosition.y;
			float num2 = rectTransform.rect.yMax - rectTransform.anchoredPosition.y - scrollRect.content.anchoredPosition.y;
			if (num < 0f)
			{
				scrollRect.content.anchoredPosition += new Vector2(0f, num);
			}
			else if (num2 > scrollRect.viewport.rect.height)
			{
				scrollRect.content.anchoredPosition += new Vector2(0f, num2 - scrollRect.viewport.rect.height);
			}
			shouldRecenter = false;
		}
		bool flag = !LevelManager.IsLoaded && IsAutoLoading;
		if (isLoadingLevel != flag)
		{
			isLoadingLevel = flag;
			if (isLoadingLevel)
			{
				LoadingProgressManager.AttachMiniLoadingUI(base.transform);
			}
		}
	}

	private void RefreshSlot(bool? enabled = null)
	{
		prevAutoLoadLevel = Settings.AutoLoadLevel;
		if (slotIndex > 0)
		{
			bool flag = (enabled.HasValue ? enabled.Value : LevelSerializer.SlotHasData(slotIndex));
			loadButton.GetComponent<InteractableUIController>().SetInteractable(flag);
			clearButton.gameObject.SetActive(flag);
			newButton.gameObject.SetActive(!flag);
		}
		title.text = ((slotIndex > 0) ? ("Slot " + slotIndex) : "Default Room") + (IsAutoLoading ? " (Auto-load)" : "");
		panelImage.color = (buttonsPanel.gameObject.activeSelf ? highlightColor : (IsAutoLoading ? autoLoadColor : defaultColor));
	}

	public void SaveDialog()
	{
		saveDialog.gameObject.SetActive(true);
	}

	public void LoadDialog()
	{
		if (NetworkServer.active)
		{
			loadDialog.gameObject.SetActive(true);
		}
	}

	public void ClearDialog()
	{
		clearDialog.gameObject.SetActive(true);
	}

	public void NewDialog()
	{
		if (NetworkServer.active)
		{
			newSpawnGames.value = Settings.NewSlotSettings % 10;
			newSpawnObjects.isOn = Settings.NewSlotSettings / 10 % 10 == 1;
			newDialog.gameObject.SetActive(true);
		}
	}

	public void CancelDialog(bool delay = false)
	{
		if (delay)
		{
			StopAllCoroutines();
			StartCoroutine(CancelDialogCoroutine());
			return;
		}
		if (newDialog.gameObject.activeSelf)
		{
			DropdownVR[] componentsInChildren = GetComponentsInChildren<DropdownVR>();
			for (int i = 0; i < componentsInChildren.Length; i++)
			{
				componentsInChildren[i].Cancel();
			}
		}
		saveDialog.gameObject.SetActive(false);
		loadDialog.gameObject.SetActive(false);
		clearDialog.gameObject.SetActive(false);
		newDialog.gameObject.SetActive(false);
		flash.enabled = false;
	}

	private IEnumerator CancelDialogCoroutine()
	{
		yield return new WaitForSeconds(0.5f);
		if (!buttonsPanel.gameObject.activeSelf)
		{
			CancelDialog();
		}
	}

	public void Save()
	{
		CancelDialog();
		flash.enabled = true;
		flash.canvasRenderer.SetAlpha(1f);
		flash.CrossFadeAlpha(0f, 0.5f, true);
		AudioSource.PlayClipAtPoint(flashSound, base.transform.position);
		Settings.AutoLoadLevel = slotIndex;
		LevelSerializer.Instance.Save(slotIndex);
		ShowThumbnail(true);
		RefreshSlot(true);
	}

	public void Load()
	{
		CancelDialog();
		if (NetworkServer.active)
		{
			Settings.AutoLoadLevel = slotIndex;
			LevelManager.ReloadLevel();
		}
	}

	public void Clear()
	{
		CancelDialog();
		if (IsAutoLoading)
		{
			Settings.AutoLoadLevel = 0;
		}
		LevelSerializer.Instance.Clear(slotIndex);
		LevelSerializer.thumbnails[slotIndex] = null;
		ShowThumbnail(false);
		RefreshSlot(false);
	}

	public void New()
	{
		CancelDialog();
		if (NetworkServer.active)
		{
			int backupSeason = Settings.Season;
			int backupSpawnGames = Settings.StartSpawn;
			bool backupSpawnObjects = Settings.StartSpawnObjects;
			Settings.Season = Math.Max(0, SeasonManager.SavedSeason);
			Settings.StartSpawn = newSpawnGames.value;
			Settings.StartSpawnObjects = newSpawnObjects.isOn;
			Settings.AutoLoadLevel = 0;
			LevelManager.ReloadLevel();
			CoroutineManager.Instance.Invoke(() =>
			{
				Settings.Season = backupSeason;
				Settings.StartSpawn = backupSpawnGames;
				Settings.StartSpawnObjects = backupSpawnObjects;
				Save();
			}, 0.75f);
		}
	}

	public void UpdateNewSlowSettings()
	{
		if (newDialog.gameObject.activeSelf)
		{
			Settings.NewSlotSettings = newSpawnGames.value + (newSpawnObjects.isOn ? 1 : 0) * 10;
		}
	}

	public void ShowThumbnail(bool show)
	{
		if (show && LevelSerializer.thumbnails[slotIndex] != null)
		{
			thumbnail.texture = LevelSerializer.thumbnails[slotIndex];
			thumbnail.enabled = true;
		}
		else
		{
			thumbnail.enabled = false;
			thumbnail.texture = null;
		}
	}

	private void OnEnable()
	{
		if (IsAutoLoading)
		{
			shouldRecenter = true;
		}
	}

	private void OnDisable()
	{
		CancelDialog();
		SetHighlight(false);
		previousPointed = null;
	}

	private void SetHighlight(bool highlighted)
	{
		if (buttonsPanel.gameObject.activeSelf != highlighted)
		{
			buttonsPanel.gameObject.SetActive(highlighted);
			panelImage.color = (highlighted ? highlightColor : (IsAutoLoading ? autoLoadColor : defaultColor));
		}
	}

	public void OnPointerEnter(PointerEventData data)
	{
		SetHighlight(true);
		if (previousPointed != null && previousPointed != this)
		{
			previousPointed.StopAllCoroutines();
			previousPointed.CancelDialog(true);
			previousPointed.SetHighlight(false);
		}
		previousPointed = this;
	}
}
