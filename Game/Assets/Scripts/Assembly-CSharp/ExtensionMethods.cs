using System;
using System.Collections;
using System.Collections.Generic;
using System.Text;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.Events;
using UnityEngine.Rendering.PostProcessing;

public static class ExtensionMethods
{
	private static char[] charArray = new char[0];

	public static Vector3 ToEulerAnglesLoop(this Quaternion quaternion, int step = 0)
	{
		Vector3 eulerAngles = quaternion.eulerAngles;
		for (int i = 0; i < 3; i++)
		{
			if (eulerAngles[i] > 180f)
			{
				eulerAngles[i] -= 360f;
			}
			if (step > 0)
			{
				eulerAngles[i] = Mathf.RoundToInt(eulerAngles[i] / (float)step) * step;
			}
		}
		return eulerAngles;
	}

	public static Vector3 RotationDeltaTo(this Quaternion from, Quaternion to)
	{
		float angle;
		Vector3 axis;
		(to * Quaternion.Inverse(from)).ToAngleAxis(out angle, out axis);
		if (angle > 180f)
		{
			angle -= 360f;
		}
		if (float.IsInfinity(axis.x) || float.IsInfinity(axis.y) || float.IsInfinity(axis.z))
		{
			axis = Vector3.zero;
		}
		return angle * axis;
	}

	public static Color Change(this Color color, int index, float value)
	{
		Color result = color;
		color[index] = value;
		return result;
	}

	public static Color ChangeAlpha(this Color color, float alpha)
	{
		Color result = color;
		result.a = alpha;
		return result;
	}

	public static void SetKeywordEnabled(this Material material, string keyword, bool enabled)
	{
		if (enabled)
		{
			material.EnableKeyword(keyword);
		}
		else
		{
			material.DisableKeyword(keyword);
		}
	}

	public static bool Contains(this LayerMask layerMask, int layer)
	{
		return (int)layerMask == ((int)layerMask | (1 << layer));
	}

	public static int IndexOf(this Array array, object value)
	{
		return Array.IndexOf(array, value);
	}

	public static PostProcessLayer CopyTo(this PostProcessLayer source, GameObject dest, bool destroySource = false)
	{
		PostProcessLayer postProcessLayer = dest.AddComponent<PostProcessLayer>();
		postProcessLayer.Init(Resources.Load<PostProcessResources>("PostProcess/PostProcessResources"));
		postProcessLayer.volumeTrigger = dest.transform;
		postProcessLayer.volumeLayer = source.volumeLayer;
		postProcessLayer.antialiasingMode = source.antialiasingMode;
		postProcessLayer.fastApproximateAntialiasing = source.fastApproximateAntialiasing;
		postProcessLayer.subpixelMorphologicalAntialiasing = source.subpixelMorphologicalAntialiasing;
		postProcessLayer.temporalAntialiasing = source.temporalAntialiasing;
		postProcessLayer.fog = source.fog;
		postProcessLayer.stopNaNPropagation = source.stopNaNPropagation;
		if (destroySource)
		{
			UnityEngine.Object.Destroy(source);
		}
		return postProcessLayer;
	}

	public static void AddListener(this GameObject gameObject, EventTriggerType eventTriggerType, UnityAction<BaseEventData> call)
	{
		EventTrigger obj = gameObject.GetComponent<EventTrigger>() ?? gameObject.AddComponent<EventTrigger>();
		EventTrigger.Entry entry = new EventTrigger.Entry();
		entry.eventID = eventTriggerType;
		entry.callback.AddListener(call);
		obj.triggers.Add(entry);
	}

	public static bool GetComponent<T>(this GameObject obj, out T component) where T : Component
	{
		component = obj.GetComponent<T>();
		return component != null;
	}

	public static bool GetComponent<T>(this Component obj, out T component) where T : Component
	{
		component = obj.GetComponent<T>();
		return component != null;
	}

	public static T FindComponentInParents<T>(this GameObject obj, bool includeSelf = true) where T : Component
	{
		T val = null;
		if (obj != null)
		{
			Transform transform = (includeSelf ? obj.transform : obj.transform.parent);
			if (transform != null)
			{
				do
				{
					val = transform.GetComponent(typeof(T)) as T;
					transform = transform.parent;
				}
				while (transform != null && val == null);
			}
		}
		return val;
	}

	public static void RefreshStreamingMips(this Renderer renderer)
	{
		if (renderer != null && renderer.enabled)
		{
			renderer.enabled = false;
			renderer.enabled = true;
		}
	}

	public static void Invoke(this MonoBehaviour owner, Action action, float time)
	{
		owner.StartCoroutine(ExecuteAfterTime(action, time));
	}

	private static IEnumerator ExecuteAfterTime(Action action, float delay)
	{
		yield return new WaitForSeconds(delay);
		action();
	}

	public static ulong GetStableHashCode(this string text)
	{
		if (text == null)
		{
			return 19uL;
		}
		if (text == string.Empty)
		{
			return 0uL;
		}
		ulong num = 14695981039346656037uL;
		int i = 0;
		for (int length = text.Length; i < length; i++)
		{
			num ^= text[i];
			num *= 1099511628211L;
		}
		return num;
	}

	public static bool ListEquals(this List<string> list1, List<string> list2)
	{
		if (list1.Count != list2.Count)
		{
			return false;
		}
		for (int i = 0; i < list1.Count; i++)
		{
			if (list1[i] != list2[i])
			{
				return false;
			}
		}
		return true;
	}

	public static char[] ToCharArray(this StringBuilder string_builder)
	{
		if (charArray.Length != string_builder.Length)
		{
			charArray = new char[string_builder.Length];
		}
		string_builder.CopyTo(0, charArray, 0, string_builder.Length);
		return charArray;
	}

	public static string DefaultIfEmpty(this string value, string fallback)
	{
		if (!string.IsNullOrWhiteSpace(value))
		{
			return value;
		}
		return fallback;
	}

	public static bool EqualsIgnoreCase(this string source, string value)
	{
		return string.Equals(source, value, StringComparison.OrdinalIgnoreCase);
	}

	public static bool ContainsIgnoreCase(this string source, string value)
	{
		return source.IndexOf(value, StringComparison.OrdinalIgnoreCase) >= 0;
	}

	public static bool StartsWithIgnoreCase(this string source, string value)
	{
		return source.StartsWith(value, StringComparison.OrdinalIgnoreCase);
	}

	public static bool EndsWithIgnoreCase(this string source, string value)
	{
		return source.EndsWith(value, StringComparison.OrdinalIgnoreCase);
	}

	public static TValue GetValueOrDefault<TKey, TValue>(this Dictionary<TKey, TValue> dictionary, TKey key)
	{
		TValue value;
		if (dictionary.TryGetValue(key, out value))
		{
			return value;
		}
		return default(TValue);
	}
}
