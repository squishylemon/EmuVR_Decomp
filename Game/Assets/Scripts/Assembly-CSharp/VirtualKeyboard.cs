using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;

public class VirtualKeyboard : MonoBehaviour
{
	public static InputFieldSelectable InputField;

	[SerializeField]
	private GameObject container;

	[SerializeField]
	private AudioSource audioSource;

	[SerializeField]
	private AudioClip keyHover;

	[SerializeField]
	private AudioClip keyClick;

	private List<VirtualKey> virtualKeys;

	private bool isCapslockOn;

	private GameObject lastSelectedObject;

	private float lastUnfocusTime = -1f;

	private void Awake()
	{
		if (!PlayerVRSetup.VREnabled)
		{
			Object.Destroy(base.gameObject);
			return;
		}
		virtualKeys = new List<VirtualKey>(container.GetComponentsInChildren<VirtualKey>());
		foreach (VirtualKey virtualKey in virtualKeys)
		{
			virtualKey.virtualKeyboard = this;
		}
		container.SetActive(false);
	}

	private void OnDisable()
	{
		if (container.activeSelf)
		{
			InputField = null;
			lastSelectedObject = null;
			EventSystem current = EventSystem.current;
			if ((object)current != null)
			{
				current.SetSelectedGameObject(null);
			}
			container.SetActive(false);
		}
	}

	private void Update()
	{
		if (lastSelectedObject != EventSystem.current.currentSelectedGameObject)
		{
			lastSelectedObject = EventSystem.current.currentSelectedGameObject;
			GameObject obj = lastSelectedObject;
			InputField = (((object)obj != null) ? obj.GetComponent<InputFieldSelectable>() : null);
			if (!InputField)
			{
				lastUnfocusTime = Time.realtimeSinceStartup;
			}
		}
		if ((bool)InputField != container.activeSelf)
		{
			if ((bool)InputField)
			{
				container.SetActive(true);
			}
			else if (Time.realtimeSinceStartup - lastUnfocusTime > 0.2f)
			{
				container.SetActive(false);
			}
		}
	}

	public void ToggleCapslock()
	{
		isCapslockOn = !isCapslockOn;
		foreach (VirtualKey virtualKey in virtualKeys)
		{
			TextMeshProUGUI label = virtualKey.label;
			if ((object)label != null && label.text.Length == 1)
			{
				virtualKey.label.text = (isCapslockOn ? virtualKey.label.text.ToUpper() : virtualKey.label.text.ToLower());
				continue;
			}
			TextMeshProUGUI label2 = virtualKey.label;
			if ((((object)label2 != null) ? label2.text.ToLower() : null) == "shift")
			{
				virtualKey.label.text = (isCapslockOn ? "SHIFT" : "Shift");
			}
		}
	}

	public void PlayClip(bool click)
	{
		audioSource.PlayOneShot(click ? keyClick : keyHover);
	}
}
