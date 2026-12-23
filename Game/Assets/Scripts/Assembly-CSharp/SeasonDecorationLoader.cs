using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

public class SeasonDecorationLoader : MonoBehaviour, ISeason
{
	private static Color emissiveEnabled = Color.white * 1.6f;

	private static Color emissiveDisabled = Color.black;

	[SerializeField]
	private GameObject prefab;

	[Space]
	[SerializeField]
	private AnimationCurve nightCurve;

	[SerializeField]
	private GameObject gargoyle;

	[SerializeField]
	private GameObject treeLights;

	[SerializeField]
	private string treePath;

	[SerializeField]
	private GameObject[] houses;

	[SerializeField]
	private GameObject[] candles;

	private GameObject loadedPrefab;

	private float lastTime = -1f;

	private bool isNight = true;

	private WaitForSecondsRealtime lightsWait = new WaitForSecondsRealtime(0.1f);

	private List<List<Object>> groups = new List<List<Object>>();

	private List<Renderer> tempRenderers = new List<Renderer>();

	private List<Light> tempLights = new List<Light>();

	public void Load()
	{
		loadedPrefab = Object.Instantiate(prefab, Vector3.zero, Quaternion.identity, base.transform);
	}

	public void Unload()
	{
		if ((bool)loadedPrefab)
		{
			Object.Destroy(loadedPrefab);
		}
	}

	private void Awake()
	{
		if ((bool)prefab)
		{
			return;
		}
		isNight = nightCurve.Evaluate(TimeManager.Time) == 1f;
		GameObject gameObject = GameObject.Find(treePath);
		if ((bool)gameObject)
		{
			treeLights.transform.SetParent(gameObject.transform);
			treeLights.transform.localPosition = Vector3.zero;
			treeLights.transform.localRotation = Quaternion.identity;
			treeLights.transform.localScale = Vector3.one;
			groups.Add(new List<Object> { treeLights });
		}
		else
		{
			Object.Destroy(treeLights);
		}
		GameObject[] array = houses;
		foreach (GameObject item in array)
		{
			groups.Add(new List<Object> { item });
		}
		array = candles;
		foreach (GameObject gameObject2 in array)
		{
			List<Object> list = new List<Object>();
			gameObject2.GetComponentsInChildren(tempRenderers);
			foreach (Renderer tempRenderer in tempRenderers)
			{
				if (tempRenderer.sharedMaterial.name == "Candle_Flame2D")
				{
					list.Add(tempRenderer.gameObject);
				}
				else if (tempRenderer.sharedMaterial.name == "Candle")
				{
					list.Add(tempRenderer);
				}
			}
			gameObject2.GetComponentsInChildren(tempLights);
			foreach (Light tempLight in tempLights)
			{
				list.Add(tempLight.gameObject);
			}
			if (list.Count > 0)
			{
				groups.Add(list);
			}
		}
		foreach (List<Object> group in groups)
		{
			foreach (Object item2 in group)
			{
				SetLight(item2);
			}
		}
		if ((bool)gargoyle)
		{
			gargoyle.SetActive(isNight);
		}
	}

	private void Update()
	{
		if (groups.Count > 0 && lastTime != TimeManager.Time)
		{
			bool flag = nightCurve.Evaluate(TimeManager.Time) == 1f;
			if (isNight != flag)
			{
				isNight = flag;
				StopCoroutine("SetLights");
				StartCoroutine("SetLights");
			}
			lastTime = TimeManager.Time;
		}
	}

	private IEnumerator SetLights()
	{
		if ((bool)gargoyle)
		{
			gargoyle.SetActive(isNight);
		}
		int[] order = (from b in Enumerable.Range(0, groups.Count)
			orderby Random.value
			select b).ToArray();
		for (int i = 0; i < order.Length; i++)
		{
			foreach (Object item in groups[order[i]])
			{
				SetLight(item);
			}
			yield return lightsWait;
		}
	}

	private void SetLight(Object item)
	{
		if (item is GameObject)
		{
			(item as GameObject).SetActive(isNight);
		}
		else if (item is Renderer)
		{
			Renderer obj = item as Renderer;
			MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
			obj.GetPropertyBlock(materialPropertyBlock);
			materialPropertyBlock.SetColor("_EmissionColor", isNight ? emissiveEnabled : emissiveDisabled);
			obj.SetPropertyBlock(materialPropertyBlock);
		}
	}

	private void OnDestroy()
	{
		if ((bool)treeLights)
		{
			Object.Destroy(treeLights);
		}
	}
}
