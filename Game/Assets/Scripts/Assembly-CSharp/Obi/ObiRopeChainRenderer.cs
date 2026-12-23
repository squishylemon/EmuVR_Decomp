using System;
using System.Collections.Generic;
using UnityEngine;

namespace Obi
{
	[RequireComponent(typeof(ObiRopeBase))]
	public class ObiRopeChainRenderer : ObiRopeRendererBase
	{
		[HideInInspector]
		public List<GameObject> linkInstances;

		[SerializeProperty("RandomizeLinks")]
		[SerializeField]
		private bool randomizeLinks;

		public Vector3 linkScale = Vector3.one;

		public List<GameObject> linkPrefabs = new List<GameObject>();

		[Range(0f, 1f)]
		public float twistAnchor;

		public float sectionTwist;

		private ObiRopeBase.CurveFrame frame;

		public bool RandomizeLinks
		{
			get
			{
				return randomizeLinks;
			}
			set
			{
				if (value != randomizeLinks)
				{
					randomizeLinks = value;
					CreateChainLinkInstances();
				}
			}
		}

		protected override void Awake()
		{
			base.Awake();
			ClearChainLinkInstances();
		}

		protected override void OnDisable()
		{
			base.OnDisable();
			ClearChainLinkInstances();
		}

		public void ClearChainLinkInstances()
		{
			if (linkInstances == null)
			{
				return;
			}
			for (int i = 0; i < linkInstances.Count; i++)
			{
				if (linkInstances[i] != null)
				{
					UnityEngine.Object.DestroyImmediate(linkInstances[i]);
				}
			}
			linkInstances.Clear();
		}

		public void CreateChainLinkInstances()
		{
			ClearChainLinkInstances();
			if (linkPrefabs.Count <= 0)
			{
				return;
			}
			for (int i = 0; i < rope.TotalParticles; i++)
			{
				int index = (randomizeLinks ? UnityEngine.Random.Range(0, linkPrefabs.Count) : (i % linkPrefabs.Count));
				GameObject gameObject = null;
				if (linkPrefabs[index] != null)
				{
					gameObject = UnityEngine.Object.Instantiate(linkPrefabs[index]);
					gameObject.transform.SetParent(rope.transform, false);
					gameObject.hideFlags = HideFlags.HideAndDontSave;
					gameObject.SetActive(false);
				}
				linkInstances.Add(gameObject);
			}
		}

		public override void UpdateRenderer(object sender, EventArgs e)
		{
			if (linkPrefabs.Count == 0)
			{
				return;
			}
			if (linkInstances == null || linkInstances.Count < rope.TotalParticles)
			{
				CreateChainLinkInstances();
			}
			int structuralConstraintCount = rope.GetStructuralConstraintCount();
			if (frame == null)
			{
				frame = new ObiRopeBase.CurveFrame();
			}
			frame.Reset();
			frame.SetTwist((0f - sectionTwist) * (float)structuralConstraintCount * twistAnchor);
			int num = -1;
			int tearCount = 0;
			for (int i = 0; i < structuralConstraintCount; i++)
			{
				int particleIndex = -1;
				int particleIndex2 = -1;
				rope.GetStructuralConstraintParticles(i, ref particleIndex, ref particleIndex2);
				Vector3 particlePosition = rope.GetParticlePosition(particleIndex);
				Vector3 particlePosition2 = rope.GetParticlePosition(particleIndex2);
				Vector3 vector = particlePosition2 - particlePosition;
				Vector3 normalized = vector.normalized;
				if (i > 0 && particleIndex != num)
				{
					rope.UpdateTearPrefab(frame, ref tearCount, false);
					frame.Reset();
				}
				rope.TransportFrame(frame, new ObiRopeBase.CurveSection(particlePosition2, normalized, rope.GetParticleOrientation(particleIndex) * Vector3.up, Color.white), sectionTwist);
				if (i > 0 && particleIndex != num)
				{
					frame.position = particlePosition;
					rope.UpdateTearPrefab(frame, ref tearCount, false);
				}
				if (!rope.Closed)
				{
					if (i == 0 && rope.startPrefabInstance != null)
					{
						rope.PlaceObjectAtCurveFrame(frame, rope.startPrefabInstance, Space.World, false);
					}
					else if (i == structuralConstraintCount - 1 && rope.endPrefabInstance != null)
					{
						frame.position = particlePosition2;
						rope.PlaceObjectAtCurveFrame(frame, rope.endPrefabInstance, Space.World, true);
					}
				}
				if (linkInstances[i] != null)
				{
					linkInstances[i].SetActive(true);
					Transform obj = linkInstances[i].transform;
					obj.position = particlePosition + vector * 0.5f;
					obj.localScale = (rope.thicknessFromParticles ? (rope.principalRadii[particleIndex][0] / rope.thickness * linkScale) : linkScale);
					obj.rotation = Quaternion.LookRotation(normalized, frame.normal);
				}
				num = particleIndex2;
			}
			for (int j = structuralConstraintCount; j < linkInstances.Count; j++)
			{
				if (linkInstances[j] != null)
				{
					linkInstances[j].SetActive(false);
				}
			}
		}
	}
}
