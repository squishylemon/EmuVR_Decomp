using System;
using Dissonance.Datastructures;
using Dissonance.Extensions;
using JetBrains.Annotations;
using Mirror;

namespace Dissonance.Integrations.MirrorIgnorance
{
	internal struct DissonanceNetworkMessage : IMessageBase, IDisposable
	{
		private const int BufferLength = 1024;

		private static readonly ConcurrentPool<byte[]> SerializationBuffers = new ConcurrentPool<byte[]>(8, () => new byte[1024]);

		public ArraySegment<byte> Data;

		public DissonanceNetworkMessage(ArraySegment<byte> packet)
		{
			Data = ArraySegmentExtensions.CopyTo(packet, SerializationBuffers.Get());
		}

		public void Deserialize([NotNull] NetworkReader reader)
		{
			byte[] array = SerializationBuffers.Get();
			ushort num = reader.ReadUInt16();
			for (int i = 0; i < num; i++)
			{
				array[i] = reader.ReadByte();
			}
			Data = new ArraySegment<byte>(array, 0, num);
		}

		public void Serialize([NotNull] NetworkWriter writer)
		{
			writer.WriteUInt16((ushort)Data.Count);
			writer.WriteBytes(Data.Array, Data.Offset, Data.Count);
			SerializationBuffers.Put(Data.Array);
		}

		public void Dispose()
		{
			byte[] array = Data.Array;
			if (array != null && array.Length == 1024)
			{
				SerializationBuffers.Put(array);
				Data = new ArraySegment<byte>(Array.Empty<byte>(), 0, 0);
			}
		}
	}
}
