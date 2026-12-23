using System.Collections;
using System.Linq;
using UnityEngine;

public class NightLightsManager : MonoBehaviour
{
	public AnimationCurve lamps;

	public GameObject[] lights;

	private float lastTime = -1f;

	private bool lastEnabled;

	private int[] order;

	private WaitForSecondsRealtime lightsWait = new WaitForSecondsRealtime(0.1f);

	private void Start()
	{
		lastEnabled = lamps.Evaluate(TimeManager.Time) != 1f;
	}

	private void Update()
	{
		if (lastTime != TimeManager.Time)
		{
			if (lastEnabled != (lamps.Evaluate(TimeManager.Time) == 1f))
			{
				StopCoroutine("SetLights");
				StartCoroutine("SetLights");
				lastEnabled = lamps.Evaluate(TimeManager.Time) == 1f;
			}
			lastTime = TimeManager.Time;
		}
	}

	private IEnumerator SetLights()
	{
		bool enable = lamps.Evaluate(TimeManager.Time) == 1f;
		order = Enumerable.Range(0, 1).Concat(from b in Enumerable.Range(1, lights.Length - 1)
			orderby Random.value
			select b).ToArray();
		for (int i = 0; i < order.Length; i++)
		{
			lights[order[i]].SetActive(enable);
			yield return lightsWait;
		}
	}
}
