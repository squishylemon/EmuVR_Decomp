using System;
using System.Collections;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Text;
using EmuVR.InputManager;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;
using UnityEngine.Rendering;

[SelectionBase]
public class ScreenController : NetworkBehaviour, ISwitchable
{
	private enum TvState
	{
		TurningOn = 0,
		TurningOff = 1
	}

	public static List<ScreenController> screenControllers;

	public static bool lightSaved;

	private static float[] noPan;

	private static Material mainScreenMaterial;

	private static Texture2D noiseTexture;

	private static Texture2D darkGrayTexture;

	private static TVCurves tvCurves;

	private ScreenReceiver screenReceiver;

	private ScreenOverlayController overlayController;

	private RenderTexture[] screenRT = new RenderTexture[10];

	public GameSystem connectedGameSystem;

	[NonSerialized]
	public List<GameObject> screens = new List<GameObject>();

	[NonSerialized]
	public bool receivingTexture;

	[NonSerialized]
	public Material screenMaterial;

	[NonSerialized]
	public FilterMode filterMode;

	[NonSerialized]
	public Retroarch retroarch;

	[NonSerialized]
	public Vector2 screenStretch;

	[NonSerialized]
	public LightgunTarget lightgunTarget;

	[NonSerialized]
	[SyncVar(hook = "OnTvOnChanged")]
	public bool tvOn;

	[NonSerialized]
	[SyncVar(hook = "OnVolumeChanged")]
	public float volume = 1f;

	[SerializeField]
	private Pixel.PixelMode pixelMode = Pixel.PixelMode.TV_SlotMask;

	[SerializeField]
	private string aspectRatio = "4:3";

	[SerializeField]
	private float maxScratches = 1f;

	[SerializeField]
	private float glassThickness = 1f;

	[SerializeField]
	private bool enableBezel = true;

	[SerializeField]
	private Texture2D offTexture;

	private float tvSwitchAnimationTime = -1f;

	private Vector2 overscan;

	private Vector2 aspectRatioMultiplier = Vector2.one;

	private float screenAspectRatio = 1.3333334f;

	private float lightScale = 1f;

	private WaitForSecondsRealtime soundUpdateWait = new WaitForSecondsRealtime(0.05f);

	private WaitForSecondsRealtime lightScaleUpdateWait = new WaitForSecondsRealtime(0.16f);

	private Color offColor = Color.gray;

	private bool isNoiseTexture;

	private bool tempDisabling;

	private Texture2D Texture;

	private Transform playerHead;

	private Transform[] speakers;

	private float[] lastPan = new float[4];

	private float volumePowerMultiplier;

	private float soundMaxVolume = 1f;

	private bool _scanlines;

	private Color _lightColor = Color.black;

	private float _lightIntensity;

	private string _sharingName;

	private ScreenUV screenUV;

	private Light screenLight;

	private Light bezelLight;

	private Light ambientLight;

	private GameObject bezelMesh;

	[SerializeField]
	private GameObject powerIndicatorObject;

	[SerializeField]
	private Renderer powerEmissiveRenderer;

	[SerializeField]
	private AudioClip powerSwitchSound;

	private AudioSource audioSource;

	private bool wasPoweredOn;

	private Selectable selectable;

	private TvState tvState = TvState.TurningOff;

	public bool Switched
	{
		get
		{
			return tvOn;
		}
		set
		{
			NetworktvOn = value;
		}
	}

	public bool Scanlines
	{
		get
		{
			return _scanlines;
		}
		set
		{
			_scanlines = value;
			Material material = screenMaterial;
			if ((object)material != null)
			{
				material.SetKeywordEnabled("SCANLINE_MODE", _scanlines);
			}
		}
	}

	public Color LightColor
	{
		get
		{
			return _lightColor;
		}
		set
		{
			_lightColor = value;
			if ((bool)screenLight)
			{
				screenLight.color = value;
			}
			if ((bool)bezelLight)
			{
				bezelLight.color = value;
			}
			if ((bool)ambientLight)
			{
				ambientLight.color = value;
			}
		}
	}

	public float LightIntensity
	{
		get
		{
			return _lightIntensity;
		}
		set
		{
			_lightIntensity = value;
			if ((bool)screenLight)
			{
				screenLight.intensity = value * lightScale;
			}
			if ((bool)bezelLight)
			{
				bezelLight.intensity = value * 3f;
			}
			if ((bool)ambientLight)
			{
				ambientLight.intensity = value * lightScale * 0.1f;
			}
		}
	}

	public bool IsRenderingLight
	{
		get
		{
			if (receivingTexture && tvOn && screenReceiver != null)
			{
				return screenReceiver.receiving;
			}
			return false;
		}
	}

	public bool HasScreen
	{
		get
		{
			return screens.Count > 0;
		}
	}

	public string SharingName
	{
		get
		{
			return _sharingName;
		}
		set
		{
			_sharingName = value;
			if ((bool)screenReceiver)
			{
				screenReceiver.SharingName = value;
			}
			ResetPanning();
		}
	}

	public bool IsRenderingNoise
	{
		get
		{
			if (isNoiseTexture)
			{
				return !receivingTexture;
			}
			return false;
		}
	}

	public bool NetworktvOn
	{
		get
		{
			return tvOn;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref tvOn))
			{
				bool wasOn = tvOn;
				SetSyncVar(value, ref tvOn, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnTvOnChanged(wasOn, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	public float Networkvolume
	{
		get
		{
			return volume;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref volume))
			{
				float oldVolume = volume;
				SetSyncVar(value, ref volume, 2uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(2uL))
				{
					setSyncVarHookGuard(2uL, true);
					OnVolumeChanged(oldVolume, value);
					setSyncVarHookGuard(2uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		if (!tvCurves)
		{
			tvCurves = Resources.Load<TVCurves>("Curves/TVCurves");
		}
		SetupScreenMaterial();
	}

	public void SetupScreenMaterial()
	{
		List<MeshRenderer> list = new List<MeshRenderer>();
		MeshRenderer[] componentsInChildren = GetComponentsInChildren<MeshRenderer>();
		foreach (MeshRenderer meshRenderer in componentsInChildren)
		{
			if (meshRenderer.name.StartsWithIgnoreCase("screen_mesh"))
			{
				MeshFilter component = meshRenderer.GetComponent<MeshFilter>();
				if ((object)component != null)
				{
					Mesh sharedMesh = component.sharedMesh;
					if ((((object)sharedMesh != null) ? new bool?(sharedMesh.isReadable) : ((bool?)null)) == true)
					{
						screens.Add(meshRenderer.gameObject);
						list.Add(meshRenderer);
					}
				}
			}
			if (!bezelMesh && meshRenderer.name.EqualsIgnoreCase("bezel_mesh"))
			{
				bezelMesh = meshRenderer.gameObject;
			}
		}
		if (list.Count <= 0)
		{
			return;
		}
		if (!mainScreenMaterial)
		{
			mainScreenMaterial = Resources.Load<Material>("Materials/Screen");
		}
		screenMaterial = new Material(mainScreenMaterial);
		foreach (MeshRenderer item in list)
		{
			item.sharedMaterial = screenMaterial;
		}
		overscan = (enableBezel ? new Vector2(1.02f, 1.02f) : new Vector2(1.005f, 1.005f));
		screenMaterial.SetFloat("_ScreenSmoothness", 1f - Mathf.Clamp(maxScratches, 0.1f, 1f));
		screenMaterial.SetFloat("_GlassThickness", Mathf.Clamp(glassThickness, 0f, 10f));
		screenMaterial.SetKeywordEnabled("BEZEL_MODE", enableBezel);
	}

	public override void OnStartClient()
	{
		if (HasScreen)
		{
			for (int num = screens.Count - 1; num >= 0; num--)
			{
				screenUV = screens[num].AddComponent<ScreenUV>();
				lightgunTarget = screens[num].AddComponent<LightgunTarget>();
				lightgunTarget.screenController = this;
			}
			overlayController = base.gameObject.AddComponent<ScreenOverlayController>();
			overlayController.Init(screenMaterial);
			CreateScreenLights();
			Pixel.SetupMaterial(screenMaterial, pixelMode);
			filterMode = ((!screenMaterial.IsKeywordEnabled("LCD_MODE")) ? FilterMode.Trilinear : FilterMode.Point);
			if (!offTexture)
			{
				if (filterMode == FilterMode.Point)
				{
					if (!darkGrayTexture)
					{
						darkGrayTexture = Resources.Load<Texture2D>("Textures/dark_gray");
					}
					offTexture = darkGrayTexture;
				}
				else
				{
					if (!noiseTexture)
					{
						noiseTexture = Resources.Load<Texture2D>("Textures/tv_noise");
					}
					offTexture = noiseTexture;
					offColor = Color.gray;
					isNoiseTexture = true;
				}
			}
			if (!isNoiseTexture && offTexture.isReadable)
			{
				offColor = offTexture.GetPixels32(offTexture.mipmapCount - 1)[0];
			}
			screenReceiver = base.gameObject.AddComponent<ScreenReceiver>();
			screenReceiver.screenController = this;
			screenReceiver.SharingName = SharingName;
			screenReceiver.Texture = offTexture;
			if (!GameManager.isHeadless)
			{
				StartCoroutine(UpdateLightScale());
			}
		}
		playerHead = PlayerVRSetup.PlayerCamera.transform;
		soundMaxVolume = (PlayerVRSetup.VREnabled ? 0.2f : soundMaxVolume);
		speakers = new Transform[2];
		Transform transform = (HasScreen ? screens[0].transform : base.transform);
		speakers[0] = transform.Find("left_speaker") ?? transform;
		speakers[1] = transform.Find("right_speaker") ?? transform;
		if (!GameManager.isHeadless)
		{
			StartCoroutine(UpdateSoundPosition());
		}
		selectable = GetComponentInChildren<Selectable>();
		screenStretch = Vector2.one;
		if (!string.IsNullOrWhiteSpace(aspectRatio))
		{
			string[] array = aspectRatio.Split(':');
			int result;
			int result2;
			if (array.Length == 2 && int.TryParse(array[0], out result) && int.TryParse(array[1], out result2) && result > 0 && result2 > 0)
			{
				screenAspectRatio = (float)result / (float)result2;
			}
			else
			{
				screenAspectRatio = Settings.ParseFloat(aspectRatio, 1.3333334f, 0.1f, 10f);
			}
		}
		if ((bool)powerSwitchSound)
		{
			audioSource = GetComponent<AudioSource>();
			if (audioSource == null)
			{
				audioSource = base.gameObject.AddComponent<AudioSource>();
			}
		}
		SetPowerLight(false);
		tvSwitchAnimationTime = 0.9999f;
		if (base.isClientOnly && tvOn)
		{
			OnTvOnChanged(true, true);
		}
	}

	private void OnEnable()
	{
		if (!screenControllers.Contains(this))
		{
			screenControllers.Add(this);
		}
	}

	private void OnDisable()
	{
		if (screenControllers.Contains(this))
		{
			screenControllers.Remove(this);
		}
	}

	private void Update()
	{
		if (tvSwitchAnimationTime < 0f)
		{
			return;
		}
		if (GameSystem.ControlledSystem == null && (SelectableManager.SelectedObject == base.gameObject || ObjectGrabber.carriedObject == base.gameObject))
		{
			if (PlayerController.ToggleTVPressed && tvSwitchAnimationTime >= 1f)
			{
				TVToggle(!tvOn);
			}
			if (tvOn && !InputManager.GetButton(Button.UberModifier))
			{
				if (InputManager.GetButton(Button.VolumeUp))
				{
					CmdChangeVolume(0.01f);
				}
				else if (InputManager.GetButton(Button.VolumeDown))
				{
					CmdChangeVolume(-0.01f);
				}
			}
		}
		if (tvSwitchAnimationTime < 1f)
		{
			UpdateTVSwitchAnimation();
		}
		if (!receivingTexture && (tvOn || tvSwitchAnimationTime < 1f))
		{
			if (isNoiseTexture)
			{
				Vector4 vector = new Vector2(UnityEngine.Random.Range(0f, 1f), UnityEngine.Random.Range(0f, 1f));
				Material material = screenMaterial;
				if ((object)material != null)
				{
					material.SetTextureOffset("_EmissionMap", vector);
				}
			}
			LightColor = offColor;
		}
		if (tvOn != wasPoweredOn)
		{
			SetPowerLight(tvOn);
		}
		wasPoweredOn = tvOn;
	}

	public void TVToggle(bool turnOn)
	{
		if (!connectedGameSystem || !connectedGameSystem.IsUsingEmbeddedScreen || connectedGameSystem.SystemState.IsOn == turnOn)
		{
			CmdSetTVOn(turnOn);
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdSetTVOn(bool turnOn)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteBoolean(turnOn);
		SendCommandInternal(typeof(ScreenController), "CmdSetTVOn", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnTvOnChanged(bool wasOn, bool turnOn)
	{
		tvSwitchAnimationTime = ((LevelManager.JustLoadedLevel || filterMode == FilterMode.Point) ? 0.9999f : 0f);
		tvState = ((!turnOn) ? TvState.TurningOff : TvState.TurningOn);
		if (turnOn)
		{
			Material material = screenMaterial;
			if ((object)material != null)
			{
				material.SetColor("_EmissionColor", ((double)tvSwitchAnimationTime > 0.5) ? Color.white : Color.black);
			}
		}
		if (!LevelManager.JustLoadedLevel)
		{
			PlayButtonSoundLocal();
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdChangeVolume(float delta)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteSingle(delta);
		SendCommandInternal(typeof(ScreenController), "CmdChangeVolume", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private void OnVolumeChanged(float oldVolume, float newVolume)
	{
		if (!LevelManager.JustLoadedLevel)
		{
			ScreenOverlayController screenOverlayController = overlayController;
			if ((object)screenOverlayController != null)
			{
				screenOverlayController.SetVolume(volume + 0.001f);
			}
		}
	}

	[Command(ignoreAuthority = true)]
	public void CmdPlayButtonSound()
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		SendCommandInternal(typeof(ScreenController), "CmdPlayButtonSound", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcPlayButtonSound()
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		SendRPCInternal(typeof(ScreenController), "RpcPlayButtonSound", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	public void PlayButtonSoundLocal()
	{
		if ((bool)powerSwitchSound)
		{
			AudioSource obj = audioSource;
			if ((object)obj != null)
			{
				obj.PlayOneShot(powerSwitchSound);
			}
		}
	}

	public void OnGestureMessage(FingerGestureMessage message)
	{
		if (message.Validate(GestureActionType.PowerOn))
		{
			TVToggle(message.forward);
		}
		else if (message.Validate(GestureActionType.PowerOff))
		{
			TVToggle(false);
		}
		else if (message.Validate(GestureActionType.TogglePower))
		{
			TVToggle(!tvOn);
		}
		else if (message.Validate(GestureActionType.VolumeUp))
		{
			CmdChangeVolume(message.forward ? 0.2f : (-0.2f));
			CmdPlayButtonSound();
		}
		else if (message.Validate(GestureActionType.VolumeDown))
		{
			CmdChangeVolume(-0.2f);
			CmdPlayButtonSound();
		}
	}

	private void UpdateTVSwitchAnimation()
	{
		if (tvState == TvState.TurningOn)
		{
			tvSwitchAnimationTime += Time.deltaTime / 0.55f;
			if (tvSwitchAnimationTime >= 1f)
			{
				tvSwitchAnimationTime = 1f;
				tvState = TvState.TurningOff;
			}
			screenStretch.x = tvCurves.turnOnX.Evaluate(tvSwitchAnimationTime) * 100f * overscan.x * aspectRatioMultiplier.x;
			screenStretch.y = tvCurves.turnOnY.Evaluate(tvSwitchAnimationTime) * 100f * overscan.y * aspectRatioMultiplier.y;
			Material material = screenMaterial;
			if ((object)material != null)
			{
				material.SetVector("_ScreenStretch", screenStretch);
			}
			Material material2 = screenMaterial;
			if ((object)material2 != null)
			{
				material2.SetColor("_EmissionColor", Color.white * tvCurves.turnOnBrightness.Evaluate(tvSwitchAnimationTime));
			}
			LightIntensity = tvCurves.turnOnLight.Evaluate(tvSwitchAnimationTime);
			volumePowerMultiplier = tvCurves.turnOnLight.Evaluate(tvSwitchAnimationTime);
		}
		else
		{
			if (tvState != TvState.TurningOff)
			{
				return;
			}
			tvSwitchAnimationTime += Time.deltaTime / 0.55f;
			if (tvSwitchAnimationTime >= 1f)
			{
				tvSwitchAnimationTime = 1f;
				tvState = TvState.TurningOff;
				Material material3 = screenMaterial;
				if ((object)material3 != null)
				{
					material3.SetColor("_EmissionColor", Color.black);
				}
			}
			screenStretch.x = tvCurves.turnOffX.Evaluate(tvSwitchAnimationTime) * 100f * overscan.x * aspectRatioMultiplier.x;
			screenStretch.y = tvCurves.turnOffY.Evaluate(tvSwitchAnimationTime) * 100f * overscan.y * aspectRatioMultiplier.y;
			Material material4 = screenMaterial;
			if ((object)material4 != null)
			{
				material4.SetVector("_ScreenStretch", screenStretch);
			}
			LightIntensity = tvCurves.turnOffLight.Evaluate(tvSwitchAnimationTime);
			volumePowerMultiplier = tvCurves.turnOffLight.Evaluate(tvSwitchAnimationTime);
		}
	}

	public void OnTextureShareStart()
	{
		if (!screenReceiver)
		{
			return;
		}
		tempDisabling = false;
		receivingTexture = true;
		Material material = screenMaterial;
		if ((object)material != null)
		{
			material.SetTextureOffset("_EmissionMap", Vector2.zero);
		}
		int scanlines;
		if (filterMode != FilterMode.Point)
		{
			GameSystem gameSystem = connectedGameSystem;
			if ((object)gameSystem == null)
			{
				scanlines = 0;
			}
			else
			{
				Game game = gameSystem.Game;
				scanlines = ((((game != null) ? new bool?(game.scanlines) : ((bool?)null)) == true) ? 1 : 0);
			}
		}
		else
		{
			scanlines = 0;
		}
		Scanlines = (byte)scanlines != 0;
		if (filterMode == FilterMode.Point)
		{
			Material material2 = screenMaterial;
			if ((object)material2 != null)
			{
				material2.EnableKeyword("SUBPIXEL_MODE");
			}
		}
	}

	public void OnTextureShareChange(Texture2D texture)
	{
		Texture = texture;
		float num = (float)Texture.width / (float)Texture.height;
		float num2 = 1f;
		GameSystem gameSystem = connectedGameSystem;
		float num3 = (((((object)gameSystem != null) ? gameSystem.Game : null) != null) ? connectedGameSystem.Game.aspect : (-1f));
		if (num3 >= 0f)
		{
			num2 = ((num3 != 0f) ? (Mathf.Clamp(num3, 0.2f, 10f) / screenAspectRatio) : (num / screenAspectRatio));
		}
		else if (Mathf.Abs(num - screenAspectRatio) > 0.1f)
		{
			if (num >= 1.5f)
			{
				GameSystem gameSystem2 = connectedGameSystem;
				object obj;
				if ((object)gameSystem2 == null)
				{
					obj = null;
				}
				else
				{
					Game game = gameSystem2.Game;
					obj = ((game != null) ? game.core : null);
				}
				if ((string)obj == "ffmpeg_libretro")
				{
					goto IL_00eb;
				}
			}
			if (screenAspectRatio >= 1.5f || screenAspectRatio < 0.9f)
			{
				goto IL_00eb;
			}
		}
		goto IL_00f4;
		IL_00f4:
		aspectRatioMultiplier.x = ((num2 < 1f) ? (1f / num2) : 1f);
		aspectRatioMultiplier.y = ((num2 < 1f) ? 1f : num2);
		if (num3 < 0f && num3 != -1f)
		{
			num2 = 1f / (num3 * -1f);
			aspectRatioMultiplier.x *= num2;
			aspectRatioMultiplier.y *= num2;
		}
		if (tvSwitchAnimationTime >= 0.9f)
		{
			screenStretch.x = overscan.x * aspectRatioMultiplier.x;
			screenStretch.y = overscan.y * aspectRatioMultiplier.y;
			Material material = screenMaterial;
			if ((object)material != null)
			{
				material.SetVector("_ScreenStretch", screenStretch);
			}
		}
		ResetPanning();
		return;
		IL_00eb:
		num2 = num / screenAspectRatio;
		goto IL_00f4;
	}

	public void OnTextureShareStop()
	{
		tempDisabling = true;
		StopCoroutine("DelayedEnableOffTexture");
		StartCoroutine("DelayedEnableOffTexture");
	}

	private IEnumerator DelayedEnableOffTexture()
	{
		yield return null;
		for (int i = 0; i < 30; i++)
		{
			if (retroarch == null || !retroarch.isRunning)
			{
				EnableOffTexture();
				yield break;
			}
			yield return null;
		}
		yield return new WaitForSeconds(1.5f);
		if (tempDisabling)
		{
			EnableOffTexture();
		}
	}

	public void EnableOffTexture()
	{
		StopCoroutine("DelayedEnableOffTexture");
		receivingTexture = false;
		tempDisabling = false;
		if ((bool)screenReceiver)
		{
			screenReceiver.Texture = offTexture;
			screenReceiver.ResetReceiver();
			Scanlines = false;
			if (filterMode == FilterMode.Point)
			{
				Material material = screenMaterial;
				if ((object)material != null)
				{
					material.DisableKeyword("SUBPIXEL_MODE");
				}
			}
			aspectRatioMultiplier = Vector2.one;
			if (tvSwitchAnimationTime >= 0.9f)
			{
				screenStretch.x = overscan.x * aspectRatioMultiplier.x;
				screenStretch.y = overscan.y * aspectRatioMultiplier.y;
				Material material2 = screenMaterial;
				if ((object)material2 != null)
				{
					material2.SetVector("_ScreenStretch", screenStretch);
				}
			}
		}
		if ((bool)retroarch && base.isServer)
		{
			retroarch.Close();
		}
		GameSystem gameSystem = connectedGameSystem;
		if ((object)gameSystem != null)
		{
			gameSystem.OnLostRetroarch();
		}
	}

	public RenderTexture GetBlitTexture()
	{
		int num = 0;
		screenRT[num] = RenderTexture.GetTemporary(Texture.width / 2, Texture.height / 2, 0, RenderTextureFormat.ARGB32);
		while (num < screenRT.Length && screenRT[num].width > 20)
		{
			num++;
			screenRT[num] = RenderTexture.GetTemporary(screenRT[num - 1].width / 2, screenRT[num - 1].height / 2, 0, RenderTextureFormat.ARGB32);
		}
		Graphics.Blit(Texture, screenRT[0]);
		for (int i = 0; i < num; i++)
		{
			Graphics.Blit(screenRT[i], screenRT[i + 1]);
			RenderTexture.ReleaseTemporary(screenRT[i]);
		}
		return screenRT[num];
	}

	private void DisableLight()
	{
		if ((bool)screenMaterial)
		{
			screenMaterial.SetColor("_EmissionColor", Color.black);
			LightIntensity = 0f;
		}
	}

	private void RestoreLight()
	{
		if (tvOn && (bool)screenMaterial)
		{
			screenMaterial.SetColor("_EmissionColor", Color.white * tvCurves.turnOnBrightness.Evaluate(tvSwitchAnimationTime));
			LightIntensity = tvCurves.turnOnLight.Evaluate(tvSwitchAnimationTime);
		}
	}

	public static void DisableLights()
	{
		if (lightSaved)
		{
			return;
		}
		foreach (ScreenController screenController in screenControllers)
		{
			screenController.DisableLight();
		}
		lightSaved = true;
	}

	public static void RestoreLights()
	{
		if (!lightSaved)
		{
			return;
		}
		foreach (ScreenController screenController in screenControllers)
		{
			screenController.RestoreLight();
		}
		lightSaved = false;
	}

	public static void RefreshLightsQuality()
	{
		foreach (ScreenController screenController in screenControllers)
		{
			screenController.RefreshLightQuality();
		}
	}

	public void SetPowerLight(bool enabled)
	{
		if (powerIndicatorObject != null)
		{
			powerIndicatorObject.SetActive(enabled);
		}
		if (powerEmissiveRenderer != null)
		{
			MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
			powerEmissiveRenderer.GetPropertyBlock(materialPropertyBlock);
			materialPropertyBlock.SetColor("_EmissionColor", enabled ? Color.white : Color.black);
			powerEmissiveRenderer.SetPropertyBlock(materialPropertyBlock);
		}
	}

	private IEnumerator UpdateSoundPosition()
	{
		float[] pan = new float[4];
		float[] gain = new float[2];
		float[] distance = new float[2];
		Vector3[] heading = new Vector3[2];
		Vector3[] direction = new Vector3[2];
		StringBuilder panning = new StringBuilder(50);
		while (true)
		{
			yield return soundUpdateWait;
			if (retroarch == null || !retroarch.isRunning)
			{
				continue;
			}
			pan[0] = (pan[1] = (pan[2] = (pan[3] = 0f)));
			bool flag = false;
			if (volume > 0f && volumePowerMultiplier > 0f && soundMaxVolume > 0f && Settings.RetroarchVolume > 0f && VoiceManager.DuckingMultiplier > 0f)
			{
				float num = 0.5f * volumePowerMultiplier * soundMaxVolume * (volume * volume * volume) * (Settings.RetroarchVolume * Settings.RetroarchVolume) * VoiceManager.DuckingMultiplier;
				for (int i = 0; i < 2; i++)
				{
					heading[i] = speakers[i].position - playerHead.position;
					distance[i] = heading[i].magnitude;
					direction[i] = playerHead.InverseTransformDirection(heading[i] / distance[i]);
					gain[i] = Mathf.Clamp01(1f / Mathf.Pow(distance[i], 1.5f));
				}
				pan[0] = (1f - direction[0].x) * gain[0];
				pan[1] = (1f - direction[1].x) * gain[1];
				pan[2] = (1f + direction[0].x) * gain[0];
				pan[3] = (1f + direction[1].x) * gain[1];
				for (int j = 0; j < 4; j++)
				{
					pan[j] = Mathf.Lerp(noPan[j], pan[j], Settings.RetroarchDirectionalAudio) * num;
				}
				flag = true;
			}
			if ((pan[0] != lastPan[0] || pan[1] != lastPan[1] || pan[2] != lastPan[2] || pan[3] != lastPan[3]) && (!flag || IsRenderingLight || (!HasScreen && retroarch.isRunning)))
			{
				panning.Clear();
				panning.Append("VRCMD PAN");
				for (int k = 0; k < 4; k++)
				{
					panning.Append(' ').Concat(pan[k], 5u);
					lastPan[k] = pan[k];
				}
				retroarch.SendCommand(panning.ToCharArray());
			}
		}
	}

	public void ResetPanning()
	{
		lastPan[0] = -1f;
	}

	private IEnumerator UpdateLightScale()
	{
		Vector3 prevScale = Vector3.zero;
		Renderer screenRenderer = screens[0].GetComponent<Renderer>();
		while (true)
		{
			if (base.transform.hasChanged && prevScale != base.transform.lossyScale)
			{
				base.transform.hasChanged = false;
				prevScale = base.transform.lossyScale;
				lightScale = Utils.Remap(screenRenderer.bounds.size.magnitude, 0.18f, 0.4f, 0.1f, 1f);
				LightIntensity = LightIntensity;
			}
			yield return lightScaleUpdateWait;
		}
	}

	private void CreateScreenLights()
	{
		Transform transform = UnityEngine.Object.Instantiate(Resources.Load<GameObject>("Prefabs/screen_light"), screens[0].transform).transform;
		transform.localPosition = screenUV.data.screenCenter;
		transform.localRotation = Quaternion.LookRotation(screenUV.data.screenForward, screenUV.data.screenUp);
		Light[] componentsInChildren = transform.gameObject.GetComponentsInChildren<Light>();
		screenLight = componentsInChildren[0];
		ambientLight = componentsInChildren[1];
		BezelLight bezelLight = GetComponentInChildren<BezelLight>();
		if ((bool)bezelMesh || (bool)bezelLight)
		{
			if (!bezelLight)
			{
				bezelLight = UnityEngine.Object.Instantiate(Resources.Load<GameObject>("Prefabs/bezel_light"), screens[0].transform).GetComponent<BezelLight>();
			}
			if ((bool)bezelMesh)
			{
				bezelLight.Align(bezelMesh, transform);
				bezelMesh.gameObject.layer = LayerDatabase.Instance.Bezel;
			}
			this.bezelLight = bezelLight.light;
		}
		RefreshLightQuality();
	}

	private void RefreshLightQuality()
	{
		switch (Settings.ScreenLightBounceQuality)
		{
		case 0:
			screenLight.bounceIntensity = 0f;
			ambientLight.enabled = false;
			break;
		case 1:
			screenLight.bounceIntensity = 0f;
			ambientLight.enabled = true;
			break;
		case 2:
			screenLight.bounceIntensity = 1f;
			ambientLight.enabled = false;
			break;
		}
		switch (Settings.ScreenLightShadowQuality)
		{
		case 0:
			screenLight.shadows = LightShadows.None;
			break;
		case 1:
			screenLight.shadows = LightShadows.Soft;
			screenLight.shadowResolution = LightShadowResolution.Low;
			break;
		case 2:
			screenLight.shadows = LightShadows.Soft;
			screenLight.shadowResolution = LightShadowResolution.Medium;
			break;
		case 3:
			screenLight.shadows = LightShadows.Soft;
			screenLight.shadowResolution = LightShadowResolution.High;
			break;
		case 4:
			screenLight.shadows = LightShadows.Soft;
			screenLight.shadowResolution = LightShadowResolution.VeryHigh;
			break;
		}
	}

	private void OnDestroy()
	{
		if (retroarch != null && retroarch.isRunning)
		{
			retroarch.Close();
		}
		GameSystem gameSystem = connectedGameSystem;
		if ((object)gameSystem != null)
		{
			gameSystem.EmptyControlledSystem();
		}
	}

	static ScreenController()
	{
		screenControllers = new List<ScreenController>();
		lightSaved = false;
		noPan = new float[4] { 1.2f, 0f, 0f, 1.2f };
		RemoteCallHelper.RegisterCommandDelegate(typeof(ScreenController), "CmdSetTVOn", InvokeCmdCmdSetTVOn, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(ScreenController), "CmdChangeVolume", InvokeCmdCmdChangeVolume, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(ScreenController), "CmdPlayButtonSound", InvokeCmdCmdPlayButtonSound, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(ScreenController), "RpcPlayButtonSound", InvokeRpcRpcPlayButtonSound);
	}

	private void MirrorProcessed()
	{
	}

	public void CallCmdSetTVOn(bool turnOn)
	{
		NetworktvOn = turnOn;
	}

	protected static void InvokeCmdCmdSetTVOn(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdSetTVOn called on client.");
		}
		else
		{
			((ScreenController)obj).CallCmdSetTVOn(reader.ReadBoolean());
		}
	}

	private void CallCmdChangeVolume(float delta)
	{
		Networkvolume = Mathf.Clamp(volume + delta, 0f, 2f);
	}

	protected static void InvokeCmdCmdChangeVolume(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdChangeVolume called on client.");
		}
		else
		{
			((ScreenController)obj).CallCmdChangeVolume(reader.ReadSingle());
		}
	}

	public void CallCmdPlayButtonSound()
	{
		RpcPlayButtonSound();
	}

	protected static void InvokeCmdCmdPlayButtonSound(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdPlayButtonSound called on client.");
		}
		else
		{
			((ScreenController)obj).CallCmdPlayButtonSound();
		}
	}

	private void CallRpcPlayButtonSound()
	{
		PlayButtonSoundLocal();
	}

	protected static void InvokeRpcRpcPlayButtonSound(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcPlayButtonSound called on server.");
		}
		else
		{
			((ScreenController)obj).CallRpcPlayButtonSound();
		}
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WriteBoolean(tvOn);
			writer.WriteSingle(volume);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WriteBoolean(tvOn);
			result = true;
		}
		if ((base.syncVarDirtyBits & 2L) != 0L)
		{
			writer.WriteSingle(volume);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			bool flag = tvOn;
			NetworktvOn = reader.ReadBoolean();
			if (!SyncVarEqual(flag, ref tvOn))
			{
				OnTvOnChanged(flag, tvOn);
			}
			float num = volume;
			Networkvolume = reader.ReadSingle();
			if (!SyncVarEqual(num, ref volume))
			{
				OnVolumeChanged(num, volume);
			}
			return;
		}
		long num2 = (long)reader.ReadPackedUInt64();
		if ((num2 & 1L) != 0L)
		{
			bool flag2 = tvOn;
			NetworktvOn = reader.ReadBoolean();
			if (!SyncVarEqual(flag2, ref tvOn))
			{
				OnTvOnChanged(flag2, tvOn);
			}
		}
		if ((num2 & 2L) != 0L)
		{
			float num3 = volume;
			Networkvolume = reader.ReadSingle();
			if (!SyncVarEqual(num3, ref volume))
			{
				OnVolumeChanged(num3, volume);
			}
		}
	}
}
