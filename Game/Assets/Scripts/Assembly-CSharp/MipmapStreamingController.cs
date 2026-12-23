using System;
using System.Collections.Generic;
using UnityEngine;

public class MipmapStreamingController : MonoBehaviour
{
	[Serializable]
	public class MipMetric
	{
		[Serializable]
		public class Data
		{
			public int id = -1;

			public Texture2D texture;

			public float uvMetric;

			public float texels;

			public int mipLevel;
		}

		public int index;

		public List<Data> data = new List<Data>();
	}

	private static List<int> textureNameIds = new List<int>();

	public bool isVisible;

	public Bounds bounds;

	public float areaScale = 1f;

	[SerializeField]
	private Renderer renderer;

	[SerializeField]
	private new Transform transform;

	private Transform owner;

	private Vector3 lastScale = Vector3.zero;

	private bool lastVisible;

	public List<MipMetric> mipMetrics = new List<MipMetric>();

	public static void Validate(Renderer renderer, Mesh mesh, bool isProcedural)
	{
		if (renderer == null || mesh == null)
		{
			return;
		}
		float num = 1f;
		if (!isProcedural)
		{
			num = mesh.GetUVDistributionMetric(0);
			if (num > 0.2f && num < 8f)
			{
				return;
			}
			num /= 5f;
		}
		List<MipMetric> list = new List<MipMetric>();
		int num2 = Math.Min(mesh.subMeshCount, renderer.sharedMaterials.Length);
		for (int i = 0; i < num2; i++)
		{
			Material material = renderer.sharedMaterials[i];
			if (material == null)
			{
				continue;
			}
			MipMetric mipMetric = new MipMetric
			{
				index = i
			};
			if (isProcedural)
			{
				num = CalculateUVMetric(mesh, i);
			}
			material.GetTexturePropertyNameIDs(textureNameIds);
			foreach (int textureNameId in textureNameIds)
			{
				Texture2D texture2D;
				if ((object)(texture2D = material.GetTexture(textureNameId) as Texture2D) != null && texture2D.streamingMipmaps)
				{
					if (!list.Contains(mipMetric))
					{
						list.Add(mipMetric);
					}
					Vector2 textureScale = material.GetTextureScale(textureNameId);
					mipMetric.data.Add(new MipMetric.Data
					{
						id = texture2D.GetEntityId().GetHashCode(),
						texture = texture2D,
						uvMetric = num / (textureScale.x * textureScale.y),
						texels = texture2D.width * texture2D.height,
						mipLevel = 10
					});
				}
			}
		}
		if (list.Count > 0)
		{
			MipmapStreamingController mipmapStreamingController = renderer.gameObject.AddComponent<MipmapStreamingController>();
			mipmapStreamingController.mipMetrics = list;
			mipmapStreamingController.renderer = renderer;
		}
	}

	private void Start()
	{
		Selectable selectable = renderer.gameObject.FindComponentInParents<Selectable>();
		owner = (((object)selectable != null) ? selectable.transform : null);
		transform = renderer.transform;
		MipmapStreamingManager.AddController(this);
	}

	private void OnBecameVisible()
	{
		isVisible = true;
		UpdateTransform();
		MipmapStreamingManager.OnVisible(this);
	}

	private void OnBecameInvisible()
	{
		isVisible = false;
	}

	public bool HasChanged()
	{
		bool result = false;
		if (transform.hasChanged)
		{
			UpdateTransform();
			transform.hasChanged = false;
			result = true;
		}
		if (lastVisible != isVisible)
		{
			lastVisible = isVisible;
			result = true;
		}
		return result;
	}

	private void UpdateTransform()
	{
		bounds = renderer.bounds;
		Vector3 vector = (owner ? owner.localScale : transform.lossyScale);
		if (lastScale != vector)
		{
			lastScale = vector;
			Vector3 vector2 = ((!owner) ? vector : transform.lossyScale);
			areaScale = ((vector2.x <= vector2.y && vector2.x <= vector2.z) ? (vector2.y * vector2.z) : ((vector2.y <= vector2.z) ? (vector2.x * vector2.z) : (vector2.x * vector2.y)));
		}
	}

	private static float CalculateUVMetric(Mesh mesh, int submeshIndex, float uvAreaThreshold = 1E-09f)
	{
		int[] triangles = mesh.GetTriangles(submeshIndex);
		if (triangles.Length == 0)
		{
			return 0f;
		}
		Vector3[] vertices = mesh.vertices;
		Vector2[] uv = mesh.uv;
		float num = 0f;
		float num2 = 0f;
		for (int i = 0; i < triangles.Length; i += 3)
		{
			int num3 = triangles[i];
			int num4 = triangles[i + 1];
			int num5 = triangles[i + 2];
			if (num3 < vertices.Length && num4 < vertices.Length && num5 < vertices.Length && num3 < uv.Length && num4 < uv.Length && num5 < uv.Length)
			{
				Vector3 vector = vertices[num3];
				Vector3 vector2 = vertices[num4];
				Vector3 vector3 = vertices[num5];
				Vector2 vector4 = uv[num3];
				Vector2 vector5 = uv[num4];
				Vector2 vector6 = uv[num5];
				Vector3 lhs = vector2 - vector;
				Vector3 rhs = vector3 - vector;
				float num6 = Vector3.Cross(lhs, rhs).magnitude * 0.5f;
				Vector2 vector7 = vector5 - vector4;
				Vector2 vector8 = vector6 - vector4;
				float num7 = Mathf.Abs(vector7.x * vector8.y - vector7.y * vector8.x) * 0.5f;
				if (!(num7 < uvAreaThreshold))
				{
					num2 += num6;
					num += num7;
				}
			}
		}
		if (num2 > 0f)
		{
			return num2 / num;
		}
		return 0f;
	}
}
