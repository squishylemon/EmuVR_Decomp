using System.Collections;
using System.IO;
using Mirror;
using UnityEngine;

public class CustomTextureLoader : MonoBehaviour
{
	private static Vector4 defaultUV = new Vector4(1f, 1f, 0f, 0f);

	public string path;

	public Material materialOverride;

	public Vector2 uvMultiplier = Vector2.one;

	private Vector4 uv;

	private string labelPath;

	public IEnumerator Load()
	{
		if (!NetworkServer.active)
		{
			RemoteTextureManager.RemoteTexture remoteTexture = RemoteTextureManager.GetRemoteTexture(path);
			while (!remoteTexture.isDone)
			{
				yield return null;
			}
			if (remoteTexture.isError || !File.Exists(remoteTexture.CacheFilePath))
			{
				yield break;
			}
			labelPath = remoteTexture.CacheFilePath;
		}
		else if (!GamesManager.TryFindImagePath(path, out labelPath))
		{
			yield break;
		}
		Renderer component = GetComponent<Renderer>();
		if (materialOverride != null)
		{
			Vector4 vector = component.sharedMaterial.GetVector("_MainTex_ST");
			component.sharedMaterial = materialOverride;
			if (vector != defaultUV)
			{
				MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
				component.GetPropertyBlock(materialPropertyBlock);
				materialPropertyBlock.SetVector("_TextureArray_ST", vector);
				component.SetPropertyBlock(materialPropertyBlock);
			}
			StartCoroutine(LoadTexture(labelPath, component));
			yield break;
		}
		uv = new Vector4(1f, 1f, 0f, 0f);
		if (!NetworkServer.active)
		{
			RemoteTextureManager.LoadRemoteUV(path, ref uv);
		}
		else
		{
			string text = Path.ChangeExtension(path, ".txt");
			if (File.Exists(text))
			{
				uv.x = Settings.ParseFloat(GamesManager.ReadKey(text, "tiling_x"), uv.x);
				uv.y = Settings.ParseFloat(GamesManager.ReadKey(text, "tiling_y"), uv.y);
				uv.z = Settings.ParseFloat(GamesManager.ReadKey(text, "offset_x"), uv.z);
				uv.w = Settings.ParseFloat(GamesManager.ReadKey(text, "offset_y"), uv.w);
			}
		}
		uv.x *= uvMultiplier.x;
		uv.y *= uvMultiplier.y;
		StartCoroutine(LoadTexture(labelPath, component, false, uv));
	}

	private static IEnumerator LoadTexture(string path, Renderer renderer, bool textureArrayMode = true, Vector4 uv = default(Vector4))
	{
		if (GameManager.isHeadless)
		{
			yield break;
		}
		string loadingId = path + "_loading";
		if (textureArrayMode && LabelData.CheckLabel(loadingId, renderer))
		{
			renderer.enabled = true;
			while (!LabelData.CheckLabel(path, renderer) && !(renderer == null))
			{
				yield return null;
			}
			yield break;
		}
		bool success = true;
		if (!textureArrayMode || !LabelData.UpdateRenderer(path, renderer))
		{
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
				RenderTexture renderTexture = LabelData.Blit(textureLoader.texture, width, height);
				Object.Destroy(textureLoader.texture);
				loadingRT = LabelData.BlitLoadingOverlay(renderTexture);
				if (textureArrayMode)
				{
					LabelData.AddLabel(loadingId, loadingRT, renderer);
				}
				else
				{
					renderer.material.mainTexture = loadingRT;
					renderer.material.SetVector("_MainTex_ST", uv);
				}
				renderer.enabled = true;
				isDone = false;
				BC7Enc.Encode(renderTexture, TextureFormat.DXT1, 3, (Texture2D tex) =>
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
				if (textureArrayMode)
				{
					LabelData.AddLabel(path, compressedTex, renderer);
				}
				else
				{
					renderer.material.mainTexture = compressedTex;
					renderer.material.SetVector("_MainTex_ST", uv);
				}
				RenderTexture.ReleaseTemporary(loadingRT);
				if (isNew)
				{
					BC7Enc.SaveDDS(hash, compressedTex, resInfo, textureArrayMode);
				}
			}
			else
			{
				success = false;
			}
		}
		if (success)
		{
			renderer.enabled = true;
		}
	}
}
