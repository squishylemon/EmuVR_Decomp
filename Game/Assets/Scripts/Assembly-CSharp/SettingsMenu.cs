using System;
using EmuVR.InputManager;
using Mirror;
using UnityEngine;
using UnityEngine.UI;

public class SettingsMenu : MonoBehaviour
{
	public static bool ShouldAbortScale;

	public Toggle realTimeClock;

	public Slider clockTime;

	public Text clockTimeText;

	public Dropdown season;

	public Dropdown gameSpawner;

	public Toggle objectSpawner;

	public Slider retroarchVolume;

	public Text retroarchVolumeText;

	public Slider retroarchDirectionalAudio;

	public Text retroarchDirectionalAudioText;

	public Toggle disableRiftAudio;

	public Slider menuDistance;

	public Text menuDistanceText;

	public Dropdown ugcSorting;

	public Toggle hideClock;

	public Toggle lightUnderDoor;

	public Toggle hideBaseboard;

	public Dropdown randomEvents;

	public Toggle smaa;

	public Slider ssaa;

	public Text ssaaText;

	public Toggle fullscreen;

	public Dropdown resolution;

	public Dropdown aoQuality;

	public Dropdown ssrQuality;

	public Slider bloom;

	public Text bloomText;

	public Dropdown screenLightColorUpdate;

	public Dropdown screenLightBounceQuality;

	public Dropdown screenLightShadowQuality;

	public Dropdown customTextureQuality;

	public Slider screenScratches;

	public Text screenScratchesText;

	public Toggle disableHUD;

	public Dropdown movementMode;

	public Toggle instantaneousAcceleration;

	public Dropdown rotationMode;

	public Slider snapRotation;

	public Text snapRotationText;

	public Slider smoothRotationSpeed;

	public Text smoothRotationSpeedText;

	public Toggle invertCameraY;

	public Dropdown runKeyMode;

	public Dropdown runButtonMode;

	public Toggle altHandPhysics;

	public Toggle throwInsert;

	public Slider playerScale;

	public Text playerScaleText;

	public GameObject playerScaleError;

	public Dropdown viveTouchMode;

	public Toggle startMouseLocked;

	public Dropdown gunAlignmentDirection;

	public Slider gunAlignment;

	public Text gunAlignmentText;

	public Dropdown gunGripTrigger;

	public Dropdown gunGripAction;

	public Dropdown gunPointUp;

	public Dropdown gunPointDown;

	public Toggle gunVibration;

	public Toggle gunTwoHanded;

	public Slider gunRecoil;

	public Text gunRecoilText;

	private Resolution previousResolution;

	private bool ignoreResolution;

	private bool wasFullscreen;

	private bool realTimeClockIgnoreChange;

	private float lastScaleErrorTime;

	private float lastEggClickTime = -1f;

	private int eggClickCount;

	private void Start()
	{
		if (PlayerVRSetup.VREnabled)
		{
			aoQuality.options[0].text = "Off (Default)";
			aoQuality.options[2].text = "Medium";
			SetInteractable(invertCameraY, false);
		}
		else
		{
			SetInteractable(menuDistance, false);
			SetInteractable(movementMode, false);
			SetInteractable(rotationMode, false);
			SetInteractable(snapRotation, false);
			SetInteractable(smoothRotationSpeed, false);
			SetInteractable(altHandPhysics, false);
			SetInteractable(playerScale, false);
			SetInteractable(gunAlignment, false);
			SetInteractable(gunGripTrigger, false);
			SetInteractable(gunPointUp, false);
			SetInteractable(gunPointDown, false);
			SetInteractable(gunVibration, false);
			SetInteractable(gunTwoHanded, false);
			SetInteractable(gunRecoil, false);
		}
		if (TimeManager.RealTime)
		{
			SetInteractable(clockTime, false);
		}
		if (PlayerVRSetup.VRMode != PlayerVRSetup.VRSDK.Oculus)
		{
			SetInteractable(disableRiftAudio, false);
		}
		SetInteractable(viveTouchMode, false);
		realTimeClock.isOn = TimeManager.RealTime;
		clockTime.value = TimeManager.Time;
		SetClockText(clockTime.value);
		season.value = Settings.Season;
		gameSpawner.value = Settings.StartSpawn;
		objectSpawner.isOn = Settings.StartSpawnObjects;
		retroarchVolume.value = Settings.RetroarchVolume;
		retroarchVolumeText.text = (retroarchVolume.value * 100f).ToString("f0") + "%";
		retroarchDirectionalAudio.value = Settings.RetroarchDirectionalAudio;
		retroarchDirectionalAudioText.text = (retroarchDirectionalAudio.value * 100f).ToString("f0") + "%";
		disableRiftAudio.isOn = Settings.DisableRiftHeadphones;
		menuDistance.value = Settings.MenuDistance;
		menuDistanceText.text = menuDistance.value.ToString("f1");
		ugcSorting.value = Settings.UGCSorting;
		hideClock.isOn = !Settings.ShowClock;
		lightUnderDoor.isOn = Settings.LightUnderDoor;
		hideBaseboard.isOn = Settings.HideBaseboard;
		randomEvents.value = Mathf.Max(0, Settings.RandomEvents);
		smaa.isOn = Settings.SMAA;
		ssaa.value = Settings.SSAA;
		ssaaText.text = ssaa.value.ToString("f1");
		fullscreen.isOn = Screen.fullScreen;
		aoQuality.value = Settings.AO;
		ssrQuality.value = Settings.SSR;
		bloom.value = Settings.Bloom;
		bloomText.text = bloom.value.ToString("f1");
		screenLightColorUpdate.value = Settings.ScreenLightColorUpdate;
		screenLightBounceQuality.value = Settings.ScreenLightBounceQuality;
		screenLightShadowQuality.value = Settings.ScreenLightShadowQuality;
		customTextureQuality.value = Settings.CustomTextureQuality;
		screenScratches.value = Settings.ScreenScratchesIntensity;
		screenScratchesText.text = (screenScratches.value * 100f).ToString("f0") + "%";
		disableHUD.isOn = Settings.HideHUD;
		movementMode.value = ((!Settings.TeleportModeUI) ? 1 : 0);
		instantaneousAcceleration.isOn = Settings.InstantaneousAcceleration;
		rotationMode.value = (Settings.SmoothRotation ? 1 : 0);
		snapRotation.value = Settings.SnapRotationValue;
		snapRotationText.text = Settings.SnapRotationValue.ToString();
		smoothRotationSpeed.value = Settings.SmoothRotationSpeed;
		smoothRotationSpeedText.text = Settings.SmoothRotationSpeed.ToString();
		invertCameraY.isOn = Settings.InvertCameraY;
		runKeyMode.value = Settings.RunKeyMode;
		runButtonMode.value = Settings.RunButtonMode;
		altHandPhysics.isOn = Settings.AltHandPhysics;
		throwInsert.isOn = Settings.ThrowInsert;
		playerScale.minValue = Mathf.Min(playerScale.minValue, Settings.PlayerScale);
		playerScale.value = Settings.PlayerScale;
		playerScaleText.text = Settings.PlayerScale.ToString("f1");
		viveTouchMode.value = (int)Settings.ViveTouchMode;
		startMouseLocked.isOn = Settings.StartMouseLocked;
		gunAlignmentDirection.value = ((!(Settings.GunAlignment >= 0f)) ? 1 : 0);
		gunAlignment.maxValue = Mathf.Max(gunAlignment.maxValue, Settings.GunAlignment);
		gunAlignment.value = Mathf.Abs(Settings.GunAlignment);
		gunAlignmentText.text = Mathf.Abs(Settings.GunAlignment).ToString("f1");
		gunGripTrigger.value = Settings.GunGripTrigger;
		gunGripAction.value = Settings.GunGripAction;
		gunPointUp.value = Settings.GunPointUp;
		gunPointDown.value = Settings.GunPointDown;
		gunVibration.isOn = Settings.GunVibration;
		gunTwoHanded.isOn = !Settings.GunOneHanded;
		gunRecoil.value = Settings.GunRecoil;
		gunRecoilText.text = Settings.GunRecoil.ToString();
		realTimeClock.onValueChanged.AddListener(delegate
		{
			SetRealTimeClock();
		});
		clockTime.onValueChanged.AddListener(delegate
		{
			SetClockTime();
		});
		season.onValueChanged.AddListener(delegate
		{
			SetSeason();
		});
		gameSpawner.onValueChanged.AddListener(delegate
		{
			SetGameSpawner();
		});
		objectSpawner.onValueChanged.AddListener(delegate
		{
			SetObjectSpawner();
		});
		retroarchVolume.onValueChanged.AddListener(delegate
		{
			SetRetroarchVolume();
		});
		retroarchDirectionalAudio.onValueChanged.AddListener(delegate
		{
			SetRetroarchDirectionalAudio();
		});
		disableRiftAudio.onValueChanged.AddListener(delegate
		{
			SetDisableRiftAudio();
		});
		menuDistance.onValueChanged.AddListener(delegate
		{
			SetMenuDistance();
		});
		menuDistance.gameObject.AddComponent<DragEventHandler>().onDragEnded.AddListener(() =>
		{
			SetDelayedMenuDistance();
		});
		ugcSorting.onValueChanged.AddListener(delegate
		{
			SetUGCSorting();
		});
		hideClock.onValueChanged.AddListener(delegate
		{
			SetHideClock();
		});
		lightUnderDoor.onValueChanged.AddListener(delegate
		{
			SetLightUnderDoor();
		});
		hideBaseboard.onValueChanged.AddListener(delegate
		{
			SetHideBaseboard();
		});
		randomEvents.onValueChanged.AddListener(delegate
		{
			SetRandomEvents();
		});
		smaa.onValueChanged.AddListener(delegate
		{
			SetSMAA();
		});
		ssaa.onValueChanged.AddListener(delegate
		{
			SetSSAA();
		});
		ssaa.gameObject.AddComponent<DragEventHandler>().onDragEnded.AddListener(() =>
		{
			SetDelayedSSAA();
		});
		fullscreen.onValueChanged.AddListener(delegate
		{
			SetFullscreen();
		});
		resolution.onValueChanged.AddListener(delegate
		{
			SetResolution();
		});
		aoQuality.onValueChanged.AddListener(delegate
		{
			SetAOQuality();
		});
		ssrQuality.onValueChanged.AddListener(delegate
		{
			SetSSRQuality();
		});
		bloom.onValueChanged.AddListener(delegate
		{
			SetBloom();
		});
		bloom.gameObject.AddComponent<DragEventHandler>().onDragEnded.AddListener(() =>
		{
			SetDelayedBloom();
		});
		screenLightColorUpdate.onValueChanged.AddListener(delegate
		{
			SetScreenLightColorUpdate();
		});
		screenLightBounceQuality.onValueChanged.AddListener(delegate
		{
			SetScreenLightBounceQuality();
		});
		screenLightShadowQuality.onValueChanged.AddListener(delegate
		{
			SetScreenLightShadowQuality();
		});
		customTextureQuality.onValueChanged.AddListener(delegate
		{
			SetCustomTextureQuality();
		});
		screenScratches.onValueChanged.AddListener(delegate
		{
			SetScreenScratches();
		});
		disableHUD.onValueChanged.AddListener(delegate
		{
			SetDisableHUD();
		});
		movementMode.onValueChanged.AddListener(delegate
		{
			SetMovementMode();
		});
		instantaneousAcceleration.onValueChanged.AddListener(delegate
		{
			SetInstantaneousAcceleration();
		});
		rotationMode.onValueChanged.AddListener(delegate
		{
			SetRotationMode();
		});
		snapRotation.onValueChanged.AddListener(delegate
		{
			SetSnapRotationValue();
		});
		smoothRotationSpeed.onValueChanged.AddListener(delegate
		{
			SetSmoothRotationSpeed();
		});
		invertCameraY.onValueChanged.AddListener(delegate
		{
			SetInvertCameraY();
		});
		runKeyMode.onValueChanged.AddListener(delegate
		{
			SetRunKeyMode();
		});
		runButtonMode.onValueChanged.AddListener(delegate
		{
			SetRunButtonMode();
		});
		altHandPhysics.onValueChanged.AddListener(delegate
		{
			SetAltHandPhysics();
		});
		throwInsert.onValueChanged.AddListener(delegate
		{
			SetThrowInsert();
		});
		playerScale.onValueChanged.AddListener(delegate
		{
			SetPlayerScale();
		});
		playerScale.gameObject.AddComponent<DragEventHandler>().onDragEnded.AddListener(() =>
		{
			SetDelayedPlayerScale();
		});
		viveTouchMode.onValueChanged.AddListener(delegate
		{
			SetViveTouchMode();
		});
		startMouseLocked.onValueChanged.AddListener(delegate
		{
			SetStartMouseLocked();
		});
		gunAlignmentDirection.onValueChanged.AddListener(delegate
		{
			SetGunAlignment();
		});
		gunAlignment.onValueChanged.AddListener(delegate
		{
			SetGunAlignment();
		});
		gunGripTrigger.onValueChanged.AddListener(delegate
		{
			SetGunGripTrigger();
		});
		gunGripAction.onValueChanged.AddListener(delegate
		{
			SetGunGripAction();
		});
		gunPointUp.onValueChanged.AddListener(delegate
		{
			SetGunPointUp();
		});
		gunPointDown.onValueChanged.AddListener(delegate
		{
			SetGunPointDown();
		});
		gunVibration.onValueChanged.AddListener(delegate
		{
			SetGunVibration();
		});
		gunTwoHanded.onValueChanged.AddListener(delegate
		{
			SetGunTwoHanded();
		});
		gunRecoil.onValueChanged.AddListener(delegate
		{
			SetGunRecoil();
		});
		PopulateResolutions();
	}

	private void OnEnable()
	{
		if (playerScale.value != PlayerVRSetup.PlayerScale / 0.8f)
		{
			playerScale.value = PlayerVRSetup.PlayerScale / 0.8f;
		}
	}

	private void Update()
	{
		if (realTimeClock.isOn != TimeManager.RealTime)
		{
			realTimeClockIgnoreChange = true;
			realTimeClock.isOn = TimeManager.RealTime;
			SetInteractable(clockTime, !realTimeClock.isOn);
			realTimeClockIgnoreChange = false;
		}
		if (clockTime.value != TimeManager.Time)
		{
			clockTime.value = TimeManager.Time;
			SetClockText(clockTime.value);
		}
		if (instantaneousAcceleration.interactable != (!PlayerVRSetup.VREnabled || !Settings.TeleportModeUI))
		{
			SetInteractable(instantaneousAcceleration, !PlayerVRSetup.VREnabled || !Settings.TeleportModeUI);
		}
		if (smaa.isOn && ssaa.value <= 0.5f)
		{
			smaa.isOn = false;
			SetSMAA();
		}
		if (previousResolution.width != Screen.width || previousResolution.height != Screen.height)
		{
			DetectResolution();
		}
		if (wasFullscreen != Screen.fullScreen)
		{
			wasFullscreen = Screen.fullScreen;
			fullscreen.isOn = Screen.fullScreen;
			PopulateResolutions();
		}
		if (season.interactable != (NetworkServer.active && (bool)SeasonManager.Instance))
		{
			SetInteractable(season, NetworkServer.active && (bool)SeasonManager.Instance);
		}
		if (season.value != Math.Max(0, SeasonManager.SavedSeason))
		{
			season.value = Math.Max(0, SeasonManager.SavedSeason);
		}
		if (smoothRotationSpeed.transform.parent.gameObject.activeSelf != Settings.SmoothRotation)
		{
			smoothRotationSpeed.transform.parent.gameObject.SetActive(Settings.SmoothRotation);
			snapRotation.transform.parent.gameObject.SetActive(!Settings.SmoothRotation);
		}
		if (randomEvents.value != Settings.RandomEvents && Settings.RandomEvents >= 0)
		{
			randomEvents.value = Settings.RandomEvents;
		}
		if (disableHUD.isOn != Settings.HideHUD)
		{
			disableHUD.isOn = Settings.HideHUD;
		}
		if (viveTouchMode.interactable != SteamVRInput.IsViveController)
		{
			SetInteractable(viveTouchMode, SteamVRInput.IsViveController);
		}
		if (ugcSorting.transform.parent.gameObject.activeSelf != PropManager.HasUGC)
		{
			ugcSorting.transform.parent.gameObject.SetActive(PropManager.HasUGC);
			ugcSorting.GetComponentsInParent<VerticalLayoutGroup>(true)[0].spacing = ((!PropManager.HasUGC) ? 10 : 0);
		}
		if (randomEvents.interactable != NetworkServer.active)
		{
			UnityEngine.UI.Selectable[] array = new UnityEngine.UI.Selectable[7]
			{
				randomEvents,
				gameSpawner,
				objectSpawner,
				hideClock,
				lightUnderDoor,
				hideBaseboard,
				PlayerVRSetup.VREnabled ? altHandPhysics : null
			};
			foreach (UnityEngine.UI.Selectable selectable in array)
			{
				if (!(selectable == null))
				{
					SetInteractable(selectable, NetworkServer.active);
					Tooltip tooltip = selectable.GetComponentInChildren<Tooltip>() ?? selectable.transform.parent.GetComponentInChildren<Tooltip>();
					if (NetworkServer.active)
					{
						tooltip.text.text = tooltip.text.text.Replace("\n\n<color=#ff5555>This can't be changed while you're\na guest in your friend's room.</color>", "");
					}
					else
					{
						tooltip.text.text = tooltip.text.text.Trim("\r\n".ToCharArray()) + "\n\n<color=#ff5555>This can't be changed while you're\na guest in your friend's room.</color>";
					}
				}
			}
		}
		if (ShouldAbortScale)
		{
			playerScale.value = PlayerVRSetup.PlayerScale / 0.8f;
			SetPlayerScale();
			if (PlayerVRSetup.VREnabled)
			{
				Settings.PlayerScale = playerScale.value;
			}
			ShouldAbortScale = false;
			lastScaleErrorTime = Time.realtimeSinceStartup;
		}
		if (lastScaleErrorTime > 0f)
		{
			if (Time.realtimeSinceStartup - lastScaleErrorTime > 6f)
			{
				lastScaleErrorTime = 0f;
			}
			else if (!playerScaleError.activeSelf)
			{
				playerScaleError.SetActive(true);
			}
		}
		else if (playerScaleError.activeSelf)
		{
			playerScaleError.SetActive(false);
		}
	}

	public static void SetInteractable(UnityEngine.UI.Selectable selectable, bool interactable)
	{
		selectable.interactable = interactable;
		InteractableUIController component = selectable.GetComponent<InteractableUIController>();
		if ((bool)component)
		{
			component.SetInteractable(interactable);
		}
	}

	private void PopulateResolutions()
	{
		resolution.ClearOptions();
		resolution.options.Add(new Dropdown.OptionData("Custom"));
		if (Screen.fullScreen)
		{
			foreach (Resolution resolution in GraphicSettingsManager.Resolutions)
			{
				this.resolution.options.Add(new Dropdown.OptionData(resolution.width + "x" + resolution.height));
			}
		}
		else
		{
			foreach (Resolution windowedResolution in GraphicSettingsManager.WindowedResolutions)
			{
				if (windowedResolution.width <= Screen.currentResolution.width && windowedResolution.height <= Screen.currentResolution.height)
				{
					this.resolution.options.Add(new Dropdown.OptionData(windowedResolution.width + "x" + windowedResolution.height));
				}
			}
		}
		this.resolution.value = -1;
		this.resolution.transform.parent.GetComponentInChildren<Text>().text = (Screen.fullScreen ? "Resolution (Fullscreen)" : "Resolution (Windowed)");
		DetectResolution();
	}

	private void DetectResolution()
	{
		previousResolution.width = Screen.width;
		previousResolution.height = Screen.height;
		int num = -1;
		bool flag = false;
		for (int i = 0; i < resolution.options.Count; i++)
		{
			if (resolution.options[i].text == Screen.width + "x" + Screen.height)
			{
				num = i;
				flag = true;
				break;
			}
		}
		if (flag)
		{
			resolution.options[0].text = "Custom";
		}
		else
		{
			num = 0;
			resolution.options[0].text = string.Format("Custom ({0}x{1})", Screen.width, Screen.height);
			resolution.captionText.text = resolution.options[0].text;
		}
		if (resolution.value != num)
		{
			ignoreResolution = true;
			resolution.value = num;
		}
	}

	private void SetRealTimeClock()
	{
		if (!realTimeClockIgnoreChange)
		{
			TimeManager.RealTime = realTimeClock.isOn;
			SetInteractable(clockTime, !realTimeClock.isOn);
		}
	}

	private void SetClockTime()
	{
		if (!TimeManager.RealTime)
		{
			TimeManager.Time = clockTime.value;
			SetClockText(TimeManager.Time);
		}
	}

	private void SetClockText(float time)
	{
		TimeSpan timeSpan = TimeSpan.FromDays(time);
		clockTimeText.text = timeSpan.Hours.ToString("00") + ":" + timeSpan.Minutes.ToString("00");
	}

	private void SetSeason()
	{
		SeasonManager.SetSeason(season.value);
	}

	private void SetGameSpawner()
	{
		Settings.StartSpawn = gameSpawner.value;
	}

	private void SetObjectSpawner()
	{
		Settings.StartSpawnObjects = objectSpawner.isOn;
	}

	private void SetRetroarchVolume()
	{
		retroarchVolume.value = (float)Mathf.RoundToInt(retroarchVolume.value * 100f / 5f) * 0.05f;
		retroarchVolumeText.text = (retroarchVolume.value * 100f).ToString("f0") + "%";
		Settings.RetroarchVolume = retroarchVolume.value;
	}

	private void SetRetroarchDirectionalAudio()
	{
		retroarchDirectionalAudio.value = (float)Mathf.RoundToInt(retroarchDirectionalAudio.value * 100f / 5f) * 0.05f;
		retroarchDirectionalAudioText.text = (retroarchDirectionalAudio.value * 100f).ToString("f0") + "%";
		Settings.RetroarchDirectionalAudio = retroarchDirectionalAudio.value;
	}

	private void SetDisableRiftAudio()
	{
		Settings.DisableRiftHeadphones = disableRiftAudio.isOn;
	}

	private void SetMenuDistance()
	{
		menuDistance.value = (float)Math.Round(menuDistance.value, 1);
		menuDistanceText.text = menuDistance.value.ToString("f1");
	}

	private void SetDelayedMenuDistance()
	{
		if (PlayerVRSetup.VREnabled)
		{
			Settings.MenuDistance = menuDistance.value;
			MainMenu.UpdateDistance();
		}
	}

	private void SetUGCSorting()
	{
		Settings.UGCSorting = ugcSorting.value;
		InventoryMenu.ReloadInventory();
	}

	private void SetHideClock()
	{
		Settings.ShowClock = !hideClock.isOn;
		ToggleObjectController.SetActive("wall_clock", !hideClock.isOn);
	}

	private void SetLightUnderDoor()
	{
		Settings.LightUnderDoor = lightUnderDoor.isOn;
		ToggleObjectController.SetActive("light_under_door", lightUnderDoor.isOn);
	}

	private void SetHideBaseboard()
	{
		Settings.HideBaseboard = hideBaseboard.isOn;
		ToggleObjectController.SetActive("baseboard", !hideBaseboard.isOn);
	}

	private void SetRandomEvents()
	{
		Settings.RandomEvents = randomEvents.value;
	}

	private void SetSMAA()
	{
		Settings.SMAA = smaa.isOn;
		GraphicSettingsManager.SetSMAA(smaa.isOn);
	}

	private void SetSSAA()
	{
		ssaa.value = (float)Math.Round(ssaa.value, 1);
		if (ssaa.value < 0.5f)
		{
			ssaa.value = 0.25f;
		}
		ssaaText.text = ssaa.value.ToString((ssaa.value >= 0.5f) ? "f1" : "f2");
	}

	private void SetDelayedSSAA()
	{
		if (!PlayerVRSetup.VREnabled && CheckEasterEggClick(Settings.SSAA == ssaa.value))
		{
			ssaa.minValue = 0.25f;
			SetInteractable(ssaa, false);
			GameManager.SecretFound();
			CoroutineManager.Instance.Invoke(() =>
			{
				SetInteractable(ssaa, true);
			}, 1.5f);
		}
		Settings.SSAA = ssaa.value;
		GraphicSettingsManager.SetSSAALevel(ssaa.value);
	}

	private void SetFullscreen()
	{
		if (Application.isEditor)
		{
			fullscreen.isOn = false;
		}
		else if (fullscreen.isOn != Screen.fullScreen)
		{
			GraphicSettingsManager.SetFullscreen(fullscreen.isOn);
		}
	}

	private void SetResolution()
	{
		if (ignoreResolution)
		{
			ignoreResolution = false;
			return;
		}
		if (resolution.value == 0)
		{
			DetectResolution();
			return;
		}
		string[] array = resolution.options[resolution.value].text.Split('x');
		int result;
		int result2;
		if (array.Length == 2 && int.TryParse(array[0], out result) && int.TryParse(array[1], out result2) && !Application.isEditor)
		{
			GraphicSettingsManager.SetResolution(result, result2);
		}
	}

	private void SetAOQuality()
	{
		Settings.AO = aoQuality.value;
		GraphicSettingsManager.SetAOQuality(aoQuality.value);
	}

	private void SetSSRQuality()
	{
		Settings.SSR = ssrQuality.value;
		GraphicSettingsManager.SetSSRQuality(ssrQuality.value);
	}

	private void SetBloom()
	{
		bloom.value = (float)Math.Round(bloom.value, 1);
		bloomText.text = bloom.value.ToString("f1");
	}

	private void SetDelayedBloom()
	{
		Settings.Bloom = bloom.value;
		GraphicSettingsManager.SetBloomIntensity(bloom.value);
	}

	private void SetScreenLightColorUpdate()
	{
		Settings.ScreenLightColorUpdate = screenLightColorUpdate.value;
	}

	private void SetScreenLightBounceQuality()
	{
		Settings.ScreenLightBounceQuality = screenLightBounceQuality.value;
	}

	private void SetScreenLightShadowQuality()
	{
		Settings.ScreenLightShadowQuality = screenLightShadowQuality.value;
	}

	private void SetCustomTextureQuality()
	{
		Settings.CustomTextureQuality = customTextureQuality.value;
	}

	private void SetDisableHUD()
	{
		Settings.HideHUD = disableHUD.isOn;
	}

	private void SetScreenScratches()
	{
		screenScratches.value = (float)Mathf.RoundToInt(screenScratches.value * 100f / 5f) * 0.05f;
		screenScratchesText.text = (screenScratches.value * 100f).ToString("f0") + "%";
		GraphicSettingsManager.SetScreenScratchesIntensity(screenScratches.value);
		Settings.ScreenScratchesIntensity = screenScratches.value;
	}

	private void SetMovementMode()
	{
		Settings.TeleportMode = movementMode.value == 0;
	}

	private void SetInstantaneousAcceleration()
	{
		Settings.InstantaneousAcceleration = instantaneousAcceleration.isOn;
	}

	private void SetRotationMode()
	{
		Settings.SmoothRotation = rotationMode.value == 1;
	}

	private void SetSnapRotationValue()
	{
		Settings.SnapRotationValue = (int)(5.0 * Math.Round(snapRotation.value / 5f));
		snapRotation.value = Settings.SnapRotationValue;
		snapRotationText.text = Settings.SnapRotationValue.ToString();
	}

	private void SetSmoothRotationSpeed()
	{
		smoothRotationSpeed.value = (float)Math.Round(smoothRotationSpeed.value, 1);
		smoothRotationSpeedText.text = smoothRotationSpeed.value.ToString("f1");
		Settings.SmoothRotationSpeed = smoothRotationSpeed.value;
	}

	private void SetInvertCameraY()
	{
		Settings.InvertCameraY = invertCameraY.isOn;
	}

	private void SetRunKeyMode()
	{
		Settings.RunKeyMode = runKeyMode.value;
	}

	private void SetRunButtonMode()
	{
		Settings.RunButtonMode = runButtonMode.value;
	}

	private void SetAltHandPhysics()
	{
		if (NetworkServer.active)
		{
			Settings.AltHandPhysics = altHandPhysics.isOn;
			HandGrabber.RefreshHandPhysicsMode();
		}
	}

	private void SetThrowInsert()
	{
		Settings.ThrowInsert = throwInsert.isOn;
	}

	private void SetPlayerScale()
	{
		playerScale.value = (float)Math.Round(playerScale.value, 1);
		playerScaleText.text = playerScale.value.ToString("f1");
		lastScaleErrorTime = 0f;
	}

	private void SetDelayedPlayerScale()
	{
		if (CheckEasterEggClick(Settings.PlayerScale == playerScale.value))
		{
			playerScale.minValue = 0.2f;
			SetInteractable(playerScale, false);
			GameManager.SecretFound();
			CoroutineManager.Instance.Invoke(() =>
			{
				SetInteractable(playerScale, true);
			}, 1.5f);
			if (!PlayerVRSetup.VREnabled)
			{
				playerScale.value = 1f;
				playerScaleText.text = "1.0";
			}
		}
		if (playerScale.interactable)
		{
			if (PlayerVRSetup.VREnabled)
			{
				Settings.PlayerScale = playerScale.value;
			}
			PlayerVRSetup.PlayerScale = playerScale.value * 0.8f;
		}
	}

	private bool CheckEasterEggClick(bool sameValue)
	{
		if (sameValue && Time.realtimeSinceStartup - lastEggClickTime <= 0.5f)
		{
			eggClickCount++;
			if (eggClickCount >= 4)
			{
				lastEggClickTime = -1f;
				eggClickCount = 0;
				return true;
			}
		}
		else
		{
			eggClickCount = 0;
		}
		lastEggClickTime = Time.realtimeSinceStartup;
		return false;
	}

	private void SetViveTouchMode()
	{
		Settings.ViveTouchMode = (ViveTouchMode)viveTouchMode.value;
	}

	private void SetStartMouseLocked()
	{
		Settings.StartMouseLocked = startMouseLocked.isOn;
	}

	private void SetGunAlignment()
	{
		float f = ((gunAlignmentDirection.value == 0) ? gunAlignment.value : (0f - gunAlignment.value));
		gunAlignmentText.text = Mathf.Abs(f).ToString("f1");
		Settings.GunAlignment = f;
		LightgunController.ForceShowHandsTime = Time.realtimeSinceStartup;
	}

	private void SetGunGripTrigger()
	{
		Settings.GunGripTrigger = gunGripTrigger.value;
	}

	private void SetGunGripAction()
	{
		Settings.GunGripAction = gunGripAction.value;
	}

	private void SetGunPointUp()
	{
		Settings.GunPointUp = gunPointUp.value;
	}

	private void SetGunPointDown()
	{
		Settings.GunPointDown = gunPointDown.value;
	}

	private void SetGunVibration()
	{
		Settings.GunVibration = gunVibration.isOn;
	}

	private void SetGunTwoHanded()
	{
		Settings.GunOneHanded = !gunTwoHanded.isOn;
	}

	private void SetGunRecoil()
	{
		Settings.GunRecoil = (int)gunRecoil.value;
		gunRecoilText.text = Settings.GunRecoil.ToString();
	}
}
