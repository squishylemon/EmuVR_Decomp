using System;
using System.Collections.Generic;
using UnityEngine;

namespace Obi
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(MeshRenderer))]
	[RequireComponent(typeof(MeshFilter))]
	[RequireComponent(typeof(ObiRopeBase))]
	public class ObiRopeExtrudedRenderer : ObiRopeRendererBase
	{
		private List<Vector3> vertices = new List<Vector3>();

		private List<Vector3> normals = new List<Vector3>();

		private List<Vector4> tangents = new List<Vector4>();

		private List<Vector2> uvs = new List<Vector2>();

		private List<Color> vertColors = new List<Color>();

		private List<int> tris = new List<int>();

		private Vector3[] previousPositions = new Vector3[0];

		private ObiRopeBase.CurveFrame frame;

		[NonSerialized]
		[HideInInspector]
		public Mesh extrudedMesh;

		[Range(0f, 1f)]
		public float uvAnchor;

		public Vector2 uvScale = Vector2.one;

		public bool normalizeV = true;

		public ObiRopeSection section;

		public float sectionTwist;

		public float sectionThicknessScale = 0.8f;

		protected override void OnEnable()
		{
			CreateMeshIfNeeded();
			base.OnEnable();
		}

		protected override void OnDisable()
		{
			base.OnDisable();
			UnityEngine.Object.DestroyImmediate(extrudedMesh);
		}

		private void CreateMeshIfNeeded()
		{
			if (extrudedMesh == null)
			{
				extrudedMesh = new Mesh();
				extrudedMesh.name = "extrudedMesh";
				extrudedMesh.MarkDynamic();
				GetComponent<MeshFilter>().mesh = extrudedMesh;
			}
		}

		public override void UpdateRenderer(object sender, EventArgs e)
		{
			if (section == null || extrudedMesh == null)
			{
				return;
			}
			bool flag = false;
			if (previousPositions.Length != rope.positions.Length)
			{
				flag = true;
				previousPositions = new Vector3[rope.positions.Length];
			}
			else
			{
				for (int i = 0; i < rope.positions.Length; i++)
				{
					Vector3 particlePosition = rope.GetParticlePosition(i);
					if (previousPositions[i] != particlePosition)
					{
						previousPositions[i] = particlePosition;
						flag = true;
					}
				}
			}
			if (!flag)
			{
				return;
			}
			rope.SmoothCurvesFromParticles();
			CreateMeshIfNeeded();
			ClearMeshData();
			float num = rope.SmoothLength / rope.RestLength;
			int segments = section.Segments;
			int num2 = segments + 1;
			float num3 = (0f - uvScale.y) * rope.RestLength * uvAnchor;
			int num4 = 0;
			int tearCount = 0;
			if (frame == null)
			{
				frame = new ObiRopeBase.CurveFrame();
			}
			frame.Reset();
			frame.SetTwist((0f - sectionTwist) * (float)rope.SmoothSections * uvAnchor);
			Vector3 forward = Vector3.forward;
			Vector4 zero = Vector4.zero;
			Vector2 zero2 = Vector2.zero;
			for (int j = 0; j < rope.curves.Count; j++)
			{
				ObiList<ObiRopeBase.CurveSection> obiList = rope.curves[j];
				frame.Reset();
				for (int k = 0; k < obiList.Count; k++)
				{
					int index = Mathf.Max(k - 1, 0);
					rope.TransportFrame(frame, obiList[k], sectionTwist);
					if (j > 0 && k == 0)
					{
						rope.UpdateTearPrefab(frame, ref tearCount, false);
					}
					if (j < rope.curves.Count - 1 && k == obiList.Count - 1)
					{
						rope.UpdateTearPrefab(frame, ref tearCount, true);
					}
					if (j == 0 && k == 0)
					{
						Vector3 tangent = frame.tangent;
						if (rope.startPrefabInstance != null && !rope.Closed)
						{
							rope.PlaceObjectAtCurveFrame(frame, rope.startPrefabInstance, Space.Self, false);
						}
					}
					else if (j == rope.curves.Count - 1 && k == obiList.Count - 1 && rope.endPrefabInstance != null && !rope.Closed)
					{
						rope.PlaceObjectAtCurveFrame(frame, rope.endPrefabInstance, Space.Self, true);
					}
					num3 += uvScale.y * (Vector3.Distance(obiList[k].positionAndRadius, obiList[index].positionAndRadius) / (normalizeV ? rope.SmoothLength : num));
					float num5 = (rope.thicknessFromParticles ? obiList[k].positionAndRadius.w : rope.thickness) * sectionThicknessScale;
					for (int l = 0; l <= segments; l++)
					{
						vertices.Add(frame.position + (section.vertices[l].x * frame.normal + section.vertices[l].y * frame.binormal) * num5);
						normals.Add(vertices[vertices.Count - 1] - frame.position);
						zero = -Vector3.Cross(normals[normals.Count - 1], frame.tangent);
						zero.w = 1f;
						tangents.Add(zero);
						vertColors.Add(obiList[k].color);
						zero2.Set((float)l / (float)segments * uvScale.x, num3);
						uvs.Add(zero2);
						if (l < segments && k < obiList.Count - 1)
						{
							tris.Add(num4 * num2 + l);
							tris.Add(num4 * num2 + (l + 1));
							tris.Add((num4 + 1) * num2 + l);
							tris.Add(num4 * num2 + (l + 1));
							tris.Add((num4 + 1) * num2 + (l + 1));
							tris.Add((num4 + 1) * num2 + l);
						}
					}
					num4++;
				}
			}
			CommitMeshData();
		}

		private void ClearMeshData()
		{
			extrudedMesh.Clear();
			vertices.Clear();
			normals.Clear();
			tangents.Clear();
			uvs.Clear();
			vertColors.Clear();
			tris.Clear();
		}

		private void CommitMeshData()
		{
			extrudedMesh.SetVertices(vertices);
			extrudedMesh.SetNormals(normals);
			extrudedMesh.SetTangents(tangents);
			extrudedMesh.SetColors(vertColors);
			extrudedMesh.SetUVs(0, uvs);
			extrudedMesh.SetTriangles(tris, 0, true);
		}
	}
}
