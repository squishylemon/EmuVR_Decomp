using System;
using Mirror;
using UnityEngine;

namespace FlexNetworkTransformsUtils
{
	public static class FlexNetworkTransformSerializers
	{
		public static void WriteTransformSyncData(this NetworkWriter writer, TransformSyncData syncData)
		{
			SyncProperties syncProperties = (SyncProperties)syncData.SyncProperties;
			writer.WriteByte(syncData.SyncProperties);
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Sequenced))
			{
				writer.WriteDouble(syncData.SequenceId);
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Position))
			{
				writer.WriteVector3(syncData.Position);
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Rotation))
			{
				sbyte[] src = new sbyte[4]
				{
					Convert.ToSByte(syncData.Rotation.x * 100f),
					Convert.ToSByte(syncData.Rotation.y * 100f),
					Convert.ToSByte(syncData.Rotation.z * 100f),
					Convert.ToSByte(syncData.Rotation.w * 100f)
				};
				byte[] array = new byte[4];
				Buffer.BlockCopy(src, 0, array, 0, 4);
				writer.WriteBytes(array, 0, 4);
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Scale))
			{
				writer.WriteVector3(syncData.Scale);
			}
		}

		public static TransformSyncData ReadTransformSyncData(this NetworkReader reader)
		{
			SyncProperties syncProperties = (SyncProperties)reader.ReadByte();
			TransformSyncData transformSyncData = new TransformSyncData();
			transformSyncData.SyncProperties = (byte)syncProperties;
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Sequenced))
			{
				transformSyncData.SequenceId = reader.ReadDouble();
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Position))
			{
				transformSyncData.Position = reader.ReadVector3();
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Rotation))
			{
				byte[] src = reader.ReadBytes(4);
				sbyte[] array = new sbyte[4];
				Buffer.BlockCopy(src, 0, array, 0, 4);
				transformSyncData.Rotation = new Quaternion((float)array[0] / 100f, (float)array[1] / 100f, (float)array[2] / 100f, (float)array[3] / 100f);
			}
			if (EnumContains.SyncPropertiesContains(syncProperties, SyncProperties.Scale))
			{
				transformSyncData.Scale = reader.ReadVector3();
			}
			return transformSyncData;
		}
	}
}
