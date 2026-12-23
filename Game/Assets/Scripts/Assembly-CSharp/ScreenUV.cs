using System;
using System.Collections.Generic;
using UnityEngine;

public class ScreenUV : MonoBehaviour
{
	public class Data
	{
		public Vector3 screenUp = Vector3.zero;

		public Vector3 screenForward = Vector3.zero;

		public Vector3 screenCenter = Vector3.zero;

		public Vector3[] positions = new Vector3[4];

		public int[] corners = new int[4];
	}

	private static Dictionary<Mesh, Data> meshDatabase = new Dictionary<Mesh, Data>();

	[NonSerialized]
	public Data data;

	private Mesh screenMesh;

	private Transform[] markers = new Transform[4];

	private void Awake()
	{
		screenMesh = base.gameObject.GetComponent<MeshFilter>().sharedMesh;
		if (!meshDatabase.TryGetValue(screenMesh, out data))
		{
			data = new Data();
			meshDatabase.Add(screenMesh, data);
			Vector2[] uv = screenMesh.uv;
			for (int i = 0; i < uv.Length; i++)
			{
				if (Vector2.Distance(uv[i], Vector2.up) < Vector2.Distance(uv[data.corners[0]], Vector2.up))
				{
					data.corners[0] = i;
				}
				if (Vector2.Distance(uv[i], Vector2.one) < Vector2.Distance(uv[data.corners[1]], Vector2.one))
				{
					data.corners[1] = i;
				}
				if (Vector2.Distance(uv[i], Vector2.zero) < Vector2.Distance(uv[data.corners[2]], Vector2.zero))
				{
					data.corners[2] = i;
				}
				if (Vector2.Distance(uv[i], Vector2.right) < Vector2.Distance(uv[data.corners[3]], Vector2.right))
				{
					data.corners[3] = i;
				}
			}
			for (int j = 0; j < data.corners.Length; j++)
			{
				data.screenCenter += screenMesh.vertices[data.corners[j]];
				data.screenForward += screenMesh.normals[data.corners[j]];
			}
			data.screenCenter /= 4f;
			data.screenForward /= 4f;
			data.screenUp = Vector3.Normalize((screenMesh.vertices[data.corners[0]] + screenMesh.vertices[data.corners[1]]) / 2f - data.screenCenter);
			data.positions[0] = (screenMesh.vertices[data.corners[0]] + screenMesh.vertices[data.corners[2]]) / 2f;
			data.positions[1] = (screenMesh.vertices[data.corners[1]] + screenMesh.vertices[data.corners[3]]) / 2f;
			data.positions[0] += (data.positions[0] - data.screenCenter) * 0.2f;
			data.positions[1] += (data.positions[1] - data.screenCenter) * 0.2f;
			data.positions[2] = (screenMesh.vertices[data.corners[0]] + screenMesh.vertices[data.corners[1]]) / 2f;
			data.positions[3] = (screenMesh.vertices[data.corners[2]] + screenMesh.vertices[data.corners[3]]) / 2f;
		}
		for (int k = 0; k < markers.Length; k++)
		{
			markers[k] = new GameObject().transform;
			markers[k].position = base.transform.TransformPoint(data.positions[k]);
			markers[k].parent = base.transform;
		}
		markers[0].name = "left_speaker";
		markers[1].name = "right_speaker";
		markers[2].name = "top_bezel";
		markers[3].name = "bottom_bezel";
	}
}
