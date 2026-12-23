using System.Collections;
using System.IO;
using System.Runtime.InteropServices;
using Mirror;
using UnityEngine;

[SelectionBase]
public class GameMedium : NetworkBehaviour, ILabelRenderer
{
	public Game game;

	[SyncVar]
	public string path;

	public Texture2D labelOverlay;

	public LabelTextRenderer labelTextRenderer;

	[HideInInspector]
	public bool hasTransparency;

	private static Material desyncMaterial;

	private static Material desyncMissingMaterial;

	private static Material blitOverlay;

	private string labelPath;

	private GameObject desyncDisplay;

	private Renderer desyncDisplayRenderer;

	private bool isInInventory;

	private bool inited;

	private WaitForSeconds inventoryLabelDelay = new WaitForSeconds(1f);

	private WaitForSeconds inventoryLabelDownloadDelay = new WaitForSeconds(1.5f);

	private Transform _mediaLabel;

	private Renderer _labelRenderer;

	public Renderer LabelRenderer
	{
		get
		{
			if (_labelRenderer == null)
			{
				if (_mediaLabel == null)
				{
					_mediaLabel = base.transform.Find("media_label");
				}
				if (_mediaLabel == null)
				{
					return null;
				}
				_labelRenderer = _mediaLabel.GetComponent<Renderer>();
				if ((bool)_labelRenderer)
				{
					return _labelRenderer;
				}
				return null;
			}
			return _labelRenderer;
		}
	}

	public string Networkpath
	{
		get
		{
			return path;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref path))
			{
				string text = path;
				SetSyncVar(value, ref path, 1uL);
			}
		}
	}

	public static void StaticInit()
	{
		desyncMaterial = Resources.Load<Material>("Materials/Desync");
		desyncMissingMaterial = Resources.Load<Material>("Materials/Desync_Missing");
		blitOverlay = new Material(Resources.Load<Material>("Materials/BlitOverlay"));
	}

	private void Awake()
	{
		Transform obj = base.transform.Find("Desync");
		desyncDisplay = (((object)obj != null) ? obj.gameObject : null);
		GameObject obj2 = desyncDisplay;
		desyncDisplayRenderer = (((object)obj2 != null) ? obj2.GetComponent<Renderer>() : null);
	}

	private void Start()
	{
		if (!inited)
		{
			StartCoroutine(LoadGameData());
		}
	}

	public void SetupInventoryGame(string path, bool delayLabel = false)
	{
		isInInventory = true;
		game = GamesManager.FindGame(path);
		StartCoroutine(LoadGameData(delayLabel));
	}

	public void RefreshLabel()
	{
		if (!string.IsNullOrEmpty(game.labelPath))
		{
			isInInventory = false;
			StartCoroutine(LoadGameData());
		}
	}

	private IEnumerator LoadGameData(bool delayLabel = false)
	{
		inited = true;
		while (!GamesManager.IsReady)
		{
			yield return null;
		}
		Game obj = game;
		if (string.IsNullOrEmpty((obj != null) ? obj.path : null))
		{
			game = GamesManager.FindGame(path);
		}
		if (game == null)
		{
			yield break;
		}
		RefreshDesyncState();
		Networkpath = game.path;
		base.gameObject.name = game.media + "/" + game.name;
		if (LabelRenderer == null)
		{
			yield break;
		}
		bool flag = !string.IsNullOrEmpty(game.labelPath);
		if (!NetworkServer.active & flag)
		{
			labelPath = null;
			if (isInInventory)
			{
				if (!Settings.SyncInventoryLabels || !GamesManager.Instance.syncInventoryLabels)
				{
					if (!LabelData.UpdateRenderer(game.path, LabelRenderer))
					{
						LabelData.UpdateRenderer("loading", LabelRenderer);
					}
					yield break;
				}
				RemoteTextureManager.RemoteTexture remoteTexture = RemoteTextureManager.GetRemoteTexture(Path.ChangeExtension(game.labelPath, null), true, hasTransparency);
				if (!remoteTexture.isError && File.Exists(remoteTexture.CacheFilePath))
				{
					labelPath = remoteTexture.CacheFilePath;
				}
				else
				{
					yield return inventoryLabelDownloadDelay;
				}
			}
			if (labelPath == null)
			{
				RemoteTextureManager.RemoteTexture remoteTexture = RemoteTextureManager.GetRemoteTexture(Path.ChangeExtension(game.labelPath, null), false, hasTransparency);
				while (!remoteTexture.isDone)
				{
					yield return null;
				}
				if (!remoteTexture.isError && File.Exists(remoteTexture.CacheFilePath))
				{
					labelPath = remoteTexture.CacheFilePath;
				}
			}
		}
		else
		{
			labelPath = game.labelPath;
		}
		if ((isInInventory & delayLabel) && !LabelData.CheckLabel(game.path, LabelRenderer))
		{
			Game tempGame = game;
			yield return inventoryLabelDelay;
			if (tempGame != game)
			{
				yield break;
			}
		}
		LabelTextRendererManager.AddLabelRenderer(game.path, this);
	}

	public void RefreshDesyncState()
	{
		if (desyncDisplay == null || desyncDisplayRenderer == null || game == null || GameManager.isHeadless)
		{
			return;
		}
		if (NetworkManager.IsSinglePlayer || game.core == "ffmpeg_libretro")
		{
			desyncDisplay.SetActive(false);
			return;
		}
		int crcDesyncState = GamesManager.GetCrcDesyncState(game.crc);
		if (crcDesyncState > 0)
		{
			desyncDisplayRenderer.sharedMaterial = ((crcDesyncState == 1) ? desyncMaterial : desyncMissingMaterial);
			desyncDisplay.SetActive(true);
		}
		else
		{
			desyncDisplay.SetActive(false);
		}
	}

	public static void RefreshDesyncStateAll()
	{
		GameMedium[] array = Object.FindObjectsOfType<GameMedium>();
		for (int i = 0; i < array.Length; i++)
		{
			array[i].RefreshDesyncState();
		}
	}

	public void ResetLabel()
	{
		LabelData.UpdateRenderer("loading", LabelRenderer);
	}

	public void LoadLabel()
	{
		SetupLabel(this, game, labelPath, LabelRenderer);
	}

	public static void SetupLabel(GameMedium gameMedium, Game game, string labelPath, Renderer renderer)
	{
		LabelTextRendererManager.Instance.StartCoroutine(SetupLabelCoroutine(gameMedium, game, labelPath, renderer));
	}

	private static IEnumerator SetupLabelCoroutine(GameMedium gameMedium, Game game, string labelPath, Renderer renderer)
	{
		string loadingId = game.path + "_loading";
		if (LabelData.CheckLabel(loadingId, renderer))
		{
			while (!LabelData.CheckLabel(game.path, renderer) && !(renderer == null))
			{
				yield return null;
			}
		}
		else
		{
			if (LabelData.UpdateRenderer(game.path, renderer))
			{
				yield break;
			}
			string hash = (string.IsNullOrEmpty(labelPath) ? ((string)HashCode.Of((gameMedium.labelTextRenderer != null) ? gameMedium.labelTextRenderer.name : null).And(game.name)) : ((string)HashCode.FileStamp(labelPath).And(gameMedium.hasTransparency).And((gameMedium.labelOverlay != null) ? gameMedium.labelOverlay.name : null)));
			Texture cachedTexture = null;
			bool isDone = false;
			BC7Enc.LoadDDS(hash, (Texture2D tex) =>
			{
				isDone = true;
				cachedTexture = tex;
			});
			while (!isDone)
			{
				yield return null;
			}
			if ((bool)cachedTexture)
			{
				LabelData.AddLabel(game.path, cachedTexture, renderer);
				yield break;
			}
			RemoteTextureManager.TextureLoader textureLoader = RemoteTextureManager.GetTextureLoader(labelPath, gameMedium.hasTransparency);
			while (!textureLoader.isDone)
			{
				yield return null;
			}
			int compressionLevel = 3;
			Texture texture;
			if (!textureLoader.isError)
			{
				texture = textureLoader.texture;
				texture.filterMode = FilterMode.Bilinear;
			}
			else
			{
				texture = LabelTextRendererManager.RenderText(game.name, 256, 256, gameMedium.labelTextRenderer);
				compressionLevel = 7;
			}
			int width;
			int height;
			int resInfo;
			LabelData.CalculateResolution(texture, out width, out height, out resInfo);
			RenderTexture renderTexture;
			if (gameMedium.labelOverlay != null)
			{
				blitOverlay.SetTexture("_Overlay", gameMedium.labelOverlay);
				renderTexture = LabelData.Blit(texture, width, height, blitOverlay);
				textureLoader.isTransparent = false;
			}
			else
			{
				renderTexture = LabelData.Blit(texture, width, height);
			}
			RenderTexture temp;
			if ((object)(temp = texture as RenderTexture) != null)
			{
				RenderTexture.ReleaseTemporary(temp);
			}
			else if (texture is Texture2D)
			{
				Object.Destroy(texture);
			}
			RenderTexture texture2 = LabelData.BlitLoadingOverlay(renderTexture);
			LabelData.AddLabel(loadingId, texture2, renderer);
			isDone = false;
			Texture2D compressedTex = null;
			BC7Enc.Encode(renderTexture, textureLoader.isTransparent, compressionLevel, (Texture2D tex) =>
			{
				compressedTex = tex;
				isDone = true;
			});
			while (!isDone)
			{
				yield return null;
			}
			LabelData.AddLabel(game.path, compressedTex, renderer, false);
			BC7Enc.SaveDDS(hash, compressedTex, resInfo);
		}
	}

	private void MirrorProcessed()
	{
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteString(path);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteString(path);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			string text = path;
			Networkpath = reader.ReadString();
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			string text2 = path;
			Networkpath = reader.ReadString();
		}
	}
}
