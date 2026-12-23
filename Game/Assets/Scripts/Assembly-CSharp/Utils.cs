using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;
using UnityEngine;
using UnityEngine.SceneManagement;

public class Utils
{
	private static List<Renderer> renderers = new List<Renderer>();

	private static List<Collider> colliders = new List<Collider>();

	private static List<Component> components = new List<Component>();

	private static Dictionary<Type, List<Type>> requireComponentCache = new Dictionary<Type, List<Type>>();

	private static readonly char[] specialChars = "\\/:*?\"<>|".ToCharArray();

	private static Stopwatch stopwatch;

	public static T FindObjectOfType<T>()
	{
		for (int i = 0; i < SceneManager.sceneCount; i++)
		{
			GameObject[] rootGameObjects = SceneManager.GetSceneAt(i).GetRootGameObjects();
			for (int j = 0; j < rootGameObjects.Length; j++)
			{
				T componentInChildren = rootGameObjects[j].GetComponentInChildren<T>(true);
				if (componentInChildren != null)
				{
					return componentInChildren;
				}
			}
		}
		return default(T);
	}

	public static void CloneComponentHierarchy<T>(Transform original, Transform clone) where T : Component
	{
		T[] array = original.GetComponents<T>();
		for (int i = 0; i < array.Length; i++)
		{
			CopyComponent(array[i], clone.gameObject);
		}
		for (int j = 0; j < original.childCount; j++)
		{
			Transform child = original.GetChild(j);
			Transform transform = clone.Find(child.name);
			if (transform == null)
			{
				transform = new GameObject(child.name).transform;
				transform.parent = clone;
				transform.localPosition = child.localPosition;
				transform.localRotation = child.localRotation;
				transform.localScale = child.localScale;
				transform.gameObject.SetActive(child.gameObject.activeSelf);
			}
			array = child.GetComponents<T>();
			for (int i = 0; i < array.Length; i++)
			{
				CopyComponent(array[i], transform.gameObject);
			}
			CloneComponentHierarchy<T>(child, transform);
		}
	}

	public static T CopyComponent<T>(T original, GameObject destination, bool forceNew = false) where T : Component
	{
		Type type = original.GetType();
		T val = null;
		if (!forceNew)
		{
			val = destination.GetComponent(type) as T;
		}
		if (!val | forceNew)
		{
			val = destination.AddComponent(type) as T;
		}
		FieldInfo[] fields = type.GetFields();
		foreach (FieldInfo fieldInfo in fields)
		{
			if (!fieldInfo.IsStatic)
			{
				fieldInfo.SetValue(val, fieldInfo.GetValue(original));
			}
		}
		PropertyInfo[] properties = type.GetProperties();
		foreach (PropertyInfo propertyInfo in properties)
		{
			if (propertyInfo.CanWrite && propertyInfo.CanWrite && !(propertyInfo.Name == "name") && !(propertyInfo.Name == "material") && !(propertyInfo.Name == "materials") && !(propertyInfo.Name == "mesh"))
			{
				propertyInfo.SetValue(val, propertyInfo.GetValue(original, null), null);
			}
		}
		return val;
	}

	public static void DestroyImmediateWithRequired(Component component)
	{
		if (component == null)
		{
			return;
		}
		if (!components.Contains(component))
		{
			component.GetComponents(components);
		}
		foreach (Component component2 in components)
		{
			if (component2 == null || component2 == component)
			{
				continue;
			}
			List<Type> value;
			if (!requireComponentCache.TryGetValue(component2.GetType(), out value))
			{
				value = new List<Type>();
				RequireComponent[] array = Attribute.GetCustomAttributes(component2.GetType(), typeof(RequireComponent), true) as RequireComponent[];
				foreach (RequireComponent requireComponent in array)
				{
					if (requireComponent.m_Type0 != null)
					{
						value.Add(requireComponent.m_Type0);
					}
					if (requireComponent.m_Type1 != null)
					{
						value.Add(requireComponent.m_Type1);
					}
					if (requireComponent.m_Type2 != null)
					{
						value.Add(requireComponent.m_Type2);
					}
				}
				requireComponentCache[component2.GetType()] = value;
			}
			foreach (Type item in value)
			{
				if (item.IsAssignableFrom(component.GetType()))
				{
					DestroyImmediateWithRequired(component2);
				}
			}
		}
		UnityEngine.Object.DestroyImmediate(component);
	}

	public static Vector3 RotationDelta(Quaternion from, Quaternion to)
	{
		return from.RotationDeltaTo(to);
	}

	public static int Clamp(int value, int min, int max)
	{
		return Math.Min(Math.Max(value, min), max);
	}

	public static float Mod(float x, float m)
	{
		return x - m * Mathf.Floor(x / m);
	}

	public static float Remap(float value, float inputMin, float inputMax, float outputMin, float outputMax, bool clamp = true)
	{
		float num = outputMin + (value - inputMin) * (outputMax - outputMin) / (inputMax - inputMin);
		if (!clamp)
		{
			return num;
		}
		return Mathf.Clamp(num, outputMin, outputMax);
	}

	public static string GetRelativePath(Transform root, Transform transform)
	{
		string text = new Regex(Regex.Escape(GetGameObjectPath(root))).Replace(GetGameObjectPath(transform), "", 1);
		if (text.StartsWith("/"))
		{
			text = text.Substring(1);
		}
		return text;
	}

	public static string GetGameObjectPath(Transform transform)
	{
		string text = transform.name;
		while (transform.parent != null)
		{
			transform = transform.parent;
			text = transform.name + "/" + text;
		}
		return text;
	}

	public static string EscapeFileName(string fileName)
	{
		if (fileName.IndexOfAny(specialChars) >= 0)
		{
			return Regex.Replace(fileName, "[\\\\/:*?\"<>|]", "_");
		}
		return fileName;
	}

	public static Bounds GetColliderBounds(Rigidbody rigidbody)
	{
		Bounds result = new Bounds(rigidbody.worldCenterOfMass, Vector3.zero);
		rigidbody.GetComponentsInChildren(colliders);
		foreach (Collider collider in colliders)
		{
			if (collider.gameObject.activeInHierarchy && collider.enabled && !collider.isTrigger)
			{
				result.Encapsulate(collider.bounds);
			}
		}
		return result;
	}

	public static Bounds GetRendererBounds(GameObject gameObject)
	{
		gameObject.GetComponentsInChildren(renderers);
		return GetRendererBounds(renderers);
	}

	public static Bounds GetRendererBounds(List<Renderer> renderers)
	{
		Bounds result = new Bounds(Vector3.zero, Vector3.zero);
		foreach (Renderer renderer in renderers)
		{
			SkinnedMeshRenderer skinnedMeshRenderer = renderer as SkinnedMeshRenderer;
			if (renderer is MeshRenderer || (bool)skinnedMeshRenderer)
			{
				if ((bool)skinnedMeshRenderer)
				{
					skinnedMeshRenderer.updateWhenOffscreen = true;
				}
				if (result.size == Vector3.zero)
				{
					result = renderer.bounds;
				}
				else
				{
					result.Encapsulate(renderer.bounds);
				}
				if ((bool)skinnedMeshRenderer)
				{
					skinnedMeshRenderer.updateWhenOffscreen = false;
				}
			}
		}
		return result;
	}

	public static byte[] GzipCompress(string text)
	{
		byte[] bytes = Encoding.UTF8.GetBytes(text);
		using (MemoryStream memoryStream = new MemoryStream())
		{
			using (GZipStream gZipStream = new GZipStream(memoryStream, CompressionMode.Compress))
			{
				gZipStream.Write(bytes, 0, bytes.Length);
			}
			return memoryStream.ToArray();
		}
	}

	public static string GzipDecompress(byte[] compressedData)
	{
		using (MemoryStream stream = new MemoryStream(compressedData))
		{
			using (GZipStream gZipStream = new GZipStream(stream, CompressionMode.Decompress))
			{
				using (MemoryStream memoryStream = new MemoryStream())
				{
					gZipStream.CopyTo(memoryStream);
					byte[] bytes = memoryStream.ToArray();
					return Encoding.UTF8.GetString(bytes);
				}
			}
		}
	}

	public static long ElapsedTime(bool reset = true)
	{
		if (stopwatch == null)
		{
			stopwatch = new Stopwatch();
			stopwatch.Start();
		}
		long elapsedMilliseconds = stopwatch.ElapsedMilliseconds;
		if (reset)
		{
			stopwatch.Reset();
			stopwatch.Start();
		}
		return elapsedMilliseconds;
	}

	public static void print(params object[] obj)
	{
		string text = ToString(obj[0]);
		for (int i = 1; i < obj.Length; i++)
		{
			text = text + " | " + ToString(obj[i]);
		}
		UnityEngine.Debug.Log(text);
	}

	public static void printPing(Behaviour behaviour, params object[] obj)
	{
		string text = ToString(obj[0]);
		for (int i = 1; i < obj.Length; i++)
		{
			text = text + " | " + ToString(obj[i]);
		}
		UnityEngine.Debug.Log(text, behaviour);
	}

	private static string ToString(object obj)
	{
		if (obj == null)
		{
			return "Null";
		}
		if (obj is Vector2)
		{
			return ((Vector2)obj).ToString("f4");
		}
		if (obj is Vector3)
		{
			return ((Vector3)obj).ToString("f4");
		}
		if (obj is Vector4)
		{
			return ((Vector4)obj).ToString("f4");
		}
		return obj.ToString();
	}
}
