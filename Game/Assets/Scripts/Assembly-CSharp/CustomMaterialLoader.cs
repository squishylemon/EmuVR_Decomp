using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using Mirror;
using UnityEngine;

public class CustomMaterialLoader : MonoBehaviour
{
	private static Material gammaBlit;

	private static Material normalBlit;

	private static Dictionary<string, Material> loadedMaterials = new Dictionary<string, Material>();

	public string path;

	public Material material;

	private string[] paths;

	private Renderer renderer;

	private Vector4 uv = new Vector4(1f, 1f, 0f, 0f);

	private CustomMaterialLoader overrider;

	private Material materialInstance;

	private RemoteTextureManager.RemoteTexture[] remoteTextures;

	[NonSerialized]
	public bool hasLoaded;

	private void Awake()
	{
		renderer = GetComponent<Renderer>();
		if (gammaBlit == null)
		{
			gammaBlit = new Material(Shader.Find("EmuVR/BlitCustomTextureGamma"));
		}
		if (normalBlit == null)
		{
			normalBlit = new Material(Shader.Find("EmuVR/BlitCustomNormalTexture"));
		}
		if (loadedMaterials.Count > 0)
		{
			loadedMaterials.Clear();
		}
		CustomMaterialLoader[] components = GetComponents<CustomMaterialLoader>();
		if (components.Length > 1 && components.IndexOf(this) == 0)
		{
			overrider = components[1];
		}
	}

	public IEnumerator Load()
	{
		paths = new string[5] { "", "_glossiness", "_roughness", "_emissive", "_normal" };
		remoteTextures = new RemoteTextureManager.RemoteTexture[5];
		if (!NetworkServer.active)
		{
			for (int i = 0; i < paths.Length; i++)
			{
				remoteTextures[i] = RemoteTextureManager.GetRemoteTexture(path + paths[i]);
			}
			while (!remoteTextures[0].isDone)
			{
				yield return null;
			}
			if (remoteTextures[0].isError || !File.Exists(remoteTextures[0].CacheFilePath))
			{
				yield break;
			}
			paths[0] = remoteTextures[0].CacheFilePath;
		}
		else
		{
			for (int j = 0; j < paths.Length; j++)
			{
				GamesManager.TryFindImagePath(path + paths[j], out paths[j]);
			}
		}
		if (string.IsNullOrEmpty(paths[0]) || ((bool)overrider && overrider.hasLoaded))
		{
			yield break;
		}
		hasLoaded = true;
		string key = material.GetHashCode() + paths[0];
		if (loadedMaterials.TryGetValue(key, out materialInstance))
		{
			renderer.sharedMaterial = materialInstance;
			yield break;
		}
		materialInstance = UnityEngine.Object.Instantiate(material);
		loadedMaterials.Add(key, materialInstance);
		renderer.sharedMaterial = materialInstance;
		if (!NetworkServer.active)
		{
			RemoteTextureManager.LoadRemoteUV(path, ref uv);
		}
		else
		{
			string text = Path.ChangeExtension(paths[0], ".txt");
			if (File.Exists(text))
			{
				uv.x = Settings.ParseFloat(GamesManager.ReadKey(text, "tiling_x"), uv.x);
				uv.y = Settings.ParseFloat(GamesManager.ReadKey(text, "tiling_y"), uv.y);
				uv.z = Settings.ParseFloat(GamesManager.ReadKey(text, "offset_x"), uv.z);
				uv.w = Settings.ParseFloat(GamesManager.ReadKey(text, "offset_y"), uv.w);
			}
		}
		StartCoroutine(LoadTexture(paths[0], remoteTextures[0], "_MainTex", null, true));
		yield return null;
		StartCoroutine(LoadTexture(paths[1], remoteTextures[1], "_GlossinessMap", null, false, gammaBlit));
		StartCoroutine(LoadTexture(paths[2], remoteTextures[2], "_RoughnessMap", "_ROUGHNESS", false, gammaBlit));
		StartCoroutine(LoadTexture(paths[3], remoteTextures[3], "_EmissiveMap", "_EMISSIVE"));
		StartCoroutine(LoadTexture(paths[4], remoteTextures[4], "_NormalTex", null, true, normalBlit));
	}

	private IEnumerator LoadTexture(string path, RemoteTextureManager.RemoteTexture remoteTexture, string textureId, string keyword = null, bool setUv = false, Material blitMaterial = null)
	{
		if (GameManager.isHeadless || ((bool)overrider && overrider.hasLoaded))
		{
			yield break;
		}
		if (!NetworkServer.active)
		{
			while (!remoteTexture.isDone)
			{
				yield return null;
			}
			if (remoteTexture.isError || !File.Exists(remoteTexture.CacheFilePath))
			{
				yield break;
			}
			path = remoteTexture.CacheFilePath;
		}
		else if (string.IsNullOrEmpty(path))
		{
			yield break;
		}
		string hash = HashCode.FileStamp(path);
		Texture2D compressedTex = null;
		bool isDone = false;
		bool isNew = false;
		BC7Enc.LoadDDS(hash, (Texture2D tex) =>
		{
			isDone = true;
			compressedTex = tex;
		});
		while (!isDone)
		{
			yield return null;
		}
		int resInfo = 0;
		RenderTexture loadingRT = null;
		if (!compressedTex)
		{
			RemoteTextureManager.TextureLoader textureLoader = RemoteTextureManager.GetTextureLoader(path);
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
			LabelData.CalculateResolution(textureLoader.texture, out width, out height, out resInfo, 2);
			RenderTexture renderTexture = LabelData.Blit(textureLoader.texture, width, height, blitMaterial);
			UnityEngine.Object.Destroy(textureLoader.texture);
			if (textureId == "_MainTex")
			{
				loadingRT = LabelData.BlitLoadingOverlay(renderTexture);
				loadingRT.wrapMode = TextureWrapMode.Repeat;
				ApplyTexture(loadingRT, textureId, keyword, setUv);
			}
			isDone = false;
			bool flag = textureId == "_NormalTex";
			BC7Enc.Encode(renderTexture, flag ? TextureFormat.BC7 : TextureFormat.DXT1, (!flag) ? 3 : 0, (Texture2D tex) =>
			{
				compressedTex = tex;
				isDone = true;
				isNew = true;
			});
			while (!isDone)
			{
				yield return null;
			}
		}
		if ((bool)compressedTex)
		{
			RenderTexture.ReleaseTemporary(loadingRT);
			ApplyTexture(compressedTex, textureId, keyword, setUv);
			if (isNew)
			{
				BC7Enc.SaveDDS(hash, compressedTex, resInfo, false);
				compressedTex.Apply(false, true);
			}
		}
	}

	private void ApplyTexture(Texture texture, string textureId, string keyword, bool setUv)
	{
		if (uv.x == 1f && uv.y == 1f && uv.z == 0f && uv.w == 0f && textureId != "_NormalTex")
		{
			texture.wrapMode = TextureWrapMode.Clamp;
		}
		materialInstance.SetTexture(textureId, texture);
		if (!string.IsNullOrEmpty(keyword))
		{
			materialInstance.EnableKeyword(keyword);
		}
		if (setUv)
		{
			materialInstance.SetVector(textureId + "_ST", uv);
		}
	}
}
