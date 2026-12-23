using System;
using System.Collections.Generic;
using UnityEngine;

namespace Obi
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(MeshRenderer))]
	[RequireComponent(typeof(MeshFilter))]
	[RequireComponent(typeof(ObiRopeBase))]
	public class ObiRopeLineRenderer : ObiRopeRendererBase
	{
		private List<Vector3> vertices = new List<Vector3>();

		private List<Vector3> normals = new List<Vector3>();

		private List<Vector4> tangents = new List<Vector4>();

		private List<Vector2> uvs = new List<Vector2>();

		private List<Color> vertColors = new List<Color>();

		private List<int> tris = new List<int>();

		private ObiRopeBase.CurveFrame frame;

		[NonSerialized]
		[HideInInspector]
		public Mesh lineMesh;

		[Range(0f, 1f)]
		public float uvAnchor;

		public Vector2 uvScale = Vector2.one;

		public bool normalizeV = true;

		public float sectionThicknessScale = 0.8f;

		protected override void OnEnable()
		{
			CreateMeshIfNeeded();
			Camera.onPreCull = (Camera.CameraCallback)Delegate.Combine(Camera.onPreCull, new Camera.CameraCallback(UpdateRenderer));
			base.OnEnable();
		}

		protected override void OnDisable()
		{
			base.OnDisable();
			Camera.onPreCull = (Camera.CameraCallback)Delegate.Remove(Camera.onPreCull, new Camera.CameraCallback(UpdateRenderer));
			UnityEngine.Object.DestroyImmediate(lineMesh);
		}

		private void CreateMeshIfNeeded()
		{
			if (lineMesh == null)
			{
				lineMesh = new Mesh();
				lineMesh.name = "extrudedMesh";
				lineMesh.MarkDynamic();
				GetComponent<MeshFilter>().mesh = lineMesh;
			}
		}

		public override void UpdateRenderer(object sender, EventArgs e)
		{
		}

		public void UpdateRenderer(Camera camera)
		{
			if (camera == null || !rope.gameObject.activeInHierarchy)
			{
				return;
			}
			rope.SmoothCurvesFromParticles();
			CreateMeshIfNeeded();
			ClearMeshData();
			float num = rope.SmoothLength / rope.RestLength;
			float num2 = (0f - uvScale.y) * rope.RestLength * uvAnchor;
			int num3 = 0;
			int tearCount = 0;
			Vector3 vector = rope.transform.InverseTransformPoint(camera.transform.position);
			if (frame == null)
			{
				frame = new ObiRopeBase.CurveFrame();
			}
			frame.Reset();
			Vector3 forward = Vector3.forward;
			Vector4 zero = Vector4.zero;
			Vector2 zero2 = Vector2.zero;
			for (int i = 0; i < rope.curves.Count; i++)
			{
				ObiList<ObiRopeBase.CurveSection> obiList = rope.curves[i];
				frame.Reset();
				for (int j = 0; j < obiList.Count; j++)
				{
					int index = Mathf.Max(j - 1, 0);
					frame.Transport(obiList[j], 0f);
					if (i > 0 && j == 0)
					{
						rope.UpdateTearPrefab(frame, ref tearCount, false);
					}
					if (i < rope.curves.Count - 1 && j == obiList.Count - 1)
					{
						rope.UpdateTearPrefab(frame, ref tearCount, true);
					}
					if (i == 0 && j == 0)
					{
						Vector3 tangent = frame.tangent;
						if (rope.startPrefabInstance != null && !rope.Closed)
						{
							rope.PlaceObjectAtCurveFrame(frame, rope.startPrefabInstance, Space.Self, false);
						}
					}
					else if (i == rope.curves.Count - 1 && j == obiList.Count - 1 && rope.endPrefabInstance != null && !rope.Closed)
					{
						rope.PlaceObjectAtCurveFrame(frame, rope.endPrefabInstance, Space.Self, true);
					}
					num2 += uvScale.y * (Vector3.Distance(obiList[j].positionAndRadius, obiList[index].positionAndRadius) / (normalizeV ? rope.SmoothLength : num));
					float num4 = (rope.thicknessFromParticles ? obiList[j].positionAndRadius.w : rope.thickness) * sectionThicknessScale;
					Vector3 vector2 = frame.position - vector;
					vector2.Normalize();
					Vector3 vector3 = Vector3.Cross(frame.tangent, vector2);
					vector3.Normalize();
					vertices.Add(frame.position + vector3 * num4);
					vertices.Add(frame.position - vector3 * num4);
					normals.Add(-vector2);
					normals.Add(-vector2);
					zero = -vector3;
					zero.w = 1f;
					tangents.Add(zero);
					tangents.Add(zero);
					vertColors.Add(obiList[j].color);
					vertColors.Add(obiList[j].color);
					zero2.Set(0f, num2);
					uvs.Add(zero2);
					zero2.Set(1f, num2);
					uvs.Add(zero2);
					if (j < obiList.Count - 1)
					{
						tris.Add(num3 * 2);
						tris.Add(num3 * 2 + 1);
						tris.Add((num3 + 1) * 2);
						tris.Add(num3 * 2 + 1);
						tris.Add((num3 + 1) * 2 + 1);
						tris.Add((num3 + 1) * 2);
					}
					num3++;
				}
			}
			CommitMeshData();
		}

		private void ClearMeshData()
		{
			lineMesh.Clear();
			vertices.Clear();
			normals.Clear();
			tangents.Clear();
			uvs.Clear();
			vertColors.Clear();
			tris.Clear();
		}

		private void CommitMeshData()
		{
			lineMesh.SetVertices(vertices);
			lineMesh.SetNormals(normals);
			lineMesh.SetTangents(tangents);
			lineMesh.SetColors(vertColors);
			lineMesh.SetUVs(0, uvs);
			lineMesh.SetTriangles(tris, 0, true);
		}
	}
}
