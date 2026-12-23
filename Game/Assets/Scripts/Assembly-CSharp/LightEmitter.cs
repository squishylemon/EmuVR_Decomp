using System.Collections.Generic;
using Mirror;
using UnityEngine;

public class LightEmitter : NetworkBehaviour
{
	public Light light;

	public GameObject lightObject;

	private bool wasEnabled;

	private static List<LightEmitter> lightEmitters = new List<LightEmitter>();

	public static bool lightSaved = false;

	public void Awake()
	{
		if ((bool)light || (bool)lightObject)
		{
			HashSet<string> hashes = LevelManager.TempCustomLevel.hashes;
			Selectable component = base.gameObject.GetComponent<Selectable>();
			object item;
			if ((object)component == null)
			{
				item = null;
			}
			else
			{
				Prop prop = component.prop;
				item = ((prop != null) ? prop.hash : null);
			}
			if (!hashes.Contains((string)item))
			{
				lightEmitters.Add(this);
			}
		}
		SetLightEnabled(false);
	}

	private void OnDestroy()
	{
		if (lightEmitters.Contains(this))
		{
			lightEmitters.Remove(this);
		}
	}

	public void SetLightEnabled(bool enabled)
	{
		if ((bool)light)
		{
			light.enabled = enabled;
		}
		if ((bool)lightObject)
		{
			lightObject.SetActive(enabled);
		}
		if (!lightEmitters.Contains(this))
		{
			ReflectionProbeManager.RenderProbeDelayed();
		}
	}

	public bool GetLightEnabled()
	{
		if (!light || !light.enabled)
		{
			if ((bool)lightObject)
			{
				return lightObject.activeSelf;
			}
			return false;
		}
		return true;
	}

	private void SaveAndDisableLight()
	{
		wasEnabled = GetLightEnabled();
		SetLightEnabled(false);
	}

	private void RestoreLight()
	{
		SetLightEnabled(wasEnabled);
	}

	public static void SaveAndDisableLights()
	{
		if (lightSaved)
		{
			return;
		}
		foreach (LightEmitter lightEmitter in lightEmitters)
		{
			lightEmitter.SaveAndDisableLight();
		}
		lightSaved = true;
	}

	public static void RestoreLights()
	{
		if (!lightSaved)
		{
			return;
		}
		foreach (LightEmitter lightEmitter in lightEmitters)
		{
			lightEmitter.RestoreLight();
		}
		lightSaved = false;
	}

	private void MirrorProcessed()
	{
	}
}
