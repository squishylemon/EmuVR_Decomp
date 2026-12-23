using System.Collections;
using UnityEngine;

public class WinterManager : MonoBehaviour
{
	private static WinterManager Instance;

	private static float initValue = -1f;

	public Color weatherTint = new Color(0.6f, 0.6f, 0.6f, 0f);

	public float weatherTintIntensity = 0.7f;

	public Cubemap cubemap;

	private Material skybox;

	private Cubemap cubemapBackup;

	private float sunSizeBackup;

	private Color weatherTintBackup;

	private int shadowQualityBackup;

	private IEnumerator Start()
	{
		yield return null;
		Instance = this;
		if ((bool)cubemap)
		{
			skybox = RenderSettings.skybox;
			cubemapBackup = (Cubemap)skybox.GetTexture("_CubemapTex");
			sunSizeBackup = skybox.GetFloat("_SunSize");
			weatherTintBackup = skybox.GetColor("_WeatherTint");
			skybox.SetTexture("_CubemapTex", cubemap);
			skybox.SetFloat("_SunSize", 0.022f);
		}
		skybox.EnableKeyword("_WEATHERTINT");
		shadowQualityBackup = QualitySettings.shadowCascades;
		QualitySettings.shadowCascades = 0;
	}

	private void Update()
	{
		if (initValue > -1f)
		{
			UpdateWeatherTint(initValue);
		}
	}

	private void OnDestroy()
	{
		if ((bool)Instance)
		{
			if ((bool)cubemap && (bool)skybox && (bool)cubemapBackup)
			{
				skybox.SetTexture("_CubemapTex", cubemapBackup);
				skybox.SetFloat("_SunSize", sunSizeBackup);
				skybox.SetColor("_WeatherTint", weatherTintBackup);
			}
			skybox.DisableKeyword("_WEATHERTINT");
			QualitySettings.shadowCascades = shadowQualityBackup;
			Instance = null;
		}
	}

	public static void UpdateWeatherTint(float intensity)
	{
		if (!Instance)
		{
			initValue = intensity;
			return;
		}
		initValue = -1f;
		Instance.weatherTint.a = intensity * Instance.weatherTintIntensity;
		Instance.skybox.SetVector("_WeatherTint", Instance.weatherTint);
	}
}
