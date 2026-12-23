using System.Collections;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;

public class Tooltip : MonoBehaviour
{
	private static float lastHideTime;

	public GameObject content;

	public TextMeshProUGUI text;

	public bool horizontalExpand;

	private WaitForSeconds showWait = new WaitForSeconds(0.5f);

	private WaitForSeconds hideWait = new WaitForSeconds(0.1f);

	private Vector3 scale = Vector3.one;

	private void Awake()
	{
		content.SetActive(false);
		base.transform.parent.gameObject.AddListener(EventTriggerType.PointerEnter, (BaseEventData data) =>
		{
			OnPointerEnter((PointerEventData)data);
		});
		base.transform.parent.gameObject.AddListener(EventTriggerType.PointerExit, (BaseEventData data) =>
		{
			OnPointerExit((PointerEventData)data);
		});
	}

	private void OnDisable()
	{
		if (content.activeSelf)
		{
			StopAllCoroutines();
			content.SetActive(false);
		}
	}

	public void OnPointerEnter(PointerEventData data)
	{
		StopAllCoroutines();
		if (base.gameObject.activeSelf)
		{
			StartCoroutine(Show());
		}
	}

	public void OnPointerExit(PointerEventData data)
	{
		lastHideTime = Time.realtimeSinceStartup;
		StopAllCoroutines();
		if (base.gameObject.activeSelf)
		{
			StartCoroutine(Hide());
		}
	}

	private IEnumerator Show()
	{
		if (Time.realtimeSinceStartup - lastHideTime > 0.1f)
		{
			yield return showWait;
		}
		else
		{
			yield return hideWait;
		}
		scale[(!horizontalExpand) ? 1 : 0] = 0f;
		content.transform.localScale = scale;
		content.SetActive(true);
		for (int i = 0; i < 7; i++)
		{
			scale[(!horizontalExpand) ? 1 : 0] = (float)(i + 1) / 7f;
			content.transform.localScale = scale;
			yield return null;
		}
	}

	private IEnumerator Hide()
	{
		content.SetActive(false);
		yield return null;
	}
}
