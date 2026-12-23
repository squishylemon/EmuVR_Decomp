using System;
using UnityEngine;

namespace FlexNetworkTransformsUtils
{
	[Serializable]
	public class TransformSyncData
	{
		public byte SyncProperties;

		public Vector3 Position;

		public Quaternion Rotation;

		public Vector3 Scale;

		public double SequenceId = -1.0;

		public float TransitionRate;

		public TransformSyncData()
		{
		}

		public TransformSyncData(byte syncProperties, double sequenceId, Vector3 position, Quaternion rotation, Vector3 scale)
		{
			SyncProperties = syncProperties;
			SequenceId = sequenceId;
			Position = position;
			Rotation = rotation;
			Scale = scale;
		}
	}
}
