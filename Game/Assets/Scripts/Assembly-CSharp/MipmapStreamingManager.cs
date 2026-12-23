using System;
using System.Collections;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using UnityEngine;

public class MipmapStreamingManager : MonoBehaviour
{
	private class MipCache
	{
		public Texture2D texture;

		public int mipLevel = 100;

		public int prevMipLevel = 100;
	}

	[StructLayout(LayoutKind.Explicit)]
	public struct FloatIntUnion
	{
		[FieldOffset(0)]
		public float floatValue;

		[FieldOffset(0)]
		public int intValue;
	}

	private static Dictionary<int, MipCache> mipCache = new Dictionary<int, MipCache>();

	private static List<MipmapStreamingController> controllers = new List<MipmapStreamingController>();

	private static WaitForSeconds updateWait = new WaitForSeconds(0.2f);

	private static Camera camera;

	private static Vector3 cameraPosition = Vector3.zero;

	private static Vector3 lastCameraPosition = Vector3.zero;

	private static int cameraHeight;

	private static float cameraFov;

	private static float cameraFovScale;

	private static float lastCameraFovScale;

	private static float mipmapBias;

	private static float lastMipmapBias;

	private static List<int> textureIdsToRemove = new List<int>();

	private static FloatIntUnion floatIntUnion = default(FloatIntUnion);

	private IEnumerator Start()
	{
		camera = PlayerVRSetup.PlayerCamera;
		while (true)
		{
			UpdateMips();
			yield return updateWait;
		}
	}

	public static void AddController(MipmapStreamingController controller)
	{
		if (controllers.Contains(controller))
		{
			return;
		}
		controllers.Add(controller);
		foreach (MipmapStreamingController.MipMetric mipMetric in controller.mipMetrics)
		{
			foreach (MipmapStreamingController.MipMetric.Data datum in mipMetric.data)
			{
				mipCache[datum.id] = new MipCache
				{
					texture = datum.texture
				};
			}
		}
	}

	private void UpdateCamera()
	{
		if (cameraHeight != camera.pixelHeight || cameraFov != camera.fieldOfView)
		{
			cameraHeight = camera.pixelHeight;
			cameraFov = camera.fieldOfView;
			float num = (float)cameraHeight * 0.5f;
			float f = (float)Math.PI / 180f * cameraFov * 0.5f;
			cameraFovScale = Mathf.Pow(num / Mathf.Tan(f), 2f);
		}
	}

	private void UpdateMips()
	{
		UpdateCamera();
		for (int num = controllers.Count - 1; num >= 0; num--)
		{
			if (controllers[num] == null)
			{
				controllers.RemoveAt(num);
			}
		}
		textureIdsToRemove.Clear();
		foreach (KeyValuePair<int, MipCache> item in mipCache)
		{
			if (item.Value.texture == null)
			{
				textureIdsToRemove.Add(item.Key);
			}
			else
			{
				item.Value.mipLevel = 100;
			}
		}
		foreach (int item2 in textureIdsToRemove)
		{
			mipCache.Remove(item2);
		}
		cameraPosition = camera.transform.position;
		mipmapBias = PlayerVRSetup.StreamingController.streamingMipmapBias;
		bool flag = lastCameraFovScale != cameraFovScale || lastCameraPosition != cameraPosition || lastMipmapBias != mipmapBias;
		foreach (MipmapStreamingController controller in controllers)
		{
			bool flag2 = controller.HasChanged();
			int count = controller.mipMetrics.Count;
			for (int i = 0; i < count; i++)
			{
				MipmapStreamingController.MipMetric mipMetric = controller.mipMetrics[i];
				int count2 = mipMetric.data.Count;
				for (int j = 0; j < count2; j++)
				{
					MipmapStreamingController.MipMetric.Data data = mipMetric.data[j];
					MipCache value;
					if (mipCache.TryGetValue(data.id, out value))
					{
						if (flag2 | flag)
						{
							data.mipLevel = (controller.isVisible ? CalculateMipmapLevel(controller.bounds, data.uvMetric * controller.areaScale, data.texels) : 10);
						}
						if (data.mipLevel < value.mipLevel)
						{
							value.mipLevel = data.mipLevel;
						}
					}
				}
			}
		}
		foreach (MipCache value2 in mipCache.Values)
		{
			if (value2.mipLevel < 100 && value2.prevMipLevel != value2.mipLevel)
			{
				value2.prevMipLevel = value2.mipLevel;
				value2.texture.requestedMipmapLevel = value2.mipLevel;
			}
		}
		lastCameraFovScale = cameraFovScale;
		lastCameraPosition = cameraPosition;
		lastMipmapBias = mipmapBias;
	}

	public static void OnVisible(MipmapStreamingController controller)
	{
		foreach (MipmapStreamingController.MipMetric mipMetric in controller.mipMetrics)
		{
			foreach (MipmapStreamingController.MipMetric.Data datum in mipMetric.data)
			{
				if (datum.texture != null)
				{
					int num = CalculateMipmapLevel(controller.bounds, datum.uvMetric * controller.areaScale, datum.texels);
					MipCache value;
					if (!mipCache.TryGetValue(datum.id, out value) || num < value.mipLevel)
					{
						value.mipLevel = num;
						value.prevMipLevel = num;
						value.texture.requestedMipmapLevel = num;
					}
				}
			}
		}
	}

	private static int CalculateMipmapLevel(Bounds bounds, float uvMetric, float texels)
	{
		float num = bounds.SqrDistance(cameraPosition);
		if (num < 1E-06f)
		{
			return 0;
		}
		float floatValue = num * texels / (uvMetric * cameraFovScale);
		floatIntUnion.floatValue = floatValue;
		int num2 = (int)((float)(floatIntUnion.intValue - 1065353216) * 1.1920929E-07f * 0.5f + mipmapBias);
		if (num2 >= 0)
		{
			return num2;
		}
		return 0;
	}
}
