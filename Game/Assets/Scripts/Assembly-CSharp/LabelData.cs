using System.Collections;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using UnityEngine;
using UnityEngine.Experimental.Rendering;

public class LabelData
{
	[IsReadOnly]
	private struct LabelFormat
	{
		[CompilerGenerated]
		private readonly int width__BackingField;

		[CompilerGenerated]
		private readonly int height__BackingField;

		[CompilerGenerated]
		private readonly GraphicsFormat textureFormat__BackingField;

		public int width
		{
			[CompilerGenerated]
			get
			{
				return width__BackingField;
			}
		}

		public int height
		{
			[CompilerGenerated]
			get
			{
				return height__BackingField;
			}
		}

		public GraphicsFormat textureFormat
		{
			[CompilerGenerated]
			get
			{
				return textureFormat__BackingField;
			}
		}

		public LabelFormat(int width, int height, GraphicsFormat format)
		{
			width__BackingField = width;
			height__BackingField = height;
			textureFormat__BackingField = format;
		}

		public LabelFormat(Texture texture)
		{
			width__BackingField = texture.width;
			height__BackingField = texture.height;
			RenderTexture renderTexture;
			Texture2D texture2D;
			if ((object)(renderTexture = texture as RenderTexture) != null)
			{
				textureFormat__BackingField = GraphicsFormatUtility.GetGraphicsFormat(renderTexture.format, renderTexture.sRGB);
			}
			else if ((object)(texture2D = texture as Texture2D) != null)
			{
				textureFormat__BackingField = GraphicsFormatUtility.GetGraphicsFormat(texture2D.format, true);
			}
			else
			{
				textureFormat__BackingField = GraphicsFormat.R8G8B8A8_SRGB;
			}
		}

		public override bool Equals(object obj)
		{
			if (!(obj is LabelFormat))
			{
				return false;
			}
			LabelFormat labelFormat = (LabelFormat)obj;
			if (width == labelFormat.width && height == labelFormat.height)
			{
				return textureFormat == labelFormat.textureFormat;
			}
			return false;
		}

		public override int GetHashCode()
		{
			return ((17 * 31 + width.GetHashCode()) * 31 + height.GetHashCode()) * 31 + textureFormat.GetHashCode();
		}

		public static bool operator ==(LabelFormat a, LabelFormat b)
		{
			return a.Equals(b);
		}

		public static bool operator !=(LabelFormat a, LabelFormat b)
		{
			return !a.Equals(b);
		}

		public override string ToString()
		{
			return string.Format("{0}_{1}_{2}", width, height, (int)textureFormat);
		}
	}

	private const int BLOCK_SIZE = 32;

	private static Texture2D blackTexture = Texture2D.blackTexture;

	private static HashSet<LabelFormat> formats = new HashSet<LabelFormat>();

	private static Dictionary<string, LabelFormat> idFormats = new Dictionary<string, LabelFormat>();

	private static Dictionary<Renderer, LabelFormat> rendererFormats = new Dictionary<Renderer, LabelFormat>();

	private static Dictionary<LabelFormat, int> lastIndex = new Dictionary<LabelFormat, int>();

	private static Dictionary<LabelFormat, Texture2DArray> textureArrays = new Dictionary<LabelFormat, Texture2DArray>();

	private static Dictionary<LabelFormat, Dictionary<string, int>> idIndices = new Dictionary<LabelFormat, Dictionary<string, int>>();

	private static Dictionary<LabelFormat, Dictionary<Material, Material>> materialMapping = new Dictionary<LabelFormat, Dictionary<Material, Material>>();

	private static Dictionary<LabelFormat, HashSet<Material>> newMaterials = new Dictionary<LabelFormat, HashSet<Material>>();

	private static Dictionary<LabelFormat, Dictionary<string, HashSet<Renderer>>> idRenderersSet = new Dictionary<LabelFormat, Dictionary<string, HashSet<Renderer>>>();

	private static Dictionary<LabelFormat, Dictionary<Renderer, string>> rendererIdMap = new Dictionary<LabelFormat, Dictionary<Renderer, string>>();

	private static Dictionary<LabelFormat, HashSet<string>> prunedList = new Dictionary<LabelFormat, HashSet<string>>();

	private static Dictionary<LabelFormat, Texture> loadingIcons = new Dictionary<LabelFormat, Texture>();

	private static MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();

	private static Shader labelMetallic;

	private static Shader labelSpecular;

	private static Shader labelRoughness;

	private static Material blitOverlay = null;

	public static Texture2D loadingIcon = null;

	public static void StaticInit()
	{
		labelMetallic = Shader.Find("EmuVR/Label Metallic");
		labelSpecular = Shader.Find("EmuVR/Label Specular");
		labelRoughness = Shader.Find("EmuVR/Label Roughness");
		loadingIcon = Resources.Load<Texture2D>("Textures/loading_media");
		blitOverlay = new Material(Resources.Load<Material>("Materials/BlitOverlay"));
		blitOverlay.SetTexture("_Overlay", Resources.Load<Texture2D>("Textures/Loading_Overlay"));
		Reset();
		CoroutineManager.Start(Prune());
	}

	public static void Reset()
	{
		foreach (LabelFormat format in formats)
		{
			Object.DestroyImmediate(textureArrays[format]);
		}
		formats.Clear();
		idFormats.Clear();
		rendererFormats.Clear();
		if (loadingIcons.Count == 0)
		{
			InitFormat(new LabelFormat(256, 256, GraphicsFormat.RGB_DXT1_SRGB));
			return;
		}
		foreach (LabelFormat key in loadingIcons.Keys)
		{
			InitFormat(key);
		}
	}

	private static void InitFormat(LabelFormat format)
	{
		if (GameManager.isHeadless || formats.Contains(format))
		{
			return;
		}
		formats.Add(format);
		lastIndex[format] = 0;
		idIndices[format] = new Dictionary<string, int>();
		materialMapping[format] = new Dictionary<Material, Material>();
		newMaterials[format] = new HashSet<Material>();
		idRenderersSet[format] = new Dictionary<string, HashSet<Renderer>>();
		rendererIdMap[format] = new Dictionary<Renderer, string>();
		prunedList[format] = new HashSet<string>();
		textureArrays[format] = new Texture2DArray(format.width, format.height, 32, format.textureFormat, TextureCreationFlags.MipChain);
		Texture value;
		if (loadingIcons.TryGetValue(format, out value))
		{
			Graphics.CopyTexture(value, 0, textureArrays[format], 0);
		}
		else if (!GraphicsFormatUtility.IsCompressedFormat(format.textureFormat))
		{
			RenderTexture renderTexture = new RenderTexture(format.width, format.height, 0, format.textureFormat)
			{
				useMipMap = true,
				autoGenerateMips = false
			};
			Graphics.Blit(loadingIcon, renderTexture);
			renderTexture.GenerateMips();
			Graphics.CopyTexture(renderTexture, 0, textureArrays[format], 0);
			loadingIcons[format] = renderTexture;
		}
		else
		{
			CoroutineManager.Start(SetupLoadingIcon(format));
		}
		idIndices[format].Add("loading", 0);
		LabelFormat value2;
		if (idFormats.TryGetValue("loading", out value2))
		{
			if (format.width > value2.width && format.height > value2.height)
			{
				idFormats["loading"] = format;
			}
		}
		else
		{
			idFormats["loading"] = format;
		}
	}

	private static IEnumerator SetupLoadingIcon(LabelFormat format)
	{
		string hash = HashCode.Of("loading_" + format);
		Texture2D cachedTexture = null;
		bool isDone = false;
		BC7Enc.LoadDDS(hash, (Texture2D tex) =>
		{
			isDone = true;
			cachedTexture = tex;
		});
		if (!isDone || cachedTexture == null)
		{
			Texture2D src = BC7Enc.GenerateColorTexture(new Color(0.33f, 0.33f, 0.33f, 1f), format.width, format.height, GraphicsFormatUtility.GetTextureFormat(format.textureFormat));
			if ((bool)textureArrays[format])
			{
				Graphics.CopyTexture(src, 0, textureArrays[format], 0);
			}
		}
		while (!isDone)
		{
			yield return null;
		}
		if ((bool)cachedTexture && new LabelFormat(cachedTexture) == format)
		{
			if ((bool)textureArrays[format])
			{
				Graphics.CopyTexture(cachedTexture, 0, textureArrays[format], 0);
			}
			loadingIcons[format] = cachedTexture;
			yield break;
		}
		RenderTexture temporary = RenderTexture.GetTemporary(format.width, format.height);
		int width;
		int height;
		int resInfo;
		CalculateResolution(temporary, out width, out height, out resInfo, 3);
		RenderTexture.ReleaseTemporary(temporary);
		RenderTexture rt = Blit(loadingIcon, width, height);
		isDone = false;
		Texture2D compressedTex = null;
		BC7Enc.Encode(rt, textureArrays[format].format, 3, (Texture2D tex) =>
		{
			compressedTex = tex;
			isDone = true;
		});
		while (!isDone)
		{
			yield return null;
		}
		if ((bool)textureArrays[format])
		{
			Graphics.CopyTexture(compressedTex, 0, textureArrays[format], 0);
		}
		BC7Enc.SaveDDS(hash, compressedTex, resInfo, false);
		loadingIcons[format] = compressedTex;
	}

	public static bool CheckLabel(string id, Renderer renderer)
	{
		if (GameManager.isHeadless)
		{
			return true;
		}
		LabelFormat value;
		if (!idFormats.TryGetValue(id, out value))
		{
			return false;
		}
		Dictionary<string, int> dictionary = idIndices[value];
		if (dictionary != null && dictionary.ContainsKey(id))
		{
			UpdateRenderer(id, renderer, value);
			return true;
		}
		return false;
	}

	public static bool UpdateRenderer(string id, Renderer renderer)
	{
		LabelFormat value;
		if (idFormats.TryGetValue(id, out value))
		{
			return UpdateRenderer(id, renderer, value);
		}
		return false;
	}

	private static bool UpdateRenderer(string id, Renderer renderer, LabelFormat format)
	{
		if (GameManager.isHeadless)
		{
			return true;
		}
		if (renderer == null)
		{
			return false;
		}
		if (!formats.Contains(format))
		{
			InitFormat(format);
		}
		if (materialMapping[format].ContainsKey(renderer.sharedMaterial))
		{
			renderer.sharedMaterial = materialMapping[format][renderer.sharedMaterial];
		}
		else if (!newMaterials[format].Contains(renderer.sharedMaterial))
		{
			Material material = new Material(renderer.sharedMaterial);
			string name = material.shader.name;
			if (name == "EmuVR/CD Iridescent")
			{
				material.EnableKeyword("_ENABLE_TEXTURE_ARRAY_ON");
			}
			else if (name.Contains("Specular"))
			{
				material.shader = labelSpecular;
			}
			else if (name.Contains("Autodesk"))
			{
				material.shader = labelRoughness;
			}
			else
			{
				material.shader = labelMetallic;
			}
			material.enableInstancing = true;
			material.SetTexture("_TextureArray", textureArrays[format]);
			materialMapping[format].Add(renderer.sharedMaterial, material);
			newMaterials[format].Add(material);
			renderer.sharedMaterial = material;
		}
		Dictionary<string, int> dictionary = idIndices[format];
		if (dictionary == null || !dictionary.ContainsKey(id))
		{
			return false;
		}
		renderer.GetPropertyBlock(materialPropertyBlock);
		materialPropertyBlock.SetFloat("_TextureIndex", idIndices[format][id]);
		renderer.SetPropertyBlock(materialPropertyBlock);
		string value = null;
		LabelFormat value2;
		if (rendererFormats.TryGetValue(renderer, out value2))
		{
			rendererIdMap[value2].TryGetValue(renderer, out value);
		}
		if (id != "loading" && !id.Contains(": "))
		{
			prunedList[format].Remove(id);
			rendererIdMap[format][renderer] = id;
			rendererFormats[renderer] = format;
			if (!idRenderersSet[format].ContainsKey(id))
			{
				idRenderersSet[format][id] = new HashSet<Renderer> { renderer };
			}
			else
			{
				idRenderersSet[format][id].Add(renderer);
			}
		}
		if (value != null && value != id && value != "loading" && !value.Contains(": ") && idRenderersSet[value2].ContainsKey(value))
		{
			idRenderersSet[value2][value].Remove(renderer);
			if (idRenderersSet[value2][value].Count == 0)
			{
				prunedList[value2].Add(value);
			}
		}
		return true;
	}

	public static void AddLabel(string id, Texture texture, Renderer renderer, bool clearTexture = true)
	{
		if (GameManager.isHeadless || texture == null || renderer == null)
		{
			return;
		}
		LabelFormat labelFormat = new LabelFormat(texture);
		if (!formats.Contains(labelFormat))
		{
			InitFormat(labelFormat);
		}
		if (idIndices[labelFormat] != null && idIndices[labelFormat].ContainsKey(id))
		{
			UpdateRenderer(id, renderer, labelFormat);
			return;
		}
		int value = 0;
		foreach (string item in prunedList[labelFormat])
		{
			if (idIndices[labelFormat].TryGetValue(item, out value))
			{
				idIndices[labelFormat].Remove(item);
				idIndices[labelFormat].Add(id, value);
				prunedList[labelFormat].Remove(item);
				break;
			}
		}
		if (value == 0)
		{
			idIndices[labelFormat].Add(id, ++lastIndex[labelFormat]);
			if (lastIndex[labelFormat] > textureArrays[labelFormat].depth - 1)
			{
				ExpandTextureArray(labelFormat);
			}
		}
		idFormats[id] = labelFormat;
		Graphics.CopyTexture(texture, 0, textureArrays[labelFormat], (value > 0) ? value : lastIndex[labelFormat]);
		UpdateRenderer(id, renderer, labelFormat);
		if (clearTexture)
		{
			RenderTexture temp;
			if ((object)(temp = texture as RenderTexture) != null)
			{
				RenderTexture.ReleaseTemporary(temp);
			}
			else
			{
				Object.Destroy(texture);
			}
		}
	}

	private static void ExpandTextureArray(LabelFormat format)
	{
		Texture2DArray texture2DArray = textureArrays[format];
		textureArrays[format] = new Texture2DArray(texture2DArray.width, texture2DArray.height, texture2DArray.depth + 32, texture2DArray.format, true);
		for (int i = 0; i < texture2DArray.depth; i++)
		{
			Graphics.CopyTexture(texture2DArray, i, textureArrays[format], i);
		}
		Object.DestroyImmediate(texture2DArray);
		foreach (Material item in newMaterials[format])
		{
			item.SetTexture("_TextureArray", textureArrays[format]);
		}
	}

	private static IEnumerator Prune()
	{
		if (GameManager.isHeadless)
		{
			yield break;
		}
		List<Renderer> destroyedRenderers = new List<Renderer>();
		while (true)
		{
			yield return new WaitForSeconds(1f);
			foreach (LabelFormat format in formats)
			{
				destroyedRenderers.Clear();
				foreach (KeyValuePair<Renderer, string> item in rendererIdMap[format])
				{
					if (item.Key == null && item.Value != "loading" && !item.Value.Contains(": "))
					{
						idRenderersSet[format][item.Value].Remove(item.Key);
						if (idRenderersSet[format][item.Value].Count == 0)
						{
							prunedList[format].Add(item.Value);
						}
						destroyedRenderers.Add(item.Key);
					}
				}
				foreach (Renderer item2 in destroyedRenderers)
				{
					rendererIdMap[format].Remove(item2);
				}
			}
		}
	}

	public static RenderTexture BlitLoadingOverlay(Texture texture)
	{
		RenderTexture temporary = RenderTexture.GetTemporary(128, 128, 0, RenderTextureFormat.ARGB32);
		temporary.useMipMap = true;
		temporary.autoGenerateMips = false;
		Graphics.Blit((texture.width > 300 || texture.height > 300) ? Blit(texture, 128, 128) : texture, temporary, blitOverlay);
		temporary.GenerateMips();
		return temporary;
	}

	public static RenderTexture Blit(Texture texture, int width, int height, Material material = null)
	{
		if (GameManager.isHeadless)
		{
			return new RenderTexture(4, 4, 0, RenderTextureFormat.ARGB32);
		}
		RenderTexture renderTexture = null;
		int num = 2 * width + 64;
		int num2 = 2 * height + 64;
		while (true)
		{
			Texture texture2 = renderTexture ?? texture;
			int num3 = ((texture2.width > num) ? (texture2.width / 2) : texture2.width);
			int num4 = ((texture2.height > num2) ? (texture2.height / 2) : texture2.height);
			if (num3 == texture2.width && num4 == texture2.height)
			{
				break;
			}
			RenderTexture temporary = RenderTexture.GetTemporary(num3, num4, 0);
			Graphics.Blit(texture2, temporary);
			if (renderTexture != null)
			{
				RenderTexture.ReleaseTemporary(renderTexture);
			}
			renderTexture = temporary;
		}
		RenderTexture temporary2 = RenderTexture.GetTemporary(width, height, 0);
		if (material != null)
		{
			Graphics.Blit(blackTexture, temporary2);
			Graphics.Blit(renderTexture ?? texture, temporary2, material);
		}
		else
		{
			Graphics.Blit(renderTexture ?? texture, temporary2);
		}
		if (renderTexture != null)
		{
			RenderTexture.ReleaseTemporary(renderTexture);
		}
		return temporary2;
	}

	public static void CalculateResolution(Texture texture, out int width, out int height, out int resInfo, int defaultLevel = 0)
	{
		width = Mathf.ClosestPowerOfTwo(texture.width);
		height = Mathf.ClosestPowerOfTwo(texture.height);
		int num = Mathf.Max(width, height);
		resInfo = ((num > 512) ? ((num <= 1024) ? 1 : 2) : 0);
		resInfo += defaultLevel * 4;
		int customTextureMaxResolution = Settings.CustomTextureMaxResolution;
		customTextureMaxResolution = Mathf.Min(customTextureMaxResolution << defaultLevel, 2048);
		width = Mathf.Min(width, customTextureMaxResolution);
		height = Mathf.Min(height, customTextureMaxResolution);
	}
}
