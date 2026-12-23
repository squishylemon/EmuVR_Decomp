using System.Collections.Generic;
using UnityEngine;

public class QuickGizmos : MonoBehaviour
{
	public enum GizmoType
	{
		Sphere = 0,
		Box = 1,
		WiredSphere = 2,
		WiredBox = 3
	}

	private struct QuickGizmo
	{
		public GizmoType type;

		public Matrix4x4 matrix;

		public Color color;

		public bool renderInGame;

		public QuickGizmo(GizmoType type, Vector3 position, Quaternion rotation, Vector3 scale, Color color, bool renderInGame)
		{
			this.type = type;
			matrix = default(Matrix4x4);
			matrix.SetTRS(position, rotation, scale);
			this.color = color;
			this.renderInGame = renderInGame;
		}
	}

	private static QuickGizmos inst;

	private static Mesh boxMesh;

	private static Mesh sphereMesh;

	private static Material material;

	private static List<QuickGizmo> gizmos = new List<QuickGizmo>();

	private static List<float> gizmoTime = new List<float>();

	private static MaterialPropertyBlock matProperties = new MaterialPropertyBlock();

	private static void CreateInstance()
	{
		if (!(inst != null))
		{
			inst = Camera.main.gameObject.AddComponent<QuickGizmos>();
			GameObject obj = GameObject.CreatePrimitive(PrimitiveType.Cube);
			boxMesh = obj.GetComponent<MeshFilter>().mesh;
			Object.Destroy(obj);
			GameObject obj2 = GameObject.CreatePrimitive(PrimitiveType.Sphere);
			sphereMesh = obj2.GetComponent<MeshFilter>().mesh;
			Object.Destroy(obj2);
			material = new Material(Shader.Find("Legacy Shaders/Transparent/Diffuse"));
		}
	}

	public static void DrawBox(Vector3 pos, Quaternion rot, Vector3 extents, Color color, float seconds = 0f, bool renderInGame = true)
	{
	}

	public static void DrawWiredBox(Vector3 pos, Quaternion rot, Vector3 extents, Color color, float seconds = 0f)
	{
	}

	public static void DrawSphere(Vector3 pos, float radius, Color color, float seconds = 0f, bool renderInGame = true)
	{
	}

	public static void DrawWiredSphere(Vector3 pos, float radius, Color color, float seconds = 0f)
	{
	}

	private void LateUpdate()
	{
		for (int num = gizmos.Count - 1; num >= 0; num--)
		{
			if (gizmoTime[num] < -100000f)
			{
				gizmos.RemoveAt(num);
				gizmoTime.RemoveAt(num);
				if (gizmos.Count == 0)
				{
					inst.enabled = false;
				}
			}
			else if (gizmoTime[num] < Time.realtimeSinceStartup)
			{
				gizmoTime[num] = -100001f;
			}
		}
	}

	private void Update()
	{
		for (int num = gizmos.Count - 1; num >= 0; num--)
		{
			QuickGizmo quickGizmo = gizmos[num];
			if (quickGizmo.renderInGame)
			{
				switch (quickGizmo.type)
				{
				case GizmoType.Box:
					matProperties.SetColor("_Color", quickGizmo.color);
					Graphics.DrawMesh(boxMesh, quickGizmo.matrix, material, 0, Camera.main, 0, matProperties, false, false);
					break;
				case GizmoType.Sphere:
					matProperties.SetColor("_Color", quickGizmo.color);
					Graphics.DrawMesh(sphereMesh, quickGizmo.matrix, material, 0, Camera.main, 0, matProperties, false, false);
					break;
				}
			}
		}
	}

	private void OnDrawGizmos()
	{
		if (inst == null)
		{
			return;
		}
		for (int num = gizmos.Count - 1; num >= 0; num--)
		{
			QuickGizmo quickGizmo = gizmos[num];
			Gizmos.matrix = quickGizmo.matrix;
			Gizmos.color = quickGizmo.color;
			switch (quickGizmo.type)
			{
			case GizmoType.Box:
				Gizmos.DrawCube(Vector3.zero, Vector3.one);
				break;
			case GizmoType.WiredBox:
				Gizmos.DrawWireCube(Vector3.zero, Vector3.one);
				break;
			case GizmoType.Sphere:
				Gizmos.DrawSphere(Vector3.zero, 0.5f);
				break;
			case GizmoType.WiredSphere:
				Gizmos.DrawWireSphere(Vector3.zero, 0.5f);
				break;
			}
		}
	}
}
