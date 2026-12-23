using System;
using EmuVR.InputManager;
using UnityEngine;

public class Clock : MonoBehaviour, ISelectableMessage
{
	private static Material material;

	private static int lastUpdateFrame = -1;

	private static float lastEmissionIntensity = -1f;

	private static float second;

	private static float hour;

	private static float minute;

	[SerializeField]
	private GameObject pointerSeconds;

	[SerializeField]
	private GameObject pointerMinutes;

	[SerializeField]
	private GameObject pointerHours;

	[SerializeField]
	private GameObject left;

	[SerializeField]
	private GameObject right;

	private bool isWallClock;

	private float lastSecond;

	private float lastHour;

	private float lastMinute;

	private void Awake()
	{
		isWallClock = base.name == "Wall Clock";
		if (material == null)
		{
			material = UnityEngine.Object.Instantiate(pointerHours.GetComponent<MeshRenderer>().sharedMaterial);
		}
		MeshRenderer[] componentsInChildren = GetComponentsInChildren<MeshRenderer>(true);
		foreach (MeshRenderer meshRenderer in componentsInChildren)
		{
			if (meshRenderer.sharedMaterial.name == "Clock")
			{
				meshRenderer.sharedMaterial = material;
			}
		}
	}

	private void Update()
	{
		float num = 0f;
		if (SelectableManager.SelectedObject == base.gameObject || ObjectGrabber.carriedObject == base.gameObject)
		{
			if (XInput.Get(XInput.Button.DpadLeft) || Input.GetKey(KeyCode.LeftArrow) || (InputManager.GetButton(Button.HandPointerLeft) && InputManager.GetButton(Button.LLeft)) || (InputManager.GetButton(Button.HandPointerRight) && InputManager.GetButton(Button.RLeft)))
			{
				num = -1f;
			}
			else if (XInput.Get(XInput.Button.DpadRight) || Input.GetKey(KeyCode.RightArrow) || (InputManager.GetButton(Button.HandPointerLeft) && InputManager.GetButton(Button.LRight)) || (InputManager.GetButton(Button.HandPointerRight) && InputManager.GetButton(Button.RRight)))
			{
				num = 1f;
			}
		}
		if (num != 0f)
		{
			TimeManager.FlowTime(num);
		}
		if (lastUpdateFrame != Time.frameCount)
		{
			second = DateTime.Now.Second;
			minute = (float)TimeManager.TimeSpan.Minutes + (float)TimeManager.TimeSpan.Seconds / 60f;
			hour = TimeManager.TimeSpan.Hours;
			float num2 = 1f - SkyManager.Instance.luminosity.Evaluate(SkyManager.Instance.time);
			FanController instance = FanController.Instance;
			float num3 = num2 * (((object)instance != null && instance.LightEnabled) ? 0.3f : 1f);
			if (num3 != lastEmissionIntensity)
			{
				lastEmissionIntensity = num3;
				material.SetColor("_EmissionColor", Color.white * num3);
				Shader.SetGlobalFloat("_GlobalEmission", num3);
			}
			lastUpdateFrame = Time.frameCount;
		}
		float num4 = 6f * minute;
		if (second != lastSecond)
		{
			pointerSeconds.transform.localRotation = Quaternion.Euler(0f, 0f, 6f * second);
		}
		if (minute != lastMinute)
		{
			pointerMinutes.transform.localRotation = Quaternion.Euler(0f, 0f, num4);
		}
		if (minute != lastMinute || hour != lastHour)
		{
			pointerHours.transform.localRotation = Quaternion.Euler(0f, 0f, 30f * hour + num4 / 12f);
		}
		lastSecond = second;
		lastMinute = minute;
		lastHour = hour;
		if (isWallClock && SelectableManager.SelectedObject == base.gameObject)
		{
			if (!left.activeSelf)
			{
				left.SetActive(true);
				right.SetActive(true);
				SelectableManager.UpdateHighlightCommandBuffer();
			}
			if (num == 0f)
			{
				float num5 = (Mathf.Sin(Time.realtimeSinceStartup * 8f) * 0.5f + 0.5f) * 0.025f;
				Vector3 localPosition = new Vector3(num5, 0f, 0f);
				Vector3 localPosition2 = new Vector3(0f - num5, 0f, 0f);
				left.transform.localPosition = localPosition;
				right.transform.localPosition = localPosition2;
			}
			else if (num == -1f)
			{
				left.transform.localPosition = new Vector3(0.04f, 0f, 0f);
				right.transform.localPosition = Vector3.zero;
			}
			else if (num == 1f)
			{
				left.transform.localPosition = Vector3.zero;
				right.transform.localPosition = new Vector3(-0.04f, 0f, 0f);
			}
		}
		else if (left.activeSelf)
		{
			left.SetActive(false);
			right.SetActive(false);
		}
	}

	public void Action1()
	{
		TimeManager.RealTime = !TimeManager.RealTime;
	}
}
