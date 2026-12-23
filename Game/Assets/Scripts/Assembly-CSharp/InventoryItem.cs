using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using Mirror;
using Obi;
using TMPro;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.UI;

public class InventoryItem : MonoBehaviour
{
	private const float SIZE_THRESHOLD = 0.03f;

	[NonSerialized]
	public bool delayLabel;

	[NonSerialized]
	public Prop prop;

	[SerializeField]
	public RectTransform container;

	[SerializeField]
	private Button button;

	[SerializeField]
	private TextMeshProUGUI title;

	[SerializeField]
	private TextMeshProUGUI authorText;

	[SerializeField]
	private TextMeshProUGUI trianglesText;

	[SerializeField]
	private GameObject lagWarning;

	[SerializeField]
	private RectTransform titlePanel;

	[SerializeField]
	private RectTransform itemPanel;

	[SerializeField]
	private Transform titleTrail;

	[SerializeField]
	private Transform itemTrail;

	[SerializeField]
	private RawImage thumbnail;

	[SerializeField]
	private GameObject asset;

	[SerializeField]
	private Image progressBar;

	[SerializeField]
	private Image statusIcon;

	private static Sprite loadIcon;

	private static Sprite syncIcon;

	private static Sprite uploadIcon;

	private static Sprite downloadIcon;

	private static readonly Color downloadColor = new Color(0.07f, 0.47f, 0.2f);

	private static readonly Color loadColor = new Color(0.27f, 0.55f, 1f);

	public static Dictionary<Prop, InventoryItem> mediumTemplates = new Dictionary<Prop, InventoryItem>();

	public static Dictionary<Prop, Queue<GameObject>> mediaPool = new Dictionary<Prop, Queue<GameObject>>();

	public static Type[] allowedTypes = new Type[22]
	{
		typeof(Text),
		typeof(Clock),
		typeof(Image),
		typeof(UGCInfo),
		typeof(Renderer),
		typeof(Transform),
		typeof(GameMedium),
		typeof(MeshFilter),
		typeof(VCRDisplay),
		typeof(CableSocket),
		typeof(TextMeshPro),
		typeof(GenericMedia),
		typeof(GenericSystem),
		typeof(CanvasRenderer),
		typeof(TextMeshProUGUI),
		typeof(ObiRopeBase),
		typeof(ObiPinConstraints),
		typeof(ObiTetherConstraints),
		typeof(MipmapStreamingController),
		typeof(ObiBendingConstraints),
		typeof(ObiDistanceConstraints),
		typeof(ObiRopeExtrudedRenderer)
	};

	[NonSerialized]
	public RectTransform rectTransform;

	[NonSerialized]
	public string medium;

	[NonSerialized]
	public string gamePath;

	private bool inited;

	private bool visible;

	private bool hasPrefab;

	private bool pooled;

	private float assetScale = 1f;

	private float scaleMultiplier = 1f;

	private Quaternion assetRotation;

	private GameMedium gameMedium;

	private InventoryScrollView owner;

	private InventoryItem mediumTemplate;

	private GameObject mediumTemplateAsset;

	private Vector3 assetOffset = Vector3.zero;

	private Vector2 lastRectSize = new Vector2(-1f, -1f);

	private float containerSize = 1f;

	private float lastContainerResizeTime = -1f;

	private bool selected;

	private bool shouldInitGame;

	private float prevState = -1f;

	private int prevPlayersCount = -1;

	private List<Renderer> renderers = new List<Renderer>();

	private static List<Component> childrenComponents = new List<Component>();

	private static List<CableSocket> cableSockets = new List<CableSocket>();

	private static Transform _inventoryPoolContainer;

	private static Transform InventoryPoolContainer
	{
		get
		{
			if (_inventoryPoolContainer == null)
			{
				_inventoryPoolContainer = new GameObject("UIInventoryPool").transform;
				_inventoryPoolContainer.gameObject.SetActive(false);
				UnityEngine.Object.DontDestroyOnLoad(_inventoryPoolContainer.gameObject);
			}
			return _inventoryPoolContainer;
		}
	}

	private void Start()
	{
		if (loadIcon == null)
		{
			loadIcon = Resources.Load<Sprite>("Textures/Inventory/Prop_Load");
			syncIcon = Resources.Load<Sprite>("Textures/Inventory/Prop_Sync");
			uploadIcon = Resources.Load<Sprite>("Textures/Inventory/Prop_Upload");
			downloadIcon = Resources.Load<Sprite>("Textures/Inventory/Prop_Download");
		}
		if ((bool)asset)
		{
			UnityEngine.Object.Destroy(asset);
		}
		rectTransform = GetComponent<RectTransform>();
		owner = base.gameObject.FindComponentInParents<InventoryScrollView>(false);
		button.onClick.AddListener(() =>
		{
			LoadProp();
		});
		SetupAsset();
		Prop obj = prop;
		hasPrefab = ((obj != null) ? obj.prefab : null) != null;
	}

	private void SetupAsset()
	{
		itemPanel.gameObject.SetActive(false);
		bool flag = false;
		if (asset == null && !pooled)
		{
			if (!string.IsNullOrEmpty(medium) && !string.IsNullOrEmpty(gamePath))
			{
				prop = PropManager.FindMedium(medium);
				mediumTemplates.TryGetValue(prop, out mediumTemplate);
				Prop obj = prop;
				if ((bool)((obj != null) ? obj.prefab : null))
				{
					asset = UnityEngine.Object.Instantiate(prop.prefab, itemPanel);
				}
				if ((bool)mediumTemplate)
				{
					prop = mediumTemplate.prop;
					scaleMultiplier = mediumTemplate.scaleMultiplier;
					assetRotation = mediumTemplate.assetRotation;
					assetScale = mediumTemplate.assetScale;
					assetOffset = mediumTemplate.assetOffset;
				}
				else if ((bool)asset)
				{
					if (mediumTemplates.ContainsKey(prop))
					{
						mediumTemplates[prop] = this;
					}
					else
					{
						mediumTemplates.Add(prop, this);
					}
				}
				if (!mediumTemplateAsset && (bool)asset)
				{
					mediumTemplateAsset = asset;
					shouldInitGame = true;
					flag = true;
				}
				if (!mediaPool.ContainsKey(prop))
				{
					mediaPool.Add(prop, new Queue<GameObject>());
				}
			}
			else
			{
				Prop obj2 = prop;
				if ((bool)((obj2 != null) ? obj2.prefab : null))
				{
					asset = UnityEngine.Object.Instantiate(prop.prefab, itemPanel);
					flag = true;
					GenericSystem component;
					if (!string.IsNullOrEmpty(medium) && asset.GetComponent<GenericSystem>(out component))
					{
						component.title = medium;
					}
				}
			}
		}
		else
		{
			Prop obj3 = prop;
			if (((obj3 != null) ? obj3.prefab : null) == null)
			{
				UnityEngine.Object.Destroy(asset);
				asset = null;
				pooled = false;
				mediumTemplateAsset = null;
				if (mediaPool.ContainsKey(prop))
				{
					foreach (GameObject item in mediaPool[prop])
					{
						UnityEngine.Object.Destroy(item);
					}
					mediaPool[prop].Clear();
				}
				if ((bool)asset && prop.IsUGC)
				{
					PropManager.Despawned(prop, asset);
				}
			}
		}
		if ((bool)asset & flag)
		{
			Selectable component2;
			if (asset.GetComponent<Selectable>(out component2))
			{
				assetRotation = Quaternion.Euler(component2.UIRotation);
			}
			ScreenController component3 = asset.GetComponent<ScreenController>();
			if ((object)component3 != null)
			{
				component3.SetupScreenMaterial();
			}
			asset.GetComponentsInChildren(true, childrenComponents);
			foreach (Component childrenComponent in childrenComponents)
			{
				bool flag2 = true;
				if (childrenComponent != null)
				{
					Type[] array = allowedTypes;
					for (int i = 0; i < array.Length; i++)
					{
						if (array[i].IsAssignableFrom(childrenComponent.GetType()))
						{
							flag2 = false;
							break;
						}
					}
				}
				if (flag2)
				{
					Utils.DestroyImmediateWithRequired(childrenComponent);
				}
			}
			asset.GetComponentsInChildren(cableSockets);
			foreach (CableSocket cableSocket in cableSockets)
			{
				if (cableSocket.plugObject != null)
				{
					cableSocket.plugObject.SetActive(false);
				}
				UnityEngine.Object.DestroyImmediate(cableSocket);
			}
			assetRotation = Quaternion.Euler(0f, 180f, 0f) * Quaternion.Inverse(assetRotation);
			if (prop.is_system && !prop.has_screen)
			{
				assetRotation = Quaternion.Euler(-24f, -10f, 0f) * assetRotation;
			}
			scaleMultiplier = 1f / Mathf.Max(prop.prefab.transform.localScale.x, prop.prefab.transform.localScale.y, prop.prefab.transform.localScale.z, 0.001f);
			asset.transform.parent = null;
			asset.transform.position = Vector3.one * 100f;
			asset.transform.rotation = assetRotation;
			asset.transform.localScale = prop.prefab.transform.localScale * scaleMultiplier;
			Bounds rendererBounds = Utils.GetRendererBounds(asset);
			float num = Mathf.Max(rendererBounds.size.x, rendererBounds.size.y, rendererBounds.size.z, 0.001f);
			assetScale = 1f / num * 90f;
			assetOffset = asset.transform.position - rendererBounds.center;
			asset.GetComponentsInChildren(true, renderers);
			foreach (Renderer renderer in renderers)
			{
				renderer.shadowCastingMode = ShadowCastingMode.Off;
			}
			if (prop.IsUGC)
			{
				PropManager.Spawned(prop, asset);
			}
			asset.transform.SetParent(itemPanel);
		}
		if (!prop.is_media)
		{
			title.SetText(prop.name.Replace('_', ' '));
		}
		thumbnail.gameObject.SetActive(asset == null);
		itemPanel.gameObject.SetActive(true);
		inited = true;
	}

	private void OnDisable()
	{
		if ((bool)asset && prop.IsUGC)
		{
			PropManager.Despawned(prop, asset);
		}
		visible = false;
		prevState = -1f;
		PoolMediaAsset();
	}

	private void Update()
	{
		bool flag = visible;
		bool flag2 = hasPrefab;
		visible = owner.gameObject.activeSelf && container.gameObject.activeSelf;
		Prop obj = prop;
		hasPrefab = ((obj != null) ? obj.prefab : null) != null;
		if (hasPrefab != flag2)
		{
			SetupAsset();
		}
		if (visible != flag || hasPrefab != flag2)
		{
			PoolMediaAsset();
		}
		if (visible && (lastRectSize != container.rect.size || hasPrefab != flag2))
		{
			lastRectSize = container.rect.size;
			titleTrail.localScale = new Vector3(titlePanel.rect.size.x, titlePanel.rect.size.y, 100f);
			itemTrail.localScale = new Vector3(itemPanel.rect.size.x, itemPanel.rect.size.y, 100f);
			if ((bool)asset)
			{
				float num = Mathf.Min(itemPanel.rect.size.x, itemPanel.rect.size.y) / 100f * assetScale;
				asset.transform.localScale = prop.prefab.transform.localScale * scaleMultiplier * num;
				asset.transform.localRotation = assetRotation;
				asset.transform.localPosition = assetOffset * num + new Vector3(0f, 0f, 25f);
			}
		}
		bool flag3 = visible && VRInputModule.Selected == button.gameObject;
		if (selected != flag3)
		{
			selected = flag3;
			if (selected)
			{
				if (!string.IsNullOrWhiteSpace(prop.author))
				{
					authorText.text = prop.author;
					authorText.transform.parent.gameObject.SetActive(true);
				}
				else
				{
					authorText.transform.parent.gameObject.SetActive(false);
				}
				int polycount = prop.polycount;
				if (polycount > 0 && PropManager.HasUGC)
				{
					if ((prop.is_media && polycount > 4000) || (!prop.is_media && polycount > 13000))
					{
						trianglesText.color = new Color(1f, 0.3f, 0.22f);
					}
					else if ((prop.is_media && polycount > 2000) || (!prop.is_media && polycount > 7000))
					{
						trianglesText.color = new Color(1f, 0.65f, 0.35f);
					}
					else
					{
						trianglesText.color = Color.white;
					}
					string text = string.Format("{0} Triangles", polycount);
					if (polycount > 1000000)
					{
						text = string.Format("{0:F1}M Triangles", (float)polycount / 1000000f);
					}
					else if (polycount > 1000)
					{
						text = string.Format("{0:F1}K Triangles", (float)polycount / 1000f);
					}
					trianglesText.SetText(text);
					trianglesText.transform.parent.parent.gameObject.SetActive(true);
				}
				else
				{
					trianglesText.transform.parent.parent.gameObject.SetActive(false);
				}
				lagWarning.SetActive(prop.lag_warning);
			}
			else
			{
				trianglesText.transform.parent.parent.gameObject.SetActive(false);
				authorText.transform.parent.gameObject.SetActive(false);
			}
		}
		if (!visible)
		{
			return;
		}
		if ((bool)prop && prop.IsUGC)
		{
			if (!flag && prop.state == 2f)
			{
				PropManager.Spawned(prop, asset);
			}
			float num2 = prop.state;
			if (prevPlayersCount != SessionPlayer.PlayersCount)
			{
				prevPlayersCount = SessionPlayer.PlayersCount;
				prevState = -1f;
			}
			foreach (SessionPlayer value2 in SessionPlayer.Players.Values)
			{
				if (value2 != SessionPlayer.LocalPlayer)
				{
					float value;
					value2.remotePropStates.TryGetValue(prop.hash, out value);
					num2 = Mathf.Min(num2, value);
				}
			}
			if (prevState != num2)
			{
				if (prevState <= 0f || prevState >= 2f)
				{
					if (prevState < 2f)
					{
						progressBar.color = ((num2 < 1f) ? downloadColor : loadColor);
					}
					statusIcon.enabled = true;
					statusIcon.rectTransform.localRotation = Quaternion.identity;
				}
				if (num2 == 0f || num2 == 1f)
				{
					if (NetworkManager.IsSinglePlayer)
					{
						statusIcon.sprite = loadIcon;
					}
					else if (NetworkServer.active)
					{
						statusIcon.sprite = ((num2 == 0f) ? uploadIcon : syncIcon);
					}
					else if (num2 == 0f)
					{
						statusIcon.sprite = ((prop.state == 0f) ? downloadIcon : syncIcon);
					}
					else
					{
						statusIcon.sprite = syncIcon;
					}
					statusIcon.rectTransform.localRotation = Quaternion.identity;
				}
				else if (num2 > 0f && num2 < 2f && !NetworkManager.IsSinglePlayer)
				{
					statusIcon.sprite = syncIcon;
				}
				progressBar.fillAmount = Mathf.Clamp01((num2 % 1f == 0f) ? num2 : (num2 % 1f));
				if (num2 > 0f && num2 < 1f)
				{
					if (progressBar.color != downloadColor)
					{
						progressBar.color = downloadColor;
					}
				}
				else if (num2 > 1f && num2 < 2f)
				{
					if (progressBar.color != loadColor)
					{
						progressBar.color = loadColor;
					}
				}
				else if (num2 == 2f)
				{
					statusIcon.enabled = false;
				}
				if (prevState > 0f && prevState < 2f && num2 >= 2f)
				{
					progressBar.color = loadColor;
				}
				prevState = num2;
			}
			if (num2 > 0f && num2 != 1f && num2 < 2f && !NetworkManager.IsSinglePlayer)
			{
				statusIcon.rectTransform.localRotation = Quaternion.Euler(0f, 0f, statusIcon.rectTransform.localRotation.eulerAngles.z - Time.unscaledDeltaTime * 360f);
			}
			if ((num2 == 1f || num2 == 2f) && progressBar.color.a > 0f)
			{
				progressBar.color = progressBar.color.ChangeAlpha(flag ? (progressBar.color.a - Time.unscaledDeltaTime * 4f) : 0f);
			}
			if (prop.is_media && prop.state == 1f)
			{
				CoroutineManager.Start(PropManager.Load(prop));
			}
		}
		if (asset == null)
		{
			Prop obj2 = prop;
			if (((obj2 != null) ? obj2.thumbnail : null) != null && thumbnail.texture != prop.thumbnail)
			{
				thumbnail.texture = prop.thumbnail;
			}
		}
		if (!asset || !(lastContainerResizeTime > 0f) || !(Time.unscaledTime - lastContainerResizeTime > 0.05f))
		{
			return;
		}
		lastContainerResizeTime = -1f;
		foreach (Renderer renderer in renderers)
		{
			renderer.RefreshStreamingMips();
		}
	}

	private void PoolMediaAsset()
	{
		if (string.IsNullOrEmpty(gamePath))
		{
			return;
		}
		Prop obj = prop;
		if ((bool)((obj != null) ? obj.prefab : null))
		{
			if (visible && shouldInitGame)
			{
				if (asset == null)
				{
					if (mediaPool[prop].Count > 0)
					{
						asset = mediaPool[prop].Dequeue();
						asset.transform.SetParent(itemPanel);
					}
					else
					{
						InventoryItem inventoryItem = mediumTemplate;
						if ((bool)(((object)inventoryItem != null) ? inventoryItem.mediumTemplateAsset : null))
						{
							asset = UnityEngine.Object.Instantiate(mediumTemplate.mediumTemplateAsset, itemPanel);
						}
					}
				}
				if ((bool)asset)
				{
					lastRectSize = new Vector2(-1f, -1f);
					gameMedium = asset.GetComponent<GameMedium>();
					gameMedium.SetupInventoryGame(gamePath, delayLabel);
					title.SetText(gameMedium.game.name);
					GenericMedia component = asset.GetComponent<GenericMedia>();
					if ((object)component != null)
					{
						component.ResetLabel();
					}
					pooled = false;
					shouldInitGame = false;
				}
			}
			else if (!visible && (bool)asset)
			{
				GameMedium component2 = asset.GetComponent<GameMedium>();
				if ((object)component2 != null)
				{
					component2.ResetLabel();
				}
				mediaPool[prop].Enqueue(asset);
				asset.transform.parent = InventoryPoolContainer;
				asset = null;
				pooled = true;
				shouldInitGame = true;
			}
		}
		if (asset == null)
		{
			bool flag = !string.IsNullOrWhiteSpace(title.text);
			if (visible && !flag)
			{
				TextMeshProUGUI textMeshProUGUI = title;
				Game game = GamesManager.FindGame(gamePath);
				textMeshProUGUI.SetText(((game != null) ? game.name : null) ?? "");
			}
			else if (!visible & flag)
			{
				title.SetText("");
			}
		}
	}

	public void SetContainerSize(float size)
	{
		if (containerSize != size)
		{
			container.localScale = Vector3.one * size;
			if (inited && size < 0.03f && container.gameObject.activeSelf)
			{
				container.gameObject.SetActive(false);
			}
			else if (inited && size > 0.03f && !container.gameObject.activeSelf)
			{
				container.gameObject.SetActive(true);
			}
			containerSize = size;
			if (lastContainerResizeTime < 0f)
			{
				lastContainerResizeTime = Time.unscaledTime;
			}
		}
	}

	public void GrabInstance(bool handGrab = true)
	{
		if (!LoadProp())
		{
			return;
		}
		bool flag = !prop.IsUGC || !Regex.IsMatch(prop.remotePath ?? prop.path, "temp_level_stopgap_?[^aA\\]]*\\]?.ugc");
		if (NetworkManager.IsClientOnly)
		{
			GameMedium obj = gameMedium;
			string textData = (((object)obj != null) ? obj.path : null);
			GameMedium obj2 = gameMedium;
			if ((object)obj2 != null)
			{
				obj2.RefreshLabel();
			}
			if (!string.IsNullOrEmpty(medium) && (bool)prop.prefab.GetComponent<GenericSystem>())
			{
				textData = medium;
			}
			NetworkSpawner.Instance.CmdClientInventorySpawn(prop.guid, asset.transform.position, asset.transform.rotation, asset.transform.lossyScale, flag ? prop.prefab.transform.localScale : asset.transform.lossyScale, assetOffset, textData, (int)(handGrab ? HandPointer.LastTriggeredHand.handType : ((HandType)(-1))));
			return;
		}
		GameObject gameObject = ((!gameMedium) ? UnityEngine.Object.Instantiate(prop.prefab, InventoryPoolContainer) : GamesManager.GetMedium(gameMedium.path).gameObject);
		CompoundObject component;
		if (gameObject.GetComponent<CompoundObject>(out component))
		{
			component.prefab = prop.prefab;
			component.NetworkreplaceMode = CompoundObject.ReplaceMode.OnRelease;
		}
		GameSystem component2;
		if (!string.IsNullOrEmpty(medium) && (bool)gameObject.GetComponent<GenericSystem>() && gameObject.GetComponent<GameSystem>(out component2))
		{
			component2.NetworksystemName = medium;
		}
		gameObject.transform.SetParent(null);
		gameObject.transform.position = asset.transform.position;
		gameObject.transform.rotation = asset.transform.rotation;
		if (!flag)
		{
			gameObject.transform.localScale = asset.transform.lossyScale;
		}
		if (handGrab)
		{
			HandGrabber.OffsetInventoryItem(gameObject);
			HandGrabber.InventoryGrab((int)HandPointer.LastTriggeredHand.handType, gameObject, asset.transform.lossyScale, flag ? gameObject.transform.localScale : asset.transform.lossyScale, assetOffset);
		}
		else
		{
			ObjectGrabber.Instance.Grab(false, true, gameObject);
			if (asset.transform.lossyScale.z / gameObject.transform.localScale.z < 0.9f)
			{
				gameObject.AddComponent<InventoryGrabScaler>().FromScale = asset.transform.lossyScale;
			}
		}
		NetworkServer.Spawn(gameObject);
	}

	private bool LoadProp()
	{
		if (!prop.IsUGC || prevState >= 2f)
		{
			return true;
		}
		NetworkSpawner.Instance.CmdSyncProp(prop.hash);
		return false;
	}
}
