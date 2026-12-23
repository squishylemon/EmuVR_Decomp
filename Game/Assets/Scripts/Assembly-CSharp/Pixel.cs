using System;
using UnityEngine;

public class Pixel
{
	public enum PixelMode
	{
		None = 0,
		TV_SlotMask = 1,
		TV_ApertureGrille = 2,
		Monitor_ShadowMask = 3,
		LCD = 4
	}

	private static Pixel[] pixels;

	private static Texture distanceMip;

	private static bool inited;

	private Texture2D texture;

	private Vector4 pixelTiling;

	private bool lcdMode;

	private static void Init()
	{
		if (!inited)
		{
			inited = true;
			pixels = new Pixel[Enum.GetValues(typeof(PixelMode)).Length];
			int num = 0;
			pixels[num] = new Pixel();
			pixels[num].texture = null;
			pixels[num].pixelTiling = new Vector4(1f, 1f, 1f, 1f);
			pixels[num].lcdMode = true;
			num = 1;
			pixels[num] = new Pixel();
			pixels[num].texture = FadeMipsToColor(UnityEngine.Object.Instantiate(Resources.Load<Texture2D>("Textures/Pixels/TV_SlotMask")));
			pixels[num].pixelTiling = new Vector4(800f, 600f, 0.5f, 0.5f);
			pixels[2] = pixels[1];
			num = 3;
			pixels[num] = new Pixel();
			pixels[num].texture = FadeMipsToColor(UnityEngine.Object.Instantiate(Resources.Load<Texture2D>("Textures/Pixels/Monitor_ShadowMask")));
			pixels[num].pixelTiling = new Vector4(1024f, 768f, 1f, 2f);
			num = 4;
			pixels[num] = new Pixel();
			pixels[num].texture = FadeMipsToColor(UnityEngine.Object.Instantiate(Resources.Load<Texture2D>("Textures/Pixels/LCD")), null, 2, 0);
			pixels[num].pixelTiling = new Vector4(640f, 480f, 1f, 1f);
			pixels[num].lcdMode = true;
			distanceMip = CreateDistanceMip();
		}
	}

	public static void SetupMaterial(Material material, PixelMode pixelMode)
	{
		Init();
		Pixel pixel = pixels[(int)pixelMode];
		material.SetTexture("_PixelTex", pixel.texture);
		material.SetVector("_PixelTiling", pixel.pixelTiling);
		material.SetTexture("_DistanceMipTex", distanceMip);
		material.SetKeywordEnabled("LCD_MODE", pixel.lcdMode);
		material.SetKeywordEnabled("SUBPIXEL_MODE", !pixel.lcdMode);
	}

	private static Texture2D FadeMipsToColor(Texture2D texture, Color? color = null, int skip = 1, int cut = 1)
	{
		Color b = color ?? Color.white;
		for (int i = skip; i < texture.mipmapCount; i++)
		{
			float t = (float)(i - skip) / ((float)(texture.mipmapCount - skip - cut) - 1f);
			Color[] array = texture.GetPixels(i);
			for (int j = 0; j < array.Length; j++)
			{
				array[j] = Color.Lerp(array[j], b, t);
			}
			texture.SetPixels(array, i);
		}
		texture.Apply(false, true);
		return texture;
	}

	private static Texture2D CreateDistanceMip()
	{
		int num = 32 * 32;
		Texture2D texture2D = new Texture2D(32, 32, TextureFormat.RGB24, true);
		texture2D.filterMode = FilterMode.Trilinear;
		texture2D.anisoLevel = 0;
		texture2D.mipMapBias = 8f;
		for (int i = 0; i < texture2D.mipmapCount; i++)
		{
			float t = (float)i / ((float)texture2D.mipmapCount - 1f);
			Color[] array = new Color[num];
			for (int j = 0; j < num; j++)
			{
				array[j] = Color.Lerp(Color.black, Color.white, t);
			}
			texture2D.SetPixels(array, i);
		}
		texture2D.Apply(false, true);
		return texture2D;
	}

	public override string ToString()
	{
		Texture2D texture2D = texture;
		if ((object)texture2D == null)
		{
			return null;
		}
		return texture2D.ToString();
	}
}
