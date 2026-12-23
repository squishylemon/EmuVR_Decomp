using System;
using System.Collections.Generic;
using UnityEngine;

public class SeasonLoader : MonoBehaviour, ISeason
{
	[Serializable]
	public class MaterialSwitch
	{
		public Material material;

		public Texture albedo;

		[NonSerialized]
		public Texture albedoOrig;
	}

	[SerializeField]
	private GameObject prefab;

	[Space]
	[SerializeField]
	private List<GameObject> hiddenObjects;

	[SerializeField]
	private List<MaterialSwitch> materialSwitches;

	private GameObject loadedPrefab;

	private void Start()
	{
		if ((bool)prefab)
		{
			return;
		}
		foreach (MaterialSwitch materialSwitch in materialSwitches)
		{
			materialSwitch.albedoOrig = materialSwitch.material.mainTexture;
			materialSwitch.material.mainTexture = materialSwitch.albedo;
		}
	}

	public void Load()
	{
		foreach (GameObject hiddenObject in hiddenObjects)
		{
			hiddenObject.SetActive(false);
		}
		WindowCullingManager.IgnoreList.Clear();
		WindowCullingManager.IgnoreList.AddRange(hiddenObjects);
		loadedPrefab = UnityEngine.Object.Instantiate(prefab, Vector3.zero, Quaternion.identity, base.transform);
	}

	public void Unload()
	{
		foreach (GameObject hiddenObject in hiddenObjects)
		{
			hiddenObject.SetActive(true);
		}
		WindowCullingManager.IgnoreList.Clear();
		WindowCullingManager.Refresh();
		if ((bool)loadedPrefab)
		{
			UnityEngine.Object.DestroyImmediate(loadedPrefab);
		}
	}

	private void OnDestroy()
	{
		foreach (MaterialSwitch materialSwitch in materialSwitches)
		{
			if ((bool)materialSwitch.albedoOrig)
			{
				materialSwitch.material.mainTexture = materialSwitch.albedoOrig;
				materialSwitch.albedoOrig = null;
			}
		}
	}
}
