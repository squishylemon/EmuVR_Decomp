using System;
using System.Collections;
using System.Collections.Generic;
using Obi;
using UnityEngine;

public class Cable : MonoBehaviour
{
	private static GameObject cablePrefab;

	private static ObiSolver solver;

	private static int phase = 1;

	private static float pathfindResolution = 0.01f;

	private static int pathfindLimit = 100;

	private ObiRope rope;

	private ObiCurve path;

	private ObiRopeCursor cursor;

	private Transform startPoint;

	private Transform endPoint;

	private ObiParticleHandle startHandle;

	private ObiParticleHandle endHandle;

	private int particleCount = 70;

	private float thickness = 0.003f;

	private float length = 1f;

	private bool manual;

	private Vector3[] manualPath;

	private bool blockedSocket;

	private WaitForSecondsRealtime shrinkCableWait = new WaitForSecondsRealtime(0.005f);

	private void Start()
	{
		rope = GetComponent<ObiRope>();
		path = GetComponent<ObiCurve>();
		cursor = GetComponent<ObiRopeCursor>();
		if (startPoint != null && endPoint != null)
		{
			StartCoroutine(ResetCable());
		}
	}

	public static Cable CreateCable(Transform startPoint, Transform endPoint, bool manual = false)
	{
		if (cablePrefab == null)
		{
			cablePrefab = Resources.Load<GameObject>("Cable");
		}
		if (solver == null)
		{
			solver = UnityEngine.Object.FindObjectOfType<ObiSolver>() ?? UnityEngine.Object.Instantiate(Resources.Load<GameObject>("CableContainer")).GetComponent<ObiSolver>();
			if (GameManager.isHeadless)
			{
				solver.enabled = false;
			}
		}
		GameObject obj = UnityEngine.Object.Instantiate(cablePrefab, solver.transform);
		obj.GetComponent<Renderer>().enabled = false;
		Cable component = obj.GetComponent<Cable>();
		component.startPoint = startPoint;
		component.endPoint = endPoint;
		component.manual = manual;
		return component;
	}

	public void DeleteCable()
	{
		UnityEngine.Object.Destroy(startHandle);
		UnityEngine.Object.Destroy(endHandle);
		UnityEngine.Object.Destroy(base.gameObject);
	}

	private IEnumerator ResetCable()
	{
		Vector3 vector = rope.transform.InverseTransformPoint(startPoint.position);
		Vector3 localEnd = rope.transform.InverseTransformPoint(endPoint.position);
		Vector3 direction = (localEnd - vector).normalized * 0.02f;
		path.controlPoints.Clear();
		AddControlPoint(vector);
		AddControlPoint(vector + direction);
		if (manual)
		{
			CablePlug originPlug = startPoint.GetComponent<CablePlug>();
			if ((bool)originPlug)
			{
				originPlug.isLoadingManual = true;
			}
			yield return StartCoroutine(Pathfinder(startPoint, endPoint));
			if (blockedSocket)
			{
				yield return StartCoroutine(UnblockSockets());
				yield return StartCoroutine(Pathfinder(startPoint, endPoint));
			}
			if (manualPath == null)
			{
				manualPath = new Vector3[2] { startPoint.position, endPoint.position };
			}
			if ((bool)originPlug)
			{
				originPlug.isLoadingManual = false;
			}
			for (int i = 0; i < manualPath.Length; i++)
			{
				AddControlPoint(rope.transform.InverseTransformPoint(manualPath[i]));
			}
		}
		else
		{
			Vector3 vector2 = (vector + localEnd) / 2f;
			AddControlPoint(vector2 + Vector3.one * 0.02f);
			AddControlPoint(vector2 - Vector3.one * 0.02f);
		}
		AddControlPoint(localEnd - direction);
		AddControlPoint(localEnd);
		if (GameManager.isHeadless)
		{
			yield break;
		}
		path.RecalculateSplineLenght(1E-05f, 7);
		rope.resolution = thickness * (float)particleCount * 16f / length;
		if (path.Length < length)
		{
			int num = Mathf.CeilToInt(path.Length / thickness * rope.resolution / 16f);
			int num2 = Mathf.CeilToInt(length / thickness * rope.resolution / 16f);
			rope.pooledParticles = Math.Max(num2 - num, 0) + 20;
		}
		rope.Solver = solver;
		yield return StartCoroutine(rope.GeneratePhysicRepresentationForMesh());
		if (!rope.AddToSolver(null))
		{
			rope.GetComponent<ObiRopeExtrudedRenderer>().sectionThicknessScale = 0.06f;
			yield return StartCoroutine(rope.GeneratePhysicRepresentationForMesh());
			GetComponent<Renderer>().enabled = true;
			yield break;
		}
		phase++;
		Vector3 vector3 = Vector3.one * thickness;
		for (int j = 0; j < rope.principalRadii.Length; j++)
		{
			rope.principalRadii[j] = vector3;
			rope.phases[j] = phase;
		}
		rope.PushDataToSolver(ParticleData.PHASES | ParticleData.PRINCIPAL_RADII);
		ObiDistanceConstraintBatch firstBatch = rope.DistanceConstraints.GetFirstBatch();
		int num3 = firstBatch.springIndices[(firstBatch.ConstraintCount - 1) * 2 + 1];
		startHandle = startPoint.GetComponent<ObiParticleHandle>() ?? startPoint.gameObject.AddComponent<ObiParticleHandle>();
		startHandle.Actor = rope;
		startHandle.AddParticle(0, startPoint.position, Quaternion.identity, rope.invMasses[0], 0f);
		startHandle.AddParticle(1, startPoint.position + startPoint.forward * 0.015f, Quaternion.identity, rope.invMasses[0], 0f);
		endHandle = endPoint.GetComponent<ObiParticleHandle>() ?? endPoint.gameObject.AddComponent<ObiParticleHandle>();
		endHandle.Actor = rope;
		endHandle.AddParticle(num3, endPoint.position, Quaternion.identity, rope.invMasses[0], 0f);
		endHandle.AddParticle(num3 - 1, endPoint.position + endPoint.forward * 0.015f, Quaternion.identity, rope.invMasses[0], 0f);
		GetComponent<Renderer>().enabled = true;
		if (rope.RestLength > length)
		{
			for (int k = 0; k < 100; k++)
			{
				cursor.normalizedCoord = (float)k * 0.01f;
				cursor.ChangeLength(Mathf.Lerp(rope.RestLength, length, (float)k * 0.01f));
				yield return shrinkCableWait;
			}
		}
		cursor.normalizedCoord = 0.5f;
		cursor.ChangeLength(length);
	}

	private void AddControlPoint(Vector3 point)
	{
		path.controlPoints.Add(new ObiCurve.ControlPoint(point, Vector3.zero, Vector3.zero, Vector3.zero, ObiCurve.ControlPoint.BezierCPMode.Aligned));
	}

	private IEnumerator UnblockSockets()
	{
		GameObject[] clones = new GameObject[2];
		Transform[] array = new Transform[2] { startPoint, endPoint };
		Vector3[] startPositions = new Vector3[2];
		for (int i = 0; i < 2; i++)
		{
			clones[i] = new GameObject("CablePlugCollider");
			clones[i].SetActive(false);
			clones[i].transform.parent = array[i].transform.parent;
			clones[i].transform.localPosition = Vector3.zero;
			clones[i].transform.localRotation = Quaternion.identity;
			clones[i].transform.localScale = Vector3.one;
			CapsuleCollider component = array[i].GetComponent<CapsuleCollider>();
			CapsuleCollider capsuleCollider = clones[i].AddComponent<CapsuleCollider>();
			capsuleCollider.radius = component.radius;
			capsuleCollider.height = component.height;
			capsuleCollider.direction = component.direction;
			startPositions[i] = new Vector3(0f, 0f, component.height * -0.7f);
			clones[i].transform.localPosition = startPositions[i];
			clones[i].SetActive(true);
		}
		int frames = 20;
		for (int j = 0; j <= frames; j++)
		{
			float t = Mathf.Sin((float)j / (float)frames * ((float)Math.PI / 2f));
			clones[0].transform.localPosition = Vector3.Lerp(startPositions[0], Vector3.zero, t);
			clones[1].transform.localPosition = Vector3.Lerp(startPositions[1], Vector3.zero, t);
			yield return null;
		}
		for (int k = 0; k < 2; k++)
		{
			UnityEngine.Object.DestroyImmediate(clones[k]);
		}
	}

	private IEnumerator Pathfinder(Transform begin, Transform end)
	{
		Transform[] plugs = new Transform[2] { begin, end };
		Stack<Vector3>[][] nodes = new Stack<Vector3>[2][];
		Stack<Vector3>[][] cells = new Stack<Vector3>[2][];
		Vector3[][][] directions = new Vector3[2][][];
		for (int i = 0; i < plugs.Length; i++)
		{
			directions[i] = new Vector3[5][]
			{
				new Vector3[3]
				{
					-plugs[i].forward,
					plugs[i].right,
					plugs[i].forward
				},
				new Vector3[3]
				{
					-plugs[i].forward,
					-plugs[i].right,
					plugs[i].forward
				},
				new Vector3[3]
				{
					plugs[i].forward,
					plugs[i].up,
					-plugs[i].forward
				},
				new Vector3[3]
				{
					plugs[i].right,
					plugs[i].forward,
					-plugs[i].right
				},
				new Vector3[3]
				{
					-plugs[i].right,
					plugs[i].forward,
					plugs[i].right
				}
			};
			for (int j = 0; j < directions[i].Length; j++)
			{
				for (int k = 0; k < directions[i][j].Length; k++)
				{
					directions[i][j][k] *= pathfindResolution;
				}
			}
		}
		int axisCount = directions[0].Length;
		Vector3[][] previousPosition = new Vector3[plugs.Length][];
		int[][] previousDirection = new int[plugs.Length][];
		for (int l = 0; l < plugs.Length; l++)
		{
			nodes[l] = new Stack<Vector3>[axisCount];
			cells[l] = new Stack<Vector3>[axisCount];
			previousPosition[l] = new Vector3[axisCount];
			previousDirection[l] = new int[axisCount];
			for (int m = 0; m < axisCount; m++)
			{
				nodes[l][m] = new Stack<Vector3>();
				cells[l][m] = new Stack<Vector3>();
				cells[l][m].Push(plugs[l].position + plugs[l].forward * pathfindResolution * 2f);
				previousPosition[l][m] = Vector3.zero;
				previousDirection[l][m] = -1;
			}
		}
		float startTime = Time.realtimeSinceStartup;
		int[] tries = new int[2];
		blockedSocket = false;
		for (int n = 0; n < pathfindLimit; n++)
		{
			for (int plugIndex = 0; plugIndex < plugs.Length; plugIndex++)
			{
				for (int axis = 0; axis < axisCount; axis++)
				{
					if (tries[plugIndex] > axisCount + 1)
					{
						blockedSocket = true;
						yield break;
					}
					tries[plugIndex]++;
					Vector3 currentPosition = cells[plugIndex][axis].Peek();
					for (int direction = 0; direction < directions.Length; direction++)
					{
						if (Time.realtimeSinceStartup - startTime > 0.009f)
						{
							startTime = Time.realtimeSinceStartup;
							yield return null;
						}
						Vector3 vector = currentPosition + directions[plugIndex][axis][direction];
						if (!(vector != previousPosition[plugIndex][axis]) || Physics.CheckSphere(vector, pathfindResolution, LayerDatabase.Instance.CableCollision, QueryTriggerInteraction.Ignore))
						{
							continue;
						}
						tries[plugIndex] = 0;
						if (previousDirection[plugIndex][axis] != direction)
						{
							previousDirection[plugIndex][axis] = direction;
							nodes[plugIndex][axis].Push(cells[plugIndex][axis].Peek());
						}
						if (GameManager.isHeadless)
						{
							break;
						}
						cells[plugIndex][axis].Push(vector);
						if (plugIndex != 0)
						{
							break;
						}
						for (int num = 0; num < axisCount; num++)
						{
							foreach (Vector3 item in cells[1][num])
							{
								if (Physics.Linecast(vector, item, LayerDatabase.Instance.CableCollision, QueryTriggerInteraction.Ignore))
								{
									continue;
								}
								Vector3[] array = new Vector3[2] { vector, item };
								int[] array2 = new int[2] { axis, num };
								List<Vector3> list = new List<Vector3>();
								foreach (Vector3 item2 in nodes[0][array2[0]])
								{
									list.Add(item2);
								}
								list.Reverse();
								list.Add(array[0]);
								list.Add(array[1]);
								foreach (Vector3 item3 in nodes[1][array2[1]])
								{
									list.Add(item3);
								}
								manualPath = list.ToArray();
								yield break;
							}
						}
						break;
					}
					previousPosition[plugIndex][axis] = currentPosition;
				}
			}
		}
		yield return null;
	}
}
