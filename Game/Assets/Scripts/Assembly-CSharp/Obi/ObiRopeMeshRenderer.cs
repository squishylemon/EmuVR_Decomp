using System;
using UnityEngine;

namespace Obi
{
	[ExecuteInEditMode]
	[RequireComponent(typeof(MeshRenderer))]
	[RequireComponent(typeof(MeshFilter))]
	[RequireComponent(typeof(ObiRopeBase))]
	public class ObiRopeMeshRenderer : ObiRopeRendererBase
	{
		public enum Axis
		{
			X = 0,
			Y = 1,
			Z = 2
		}

		[SerializeProperty("SourceMesh")]
		[SerializeField]
		private Mesh mesh;

		[SerializeProperty("SweepAxis")]
		[SerializeField]
		private Axis axis;

		public float volumeScaling;

		public bool stretchWithRope = true;

		public bool spanEntireLength = true;

		[SerializeProperty("Instances")]
		[SerializeField]
		private int instances = 1;

		[SerializeProperty("InstanceSpacing")]
		[SerializeField]
		private float instanceSpacing = 1f;

		public float offset;

		public Vector3 scale = Vector3.one;

		[Range(0f, 1f)]
		public float twistAnchor;

		public float sectionTwist;

		[HideInInspector]
		[SerializeField]
		private float meshSizeAlongAxis = 1f;

		private Vector3[] inputVertices;

		private Vector3[] inputNormals;

		private Vector4[] inputTangents;

		private Vector3[] vertices;

		private Vector3[] normals;

		private Vector4[] tangents;

		private Vector3[] previousPositions = new Vector3[0];

		private int[] orderedVertices = new int[0];

		private ObiRopeBase.CurveFrame frame;

		[NonSerialized]
		[HideInInspector]
		public Mesh deformedMesh;

		public Mesh SourceMesh
		{
			get
			{
				return mesh;
			}
			set
			{
				mesh = value;
				PreprocessInputMesh();
			}
		}

		public Axis SweepAxis
		{
			get
			{
				return axis;
			}
			set
			{
				axis = value;
				PreprocessInputMesh();
			}
		}

		public int Instances
		{
			get
			{
				return instances;
			}
			set
			{
				instances = value;
				PreprocessInputMesh();
			}
		}

		public float InstanceSpacing
		{
			get
			{
				return instanceSpacing;
			}
			set
			{
				instanceSpacing = value;
				PreprocessInputMesh();
			}
		}

		protected override void OnEnable()
		{
			PreprocessInputMesh();
			base.OnEnable();
		}

		protected override void OnDisable()
		{
			base.OnDisable();
			UnityEngine.Object.DestroyImmediate(deformedMesh);
		}

		private void PreprocessInputMesh()
		{
			if (deformedMesh == null)
			{
				deformedMesh = new Mesh();
				deformedMesh.name = "deformedMesh";
				deformedMesh.MarkDynamic();
				GetComponent<MeshFilter>().mesh = deformedMesh;
			}
			deformedMesh.Clear();
			if (this.mesh == null)
			{
				orderedVertices = new int[0];
				return;
			}
			instances = Mathf.Max(0, instances);
			Mesh mesh = new Mesh();
			CombineInstance[] array = new CombineInstance[instances];
			Vector3 zero = Vector3.zero;
			zero[(int)axis] = this.mesh.bounds.extents[(int)axis];
			for (int i = 0; i < instances; i++)
			{
				array[i].mesh = this.mesh;
				array[i].transform = Matrix4x4.TRS(zero, Quaternion.identity, Vector3.one);
				zero[(int)axis] = this.mesh.bounds.extents[(int)axis] + (float)(i + 1) * this.mesh.bounds.size[(int)axis] * instanceSpacing;
			}
			mesh.CombineMeshes(array, true, true);
			inputVertices = mesh.vertices;
			inputNormals = mesh.normals;
			inputTangents = mesh.tangents;
			float[] array2 = new float[inputVertices.Length];
			orderedVertices = new int[inputVertices.Length];
			for (int j = 0; j < array2.Length; j++)
			{
				array2[j] = inputVertices[j][(int)axis];
				orderedVertices[j] = j;
			}
			Array.Sort(array2, orderedVertices);
			deformedMesh.vertices = mesh.vertices;
			deformedMesh.normals = mesh.normals;
			deformedMesh.tangents = mesh.tangents;
			deformedMesh.uv = mesh.uv;
			deformedMesh.uv2 = mesh.uv2;
			deformedMesh.uv3 = mesh.uv3;
			deformedMesh.uv4 = mesh.uv4;
			deformedMesh.colors = mesh.colors;
			deformedMesh.triangles = mesh.triangles;
			vertices = deformedMesh.vertices;
			normals = deformedMesh.normals;
			tangents = deformedMesh.tangents;
			meshSizeAlongAxis = mesh.bounds.size[(int)axis];
			UnityEngine.Object.DestroyImmediate(mesh);
		}

		public override void UpdateRenderer(object sender, EventArgs e)
		{
			if (mesh == null)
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
			if (rope.curves.Count == 0)
			{
				return;
			}
			ObiList<ObiRopeBase.CurveSection> obiList = rope.curves[0];
			if (obiList.Count < 2)
			{
				return;
			}
			float num = (stretchWithRope ? (rope.SmoothLength / rope.RestLength) : 1f);
			float num2 = Mathf.Clamp(1f + volumeScaling * (1f / Mathf.Max(num, 0.01f) - 1f), 0.01f, 2f);
			Vector3 vector = scale;
			if (spanEntireLength)
			{
				vector[(int)axis] = rope.RestLength / meshSizeAlongAxis;
			}
			float num3 = 0f;
			float num4 = 0f;
			int num5 = 0;
			int index = 1;
			int index2 = 0;
			Vector3 vector2 = obiList[index].positionAndRadius - obiList[num5].positionAndRadius;
			Vector3 vector3 = obiList[num5].positionAndRadius - obiList[index2].positionAndRadius;
			Vector3 normalized = (vector2 + vector3).normalized;
			float magnitude = vector2.magnitude;
			if (frame == null)
			{
				frame = new ObiRopeBase.CurveFrame();
			}
			frame.Reset();
			frame.SetTwistAndTangent((0f - sectionTwist) * (float)rope.SmoothSections * twistAnchor, normalized);
			frame.position = obiList[num5].positionAndRadius;
			Matrix4x4 matrix4x = default(Matrix4x4);
			int num6 = (int)axis % 3 * 4;
			int num7 = (int)(axis + 1) % 3 * 4;
			int num8 = (int)(axis + 2) % 3 * 4;
			matrix4x[num6] = frame.tangent[0];
			matrix4x[num6 + 1] = frame.tangent[1];
			matrix4x[num6 + 2] = frame.tangent[2];
			matrix4x[num7] = frame.normal[0];
			matrix4x[num7 + 1] = frame.normal[1];
			matrix4x[num7 + 2] = frame.normal[2];
			matrix4x[num8] = frame.binormal[0];
			matrix4x[num8 + 1] = frame.binormal[1];
			matrix4x[num8 + 2] = frame.binormal[2];
			for (int j = 0; j < orderedVertices.Length; j++)
			{
				int num9 = orderedVertices[j];
				float num10 = inputVertices[num9][(int)axis] * vector[(int)axis] + offset;
				num4 += (num10 - num3) * num;
				num3 = num10;
				while (num4 > magnitude && magnitude > Mathf.Epsilon)
				{
					num4 -= magnitude;
					num5 = Mathf.Min(num5 + 1, obiList.Count - 1);
					index = Mathf.Min(num5 + 1, obiList.Count - 1);
					index2 = Mathf.Max(num5 - 1, 0);
					magnitude = ((Vector3)(obiList[index].positionAndRadius - obiList[num5].positionAndRadius)).magnitude;
					frame.Transport(obiList[num5], sectionTwist);
					matrix4x[num6] = frame.tangent[0];
					matrix4x[num6 + 1] = frame.tangent[1];
					matrix4x[num6 + 2] = frame.tangent[2];
					matrix4x[num7] = frame.normal[0];
					matrix4x[num7 + 1] = frame.normal[1];
					matrix4x[num7 + 2] = frame.normal[2];
					matrix4x[num8] = frame.binormal[0];
					matrix4x[num8 + 1] = frame.binormal[1];
					matrix4x[num8 + 2] = frame.binormal[2];
				}
				float num11 = (rope.thicknessFromParticles ? obiList[num5].positionAndRadius.w : rope.thickness);
				Vector3 vector4 = Vector3.Scale(inputVertices[num9], vector * num11 * num2);
				vector4[(int)axis] = num4;
				vertices[num9] = frame.position + matrix4x.MultiplyVector(vector4);
				normals[num9] = matrix4x.MultiplyVector(inputNormals[num9]);
				tangents[num9] = matrix4x * inputTangents[num9];
				tangents[num9].w = inputTangents[num9].w;
			}
			CommitMeshData();
		}

		private void CommitMeshData()
		{
			deformedMesh.vertices = vertices;
			deformedMesh.normals = normals;
			deformedMesh.tangents = tangents;
			deformedMesh.RecalculateBounds();
		}
	}
}
