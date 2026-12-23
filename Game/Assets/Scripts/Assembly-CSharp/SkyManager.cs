using System;
using UnityEngine;
using UnityEngine.Rendering;

[ExecuteInEditMode]
public class SkyManager : MonoBehaviour
{
	private const float TIME_THRESHOLD = 2.3148148E-05f;

	private const float REALTIME_REFLECTION_THRESHOLD = 5f;

	public static SkyManager Instance;

	private static Material backupSkybox;

	public Light sunLight;

	public Transform moon;

	public Light moonLight;

	public Light windowLight;

	[Range(0f, 1f)]
	public float north;

	[Range(0f, 1f)]
	public float altitude;

	[Range(0f, 1f)]
	public float time;

	private float lastTime = -1f;

	public string clockTime;

	public Gradient sunColor;

	public AnimationCurve sunIntensity;

	public Gradient moonColor;

	public AnimationCurve moonIntensity;

	public AnimationCurve cubemapBlending;

	public AnimationCurve reflectionUpdateTime;

	public AnimationCurve luminosity;

	public AnimationCurve ambientIntensity;

	public AnimationCurve outdoorsReflectionIntensity;

	private bool usingCubemap;

	private bool wasWinter;

	private SeasonManager.Season previousSeason = SeasonManager.Season.Unset;

	private LightShadowResolution windowShadowBackup = LightShadowResolution.Medium;

	private float moonShadowBackup = -1f;

	private float lastReflectionTime;

	private void Awake()
	{
		Instance = this;
		RenderSettings.ambientIntensity = 1f;
	}

	private void Update()
	{
		if (Application.isPlaying && SessionPlayer.IsReady)
		{
			time = TimeManager.Time;
			if ((bool)SeasonManager.Instance && previousSeason != SeasonManager.CurrentSeason)
			{
				previousSeason = SeasonManager.CurrentSeason;
				ForceUpdate();
			}
		}
		if (wasWinter != SeasonManager.IsWinter)
		{
			OnWinterChanged();
		}
		time %= 1f;
		if (Mathf.Abs(lastTime - time) < 2.3148148E-05f || !LevelManager.IsLoaded)
		{
			return;
		}
		lastTime = time;
		if (Application.isEditor)
		{
			TimeSpan timeSpan = TimeSpan.FromDays(time);
			clockTime = timeSpan.Hours.ToString("00") + ":" + timeSpan.Minutes.ToString("00") + ":" + timeSpan.Seconds.ToString("00");
		}
		sunLight.transform.rotation = Quaternion.AngleAxis(360f - time * 360f - 90f, Vector3.up);
		sunLight.transform.rotation = Quaternion.AngleAxis(altitude * 90f, Vector3.back) * sunLight.transform.rotation;
		sunLight.transform.rotation = Quaternion.AngleAxis(north * 360f, Vector3.up) * sunLight.transform.rotation;
		sunLight.transform.rotation = base.transform.rotation * sunLight.transform.rotation;
		moon.rotation = Quaternion.LookRotation(-sunLight.transform.forward, sunLight.transform.up);
		sunLight.color = sunColor.Evaluate(time);
		sunLight.intensity = sunIntensity.Evaluate(time) * (SeasonManager.IsWinter ? 0.7f : 1f);
		moonLight.color = moonColor.Evaluate(time);
		moonLight.intensity = moonIntensity.Evaluate(time) * (SeasonManager.IsWinter ? 0.7f : 1f);
		if (!TimeManager.RealTime || Time.unscaledTime > TimeManager.LastRealTime + 5f)
		{
			RenderSettings.ambientIntensity = ambientIntensity.Evaluate(time);
			TimeManager.LastRealTime = Time.unscaledTime;
		}
		float num = outdoorsReflectionIntensity.Evaluate(time);
		ReflectionProbeManager.SetOutdoorsProbesIntensity(num);
		if (SeasonManager.IsWinter)
		{
			RenderSettings.fogDensity = Mathf.Max(0.004f, num * 0.02f);
		}
		else
		{
			RenderSettings.fogDensity = Mathf.Max(0.002f, num * 0.007f);
		}
		windowLight.color = ((sunLight.color.grayscale > moonLight.color.grayscale) ? sunLight.color : moonLight.color);
		if (sunLight.intensity > 0f || moonLight.intensity <= 0f)
		{
			if (windowLight.shadows == LightShadows.None)
			{
				windowLight.shadows = LightShadows.Soft;
			}
		}
		else if (windowLight.shadows == LightShadows.Soft)
		{
			windowLight.shadows = LightShadows.None;
		}
		ScreenLightManager.updateLightColors = luminosity.Evaluate(time) < 1f;
		float num2 = cubemapBlending.Evaluate(time);
		if (num2 > 0f)
		{
			RenderSettings.skybox.SetFloat("_CubemapExposure", num2);
			RenderSettings.skybox.SetMatrix("_CubemapRotation", Matrix4x4.TRS(Vector3.zero, Quaternion.Inverse(moon.rotation), Vector3.one));
			if (!usingCubemap)
			{
				usingCubemap = true;
				RenderSettings.skybox.EnableKeyword("_CUBE");
			}
		}
		else if (usingCubemap)
		{
			usingCubemap = false;
			RenderSettings.skybox.DisableKeyword("_CUBE");
		}
		if (SeasonManager.IsWinter)
		{
			WinterManager.UpdateWeatherTint(1f - num2);
		}
		if (Mathf.Abs(time - lastReflectionTime) > ((ReflectionProbeManager.ProbesCount > 2) ? 0.025f : reflectionUpdateTime.Evaluate(time)))
		{
			lastReflectionTime = time;
			ReflectionProbeManager.RenderProbeDelayed();
		}
	}

	public void ForceUpdate()
	{
		lastTime = -1f;
	}

	private void OnWinterChanged()
	{
		if (SeasonManager.IsWinter)
		{
			windowShadowBackup = windowLight.shadowResolution;
			moonShadowBackup = moonLight.shadowStrength;
			windowLight.shadowResolution = LightShadowResolution.Low;
			moonLight.shadowStrength = 0.8f;
			WinterManager.UpdateWeatherTint(1f - cubemapBlending.Evaluate(time));
		}
		else if (moonShadowBackup > -1f)
		{
			windowLight.shadowResolution = windowShadowBackup;
			moonLight.shadowStrength = moonShadowBackup;
		}
		wasWinter = SeasonManager.IsWinter;
	}
}
