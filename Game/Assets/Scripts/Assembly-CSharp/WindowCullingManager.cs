using System.Collections.Generic;
using UnityEngine;

public class WindowCullingManager : MonoBehaviour
{
	public static List<GameObject> IgnoreList = new List<GameObject>();

	public List<GameObject> objects;

	public List<GameObject> replacements;

	private List<LightProbeProxyVolume> proxyVolumes = new List<LightProbeProxyVolume>();

	private List<ParticleSystem> particleSystems = new List<ParticleSystem>();

	private bool wasVisible;

	private void Start()
	{
		objects.RemoveAll((GameObject obj) => !obj.activeSelf);
		foreach (GameObject @object in objects)
		{
			proxyVolumes.AddRange(@object.GetComponentsInChildren<LightProbeProxyVolume>());
			particleSystems.AddRange(@object.GetComponentsInChildren<ParticleSystem>());
		}
		objects.RemoveAll((GameObject obj) => obj.GetComponent<ParticleSystem>() != null);
		SetVisible(WindowVisibility.IsVisible);
	}

	private void Update()
	{
		if (wasVisible != WindowVisibility.IsVisible)
		{
			SetVisible(WindowVisibility.IsVisible);
		}
	}

	public static void Refresh()
	{
		WindowCullingManager[] array = Object.FindObjectsOfType<WindowCullingManager>();
		for (int i = 0; i < array.Length; i++)
		{
			array[i].SetVisible(WindowVisibility.IsVisible);
		}
	}

	private void SetVisible(bool visible)
	{
		wasVisible = WindowVisibility.IsVisible;
		foreach (GameObject @object in objects)
		{
			bool flag = false;
			foreach (GameObject ignore in IgnoreList)
			{
				if (@object == ignore)
				{
					flag = true;
					break;
				}
			}
			if (!flag)
			{
				@object.SetActive(visible);
			}
		}
		foreach (GameObject replacement in replacements)
		{
			replacement.SetActive(!visible);
		}
		if (visible)
		{
			foreach (LightProbeProxyVolume proxyVolume in proxyVolumes)
			{
				proxyVolume.Update();
			}
		}
		foreach (ParticleSystem particleSystem in particleSystems)
		{
			if (visible)
			{
				particleSystem.Play();
			}
			else
			{
				particleSystem.Pause();
			}
			particleSystem.GetComponent<ParticleSystemRenderer>().enabled = visible;
		}
	}
}
