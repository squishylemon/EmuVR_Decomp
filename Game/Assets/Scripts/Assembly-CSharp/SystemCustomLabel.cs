using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using System.Text.RegularExpressions;
using Mirror;
using UnityEngine;

public class SystemCustomLabel : NetworkBehaviour, ILabelRenderer
{
	public string folder;

	public List<Renderer> labelParts;

	[HideInInspector]
	public bool hasTransparency;

	[SyncVar(hook = "OnPathChanged")]
	private string path;

	private string filePath;

	private Game game;

	private GameSystem system;

	private Material originalMaterial;

	private static Dictionary<Material, Material> sharedMaterialMap = new Dictionary<Material, Material>();

	public Renderer LabelRenderer
	{
		get
		{
			return labelParts[0];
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
				string oldPath = path;
				SetSyncVar(value, ref path, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnPathChanged(oldPath, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		if (!base.gameObject.FindComponentInParents<InventoryItem>() && !((system = GetComponent<GameSystem>()) == null) && !string.IsNullOrWhiteSpace(folder))
		{
			List<Renderer> list = labelParts;
			if (list == null || list.RemoveAll((Renderer item) => item == null) >= 0)
			{
				List<Renderer> list2 = labelParts;
				if ((list2 == null || list2.Count > 0) && !(labelParts[0].sharedMaterial == null))
				{
					Renderer renderer = labelParts[0];
					originalMaterial = (((object)renderer != null) ? renderer.sharedMaterial : null);
					Material value;
					if (!sharedMaterialMap.TryGetValue(originalMaterial, out value))
					{
						value = new Material(originalMaterial);
						sharedMaterialMap[originalMaterial] = value;
					}
					{
						foreach (Renderer labelPart in labelParts)
						{
							labelPart.sharedMaterial = value;
						}
						return;
					}
				}
			}
		}
		Object.Destroy(this);
	}

	private void Update()
	{
		if (NetworkServer.active && system.Game != null && system.Game != game)
		{
			game = system.Game;
			int num = 0;
			string text = (((num = game.path.IndexOf(".zip#")) > 0) ? game.path.Substring(0, num + 4) : (((num = game.path.IndexOf(".7z#")) <= 0) ? game.path : game.path.Substring(0, num + 3)));
			string text2 = "Custom\\" + Regex.Replace(folder.Replace('/', '\\').Trim('\\'), "^Custom\\\\", "", RegexOptions.IgnoreCase);
			string mediaNameFolder = text2 + "\\" + Utils.EscapeFileName(game.media);
			string labelPath = GamesManager.GetLabelPath(text, game.name, game.folder, Path.GetDirectoryName(game.path), mediaNameFolder, text2);
			Networkpath = (string.IsNullOrEmpty(labelPath) ? null : GamesManager.GetRelativePath(labelPath));
		}
	}

	private void OnPathChanged(string oldPath, string newPath)
	{
		if (!string.IsNullOrEmpty(newPath))
		{
			StopCoroutine("Load");
			StartCoroutine("Load");
		}
		else
		{
			if (!originalMaterial)
			{
				return;
			}
			foreach (Renderer labelPart in labelParts)
			{
				labelPart.sharedMaterial = originalMaterial;
			}
		}
	}

	public IEnumerator Load()
	{
		filePath = path;
		if (!NetworkServer.active)
		{
			while (!GamesManager.IsReady)
			{
				yield return null;
			}
			RemoteTextureManager.RemoteTexture remoteTexture = RemoteTextureManager.GetRemoteTexture(Path.ChangeExtension(path, null), false, hasTransparency);
			while (!remoteTexture.isDone)
			{
				yield return null;
			}
			if (remoteTexture.isError || !File.Exists(remoteTexture.CacheFilePath))
			{
				yield break;
			}
			filePath = remoteTexture.CacheFilePath;
		}
		LabelTextRendererManager.AddLabelRenderer(filePath, this, labelParts);
	}

	public void LoadLabel()
	{
		LabelTextRendererManager.Instance.StartCoroutine(LoadLabelCoroutine());
	}

	private IEnumerator LoadLabelCoroutine()
	{
		string loadingId = filePath + "_loading";
		if (LabelData.CheckLabel(loadingId, labelParts[0]))
		{
			for (int i = 1; i < labelParts.Count; i++)
			{
				LabelData.UpdateRenderer(loadingId, labelParts[i]);
			}
			while (!LabelData.CheckLabel(filePath, labelParts[0]) && !(base.gameObject == null))
			{
				yield return null;
			}
			yield break;
		}
		if (!LabelData.UpdateRenderer(filePath, labelParts[0]))
		{
			string hash = HashCode.FileStamp(filePath).And(hasTransparency);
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
				LabelData.AddLabel(filePath, cachedTexture, labelParts[0]);
				for (int num = 1; num < labelParts.Count; num++)
				{
					LabelData.UpdateRenderer(filePath, labelParts[num]);
				}
				yield break;
			}
			RemoteTextureManager.TextureLoader textureLoader = RemoteTextureManager.GetTextureLoader(filePath, hasTransparency);
			while (!textureLoader.isDone)
			{
				yield return null;
			}
			if (textureLoader.isError)
			{
				yield break;
			}
			int width;
			int height;
			int resInfo;
			LabelData.CalculateResolution(textureLoader.texture, out width, out height, out resInfo, 1);
			RenderTexture renderTexture = LabelData.Blit(textureLoader.texture, width, height);
			Object.Destroy(textureLoader.texture);
			RenderTexture texture = LabelData.BlitLoadingOverlay(renderTexture);
			LabelData.AddLabel(loadingId, texture, labelParts[0]);
			for (int num2 = 1; num2 < labelParts.Count; num2++)
			{
				LabelData.UpdateRenderer(loadingId, labelParts[num2]);
			}
			isDone = false;
			Texture2D compressedTex = null;
			BC7Enc.Encode(renderTexture, textureLoader.isTransparent, 3, (Texture2D tex) =>
			{
				compressedTex = tex;
				isDone = true;
			});
			while (!isDone)
			{
				yield return null;
			}
			LabelData.AddLabel(filePath, compressedTex, labelParts[0], false);
			BC7Enc.SaveDDS(hash, compressedTex, resInfo);
		}
		for (int num3 = 1; num3 < labelParts.Count; num3++)
		{
			LabelData.UpdateRenderer(filePath, labelParts[num3]);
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
			if (!SyncVarEqual(text, ref path))
			{
				OnPathChanged(text, path);
			}
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			string text2 = path;
			Networkpath = reader.ReadString();
			if (!SyncVarEqual(text2, ref path))
			{
				OnPathChanged(text2, path);
			}
		}
	}
}
