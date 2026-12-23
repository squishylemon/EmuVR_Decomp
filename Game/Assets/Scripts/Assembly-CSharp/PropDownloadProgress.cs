using System;
using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class PropDownloadProgress : MonoBehaviour
{
	private const long MB = 1048576L;

	[SerializeField]
	private TextMeshProUGUI title;

	[SerializeField]
	private TextMeshProUGUI size;

	[SerializeField]
	private TextMeshProUGUI percentage;

	[SerializeField]
	private Image progressBar;

	[SerializeField]
	private LayoutElement layoutElement;

	[SerializeField]
	private CanvasGroup canvasGroup;

	[NonSerialized]
	public Prop prop;

	private bool isCompleted;

	private void Start()
	{
		if (prop == null)
		{
			UnityEngine.Object.Destroy(base.gameObject);
			return;
		}
		canvasGroup.alpha = 0f;
		title.SetText(prop.name);
		size.SetText(string.Format("0 / {0:#,0.0} MB", prop.size / 1048576));
	}

	private void Update()
	{
		if (!isCompleted)
		{
			canvasGroup.alpha += 8f * Time.deltaTime;
			float num = ((prop.state >= 1f) ? 1f : (prop.state % 1f));
			size.SetText(string.Format("{0:#,0.0} / {1:#,0.0} MB", num * (float)prop.size / 1048576f, prop.size / 1048576));
			percentage.SetText(string.Format("{0}%", Mathf.RoundToInt(num * 100f)));
			progressBar.fillAmount = num;
			if (num >= 1f)
			{
				isCompleted = true;
				CoroutineManager.Start(Destroy());
			}
		}
	}

	private IEnumerator Destroy()
	{
		float alpha = canvasGroup.alpha;
		float height = layoutElement.preferredHeight;
		Color color = progressBar.color;
		Color targetColor = new Color(0.1f, 0.36f, 0.8f);
		for (float t = 0f; t < 1f; t += Time.deltaTime / 0.2f)
		{
			progressBar.color = Color.Lerp(color, targetColor, t * 3f);
			yield return null;
		}
		yield return null;
		yield return null;
		for (float t = 0f; t < 1f; t += Time.deltaTime / 0.2f)
		{
			canvasGroup.alpha = Mathf.Lerp(alpha, 0f, t);
			layoutElement.preferredHeight = Mathf.Lerp(height, 0f, t);
			yield return null;
		}
		if (base.gameObject != null)
		{
			UnityEngine.Object.Destroy(base.gameObject);
		}
	}
}
