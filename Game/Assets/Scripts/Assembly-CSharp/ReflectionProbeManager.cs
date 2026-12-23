using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Rendering;

public class ReflectionProbeManager : MonoBehaviour
{
	private static ReflectionProbeManager Instance;

	private static bool shouldRenderProbe = false;

	private static float triggerTime = -1f;

	private static WaitForSeconds wait = new WaitForSeconds(0.5f);

	private List<ReflectionProbe> probes = new List<ReflectionProbe>();

	private List<ReflectionProbe> outdoorsProbes = new List<ReflectionProbe>();

	public static int ProbesCount
	{
		get
		{
			ReflectionProbeManager instance = Instance;
			if ((object)instance == null)
			{
				return 0;
			}
			return instance.probes.Count;
		}
	}

	private void Awake()
	{
		if (!GameManager.isHeadless)
		{
			Instance = this;
		}
	}

	public static void InitProbes()
	{
		if (!Instance)
		{
			return;
		}
		ReflectionProbe[] array = UnityEngine.Object.FindObjectsOfType<ReflectionProbe>();
		foreach (ReflectionProbe reflectionProbe in array)
		{
			if (reflectionProbe.name.ContainsIgnoreCase("[Main]"))
			{
				AddLevelProbe(reflectionProbe);
			}
			else if (reflectionProbe.name.ContainsIgnoreCase("[Fallback]") && LevelManager.TempCustomLevel.hashes.Count > 0)
			{
				reflectionProbe.enabled = true;
				AddLevelProbe(reflectionProbe);
			}
			else if (reflectionProbe.name.ContainsIgnoreCase("[Outdoors]"))
			{
				reflectionProbe.intensity = 0f;
				Instance.outdoorsProbes.Add(reflectionProbe);
			}
		}
		ReflectionProbe reflectionProbe2 = Instance.probes.Find((ReflectionProbe p) => p.name.ContainsIgnoreCase("[Main]"));
		if ((bool)reflectionProbe2)
		{
			if (Settings.RealTimeReflections > 0)
			{
				reflectionProbe2.refreshMode = ReflectionProbeRefreshMode.EveryFrame;
				reflectionProbe2.resolution = 128;
			}
			if (Settings.RealTimeReflections == 1)
			{
				reflectionProbe2.timeSlicingMode = ReflectionProbeTimeSlicingMode.IndividualFaces;
			}
			if (Settings.RealTimeReflections == 2)
			{
				reflectionProbe2.timeSlicingMode = ReflectionProbeTimeSlicingMode.AllFacesAtOnce;
			}
			if (Settings.RealTimeReflections == 3)
			{
				reflectionProbe2.timeSlicingMode = ReflectionProbeTimeSlicingMode.NoTimeSlicing;
			}
		}
		ForceReflectionUpdate();
	}

	public static void AddLevelProbe(ReflectionProbe probe)
	{
		ReflectionProbeManager instance = Instance;
		if ((object)instance != null)
		{
			instance.probes.Add(probe);
		}
		RenderProbeDelayed(false, 0.3f);
	}

	private void Update()
	{
		if (!Instance || Settings.RealTimeReflections > 0)
		{
			return;
		}
		if (triggerTime > 0f && Time.time >= triggerTime)
		{
			triggerTime = -1f;
			shouldRenderProbe = true;
		}
		if (GameSystem.ControlledSystem == null && Input.GetKeyDown(KeyCode.Alpha2))
		{
			shouldRenderProbe = true;
		}
		if (!shouldRenderProbe)
		{
			return;
		}
		shouldRenderProbe = false;
		ReflectionProbeManager instance = Instance;
		foreach (ReflectionProbe item in ((object)instance != null) ? instance.probes : null)
		{
			if ((object)item != null && item.isActiveAndEnabled)
			{
				item.RenderProbe();
			}
		}
	}

	public static void ForceReflectionUpdate()
	{
		ReflectionProbeManager instance = Instance;
		if ((object)instance != null)
		{
			instance.StopAllCoroutines();
		}
		ReflectionProbeManager instance2 = Instance;
		if ((object)instance2 != null)
		{
			instance2.StartCoroutine(ForceReflectionUpdateCoroutine());
		}
	}

	private static IEnumerator ForceReflectionUpdateCoroutine()
	{
		for (int i = 0; i < 6; i++)
		{
			yield return wait;
			RenderProbeDelayed(true, 0f);
			if (DynamicGI.isConverged)
			{
				break;
			}
		}
	}

	public static void RenderProbeDelayed(bool immediate = false, float delay = 0.1f)
	{
		if (!Instance)
		{
			return;
		}
		if (immediate)
		{
			shouldRenderProbe = true;
		}
		if (delay > 0f)
		{
			if (triggerTime > -1f)
			{
				shouldRenderProbe = true;
			}
			triggerTime = Mathf.Max(Time.time + delay, triggerTime);
		}
	}

	public static void SetOutdoorsProbesIntensity(float intensity)
	{
		ReflectionProbeManager instance = Instance;
		foreach (ReflectionProbe item in ((object)instance != null) ? instance.outdoorsProbes : null)
		{
			if ((bool)item)
			{
				item.intensity = intensity;
			}
		}
	}

	private void PlayerCameraPreCull(Camera camera)
	{
		if (camera.cameraType == CameraType.Reflection)
		{
			ScreenController.DisableLights();
			LightEmitter.SaveAndDisableLights();
		}
		else if (camera == PlayerVRSetup.PlayerCameraRenderer)
		{
			ScreenController.RestoreLights();
			LightEmitter.RestoreLights();
		}
	}

	public void OnEnable()
	{
		if ((bool)Instance && Settings.RealTimeReflections == 0)
		{
			Camera.onPreCull = (Camera.CameraCallback)Delegate.Combine(Camera.onPreCull, new Camera.CameraCallback(PlayerCameraPreCull));
		}
	}

	public void OnDisable()
	{
		if ((bool)Instance && Settings.RealTimeReflections == 0)
		{
			Camera.onPreCull = (Camera.CameraCallback)Delegate.Remove(Camera.onPreCull, new Camera.CameraCallback(PlayerCameraPreCull));
		}
	}
}
