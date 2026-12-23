using System;
using System.Collections;
using System.Collections.Generic;
using AmplifyOcclusion;
using MadGoat.SSAA;
using UnityEngine;
using UnityEngine.Rendering.PostProcessing;
using UnityEngine.XR;
using UnityStandardAssets.CinematicEffects;

public class GraphicSettingsManager : MonoBehaviour
{
	private static GraphicSettingsManager _instance = null;

	private static bool resolutionInited = false;

	public static List<Resolution> Resolutions = new List<Resolution>();

	public static List<Resolution> WindowedResolutions = new List<Resolution>
	{
		new Resolution
		{
			width = 640,
			height = 480
		},
		new Resolution
		{
			width = 800,
			height = 600
		},
		new Resolution
		{
			width = 1024,
			height = 768
		},
		new Resolution
		{
			width = 1280,
			height = 720
		},
		new Resolution
		{
			width = 1366,
			height = 768
		},
		new Resolution
		{
			width = 1440,
			height = 900
		},
		new Resolution
		{
			width = 1600,
			height = 900
		},
		new Resolution
		{
			width = 1680,
			height = 1050
		},
		new Resolution
		{
			width = 1920,
			height = 1080
		},
		new Resolution
		{
			width = 1920,
			height = 1200
		},
		new Resolution
		{
			width = 2048,
			height = 1152
		},
		new Resolution
		{
			width = 2560,
			height = 1440
		},
		new Resolution
		{
			width = 2560,
			height = 1600
		},
		new Resolution
		{
			width = 2880,
			height = 1620
		},
		new Resolution
		{
			width = 3200,
			height = 1800
		},
		new Resolution
		{
			width = 3840,
			height = 2160
		},
		new Resolution
		{
			width = 3840,
			height = 2400
		}
	};

	private static bool shouldMaximize = false;

	public PostProcessVolume volume;

	public static GraphicSettingsManager Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = UnityEngine.Object.FindObjectOfType<GraphicSettingsManager>();
			}
			return _instance;
		}
	}

	private IEnumerator Start()
	{
		if (!Application.isEditor && !resolutionInited && !GameManager.isHeadless)
		{
			resolutionInited = true;
			InitResolution();
		}
		SetBloomIntensity(0f);
		while (!LevelManager.IsLoaded)
		{
			yield return null;
		}
		SetSSAALevel(Settings.SSAA);
		SetSMAA(Settings.SMAA);
		SetSSRQuality(Settings.SSR);
		SetAOQuality(Settings.AO);
		SetBloomIntensity(Settings.Bloom);
		SetScreenScratchesIntensity(Settings.ScreenScratchesIntensity);
	}

	private void InitResolution()
	{
		if (Screen.fullScreen)
		{
			PlayerController.SetLockedCursor(true);
			if (PlayerVRSetup.VREnabled)
			{
				Screen.SetResolution(Settings.WindowedScreenResolution.width, Settings.WindowedScreenResolution.height, FullScreenMode.Windowed, 60);
				if (Settings.WindowedScreenResolution.refreshRate == 1)
				{
					shouldMaximize = true;
				}
				return;
			}
			FullScreenMode fullScreenMode = ((Settings.FullScreenResolution.refreshRate == 0) ? FullScreenMode.FullScreenWindow : FullScreenMode.ExclusiveFullScreen);
			Screen.SetResolution(Screen.currentResolution.width, Screen.currentResolution.height, fullScreenMode, 60);
			SetVsyncMode(fullScreenMode == FullScreenMode.ExclusiveFullScreen);
			if (Settings.FullScreenResolution.width != Screen.currentResolution.width || Settings.FullScreenResolution.height != Screen.currentResolution.height)
			{
				Resolution currentResolution = Screen.currentResolution;
				currentResolution.refreshRate = Settings.FullScreenResolution.refreshRate;
				Settings.FullScreenResolution = currentResolution;
			}
		}
		else
		{
			Screen.SetResolution(Settings.WindowedScreenResolution.width, Settings.WindowedScreenResolution.height, FullScreenMode.Windowed);
			if (Settings.WindowedScreenResolution.refreshRate == 1)
			{
				shouldMaximize = true;
			}
			SetVsyncMode(false);
		}
	}

	public void Update()
	{
		if (!Application.isEditor && !GameManager.isHeadless)
		{
			if (shouldMaximize && Time.frameCount > 2)
			{
				WindowManager.Maximize();
				shouldMaximize = false;
			}
			if (GameSystem.ControlledSystem == null && Input.GetKeyDown(KeyCode.Return) && Input.GetKey(KeyCode.LeftAlt))
			{
				SetFullscreen(!Screen.fullScreen);
			}
		}
	}

	public static void SetResolution(int width, int height)
	{
		if (!GameManager.isHeadless)
		{
			if (Screen.fullScreen)
			{
				FullScreenMode fullScreenMode = ((Settings.FullScreenResolution.refreshRate == 0) ? FullScreenMode.FullScreenWindow : FullScreenMode.ExclusiveFullScreen);
				Screen.SetResolution(width, height, fullScreenMode, 60);
				SetVsyncMode(fullScreenMode == FullScreenMode.ExclusiveFullScreen);
				Settings.FullScreenResolution = new Resolution
				{
					width = width,
					height = height,
					refreshRate = Settings.FullScreenResolution.refreshRate
				};
			}
			else
			{
				Screen.SetResolution(width, height, FullScreenMode.Windowed, 60);
				SetVsyncMode(false);
				Settings.WindowedScreenResolution = new Resolution
				{
					width = width,
					height = height,
					refreshRate = 0
				};
			}
		}
	}

	public static void SetFullscreen(bool fullscreen)
	{
		if (GameManager.isHeadless)
		{
			return;
		}
		Resolution resolution = (Screen.fullScreen ? Settings.WindowedScreenResolution : Settings.FullScreenResolution);
		FullScreenMode fullScreenMode;
		if (fullscreen)
		{
			fullScreenMode = ((resolution.refreshRate == 0) ? FullScreenMode.FullScreenWindow : FullScreenMode.ExclusiveFullScreen);
			PlayerController.SetLockedCursor(true);
		}
		else
		{
			fullScreenMode = FullScreenMode.Windowed;
			if (!Settings.StartMouseLocked)
			{
				PlayerController.SetLockedCursor(false);
			}
			if (resolution.refreshRate == 1)
			{
				shouldMaximize = true;
			}
		}
		Screen.SetResolution(resolution.width, resolution.height, fullScreenMode, 60);
		SetVsyncMode(fullScreenMode == FullScreenMode.ExclusiveFullScreen);
	}

	public static void SetSSAALevel(float level)
	{
		if (PlayerVRSetup.VREnabled)
		{
			XRSettings.eyeTextureResolutionScale = level;
		}
		else
		{
			MadGoatSSAA.SetAllAsScale(level);
			if (level <= 0.5f)
			{
				MadGoatSSAA.SetAllDownsamplingSettings(Filter.POINT, 0f, 0.5f);
			}
			else if (level < 1f)
			{
				MadGoatSSAA.SetAllDownsamplingSettings(Filter.BILINEAR, 0f, 0.5f);
			}
			else
			{
				MadGoatSSAA.SetAllDownsamplingSettings(false);
			}
		}
		Shader.SetGlobalFloat("_SSAALevel", Mathf.Max(0.98f, level));
		PlayerVRSetup.StreamingController.streamingMipmapBias = -1.25f - Mathf.Log(level, 2f);
	}

	public static void SetSMAA(bool enabled)
	{
		if (PlayerVRSetup.VREnabled)
		{
			AntiAliasing component = PlayerVRSetup.PlayerCamera.GetComponent<AntiAliasing>();
			if ((bool)component)
			{
				component.enabled = enabled;
			}
		}
		else
		{
			PostProcessLayer component2 = PlayerVRSetup.PlayerCameraRenderer.GetComponent<PostProcessLayer>();
			if ((bool)component2)
			{
				component2.antialiasingMode = (enabled ? PostProcessLayer.Antialiasing.SubpixelMorphologicalAntialiasing : PostProcessLayer.Antialiasing.None);
			}
		}
	}

	public static void SetSSRQuality(int quality)
	{
		int num = quality - 1;
		ScreenSpaceReflections outSetting = null;
		if (Instance.volume.profile.TryGetSettings<ScreenSpaceReflections>(out outSetting))
		{
			if (num < 0)
			{
				outSetting.active = false;
				return;
			}
			outSetting.active = true;
			outSetting.preset.overrideState = true;
			outSetting.preset.value = new ScreenSpaceReflectionPresetParameter
			{
				value = (ScreenSpaceReflectionPreset)num
			};
		}
	}

	public static void SetAOQuality(int quality)
	{
		AmplifyOcclusionEffect component = PlayerVRSetup.PlayerCameraRenderer.GetComponent<AmplifyOcclusionEffect>();
		if (component != null)
		{
			switch (quality)
			{
			case 0:
				component.enabled = false;
				break;
			case 1:
				component.enabled = true;
				component.Downsample = true;
				component.SampleCount = ((!PlayerVRSetup.VREnabled) ? SampleCountLevel.Medium : SampleCountLevel.Low);
				break;
			case 2:
				component.enabled = true;
				component.Downsample = (PlayerVRSetup.VREnabled ? true : false);
				component.SampleCount = SampleCountLevel.Medium;
				break;
			case 3:
				component.enabled = true;
				component.Downsample = false;
				component.SampleCount = (PlayerVRSetup.VREnabled ? SampleCountLevel.Medium : SampleCountLevel.High);
				break;
			case 4:
				component.enabled = true;
				component.Downsample = false;
				component.SampleCount = (PlayerVRSetup.VREnabled ? SampleCountLevel.High : SampleCountLevel.VeryHigh);
				break;
			}
		}
	}

	public static void SetBloomIntensity(float intensity)
	{
		Bloom outSetting;
		if (Instance.volume.profile.TryGetSettings<Bloom>(out outSetting))
		{
			outSetting.active = intensity > 0f;
			outSetting.diffusion.value = Mathf.Lerp(2f, 8f, intensity / 2f);
		}
	}

	public static void SetScreenScratchesIntensity(float intensity)
	{
		Shader.SetGlobalFloat("_ScreenSmoothnessGlobal", Mathf.Clamp01(1f - intensity));
	}

	public static string ResolutionToString(Resolution resolution, bool fullscreen)
	{
		string text = (fullscreen ? "e" : "m");
		return resolution.width + "x" + resolution.height + ((resolution.refreshRate == 1) ? text : "");
	}

	public static Resolution ParseResolution(string res, bool fullscreen)
	{
		try
		{
			if (Resolutions.Count <= 0)
			{
				Resolution[] resolutions = Screen.resolutions;
				for (int i = 0; i < resolutions.Length; i++)
				{
					Resolution resolution = resolutions[i];
					if (Resolutions.FindIndex((Resolution newRes) => newRes.width == resolution.width && newRes.height == resolution.height) < 0)
					{
						Resolutions.Add(new Resolution
						{
							width = resolution.width,
							height = resolution.height,
							refreshRate = 60
						});
					}
				}
			}
			if (string.IsNullOrEmpty(res))
			{
				throw new Exception();
			}
			bool flag = res.EndsWith(fullscreen ? "e" : "m");
			if (flag)
			{
				res = res.Substring(0, res.Length - 1);
			}
			string[] array = res.Split('x');
			if (array.Length != 2)
			{
				throw new Exception();
			}
			int num = int.Parse(array[0]);
			int num2 = int.Parse(array[1]);
			if (fullscreen)
			{
				bool flag2 = false;
				foreach (Resolution resolution2 in Resolutions)
				{
					if (resolution2.width == num && resolution2.height == num2)
					{
						flag2 = true;
						break;
					}
				}
				if (!flag2)
				{
					throw new Exception();
				}
			}
			return new Resolution
			{
				width = num,
				height = num2,
				refreshRate = (flag ? 1 : 0)
			};
		}
		catch (Exception)
		{
			if (fullscreen)
			{
				return new Resolution
				{
					width = Screen.currentResolution.width,
					height = Screen.currentResolution.height,
					refreshRate = 0
				};
			}
			if (Screen.fullScreen)
			{
				return new Resolution
				{
					width = 1600,
					height = 900,
					refreshRate = 0
				};
			}
			return new Resolution
			{
				width = Screen.width,
				height = Screen.height,
				refreshRate = 0
			};
		}
	}

	public static void SetVsyncMode(bool exclusiveFullscreen)
	{
		if (!Application.isEditor && !PlayerVRSetup.VREnabled && !GameManager.isHeadless)
		{
			QualitySettings.vSyncCount = (((exclusiveFullscreen || Screen.currentResolution.refreshRate <= 62 || Settings.VSync == 1) && Settings.VSync != -1) ? 1 : 0);
		}
	}

	private void OnApplicationQuit()
	{
		if (!Application.isEditor && !Screen.fullScreen)
		{
			bool flag = WindowManager.IsMaximized();
			if (flag)
			{
				WindowManager.Maximize(false);
			}
			Settings.WindowedScreenResolution = new Resolution
			{
				width = Screen.width,
				height = Screen.height,
				refreshRate = (flag ? 1 : 0)
			};
		}
	}
}
