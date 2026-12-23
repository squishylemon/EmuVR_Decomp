using System.Runtime.InteropServices;

namespace Mirror
{
	[StructLayout(LayoutKind.Auto, CharSet = CharSet.Auto)]
	public class GeneratedNetworkCode
	{
		public static void _WriteNetworkGame_GamesManager(NetworkWriter writer, GamesManager.NetworkGame value)
		{
			writer.WriteString(value.path);
			writer.WriteString(value.name);
			writer.WriteString(value.crc);
			writer.WriteString(value.folder);
			writer.WriteString(value.labelPath);
			writer.WriteString(value.core);
			writer.WriteString(value.media);
			writer.WriteString(value.str);
			writer.WriteSingle(value.aspect);
			writer.WritePackedInt32(value.lightgun);
			writer.WritePackedInt32(value.settings);
		}

		public static GamesManager.NetworkGame _ReadNetworkGame_GamesManager(NetworkReader reader)
		{
			GamesManager.NetworkGame networkGame = new GamesManager.NetworkGame();
			networkGame.path = reader.ReadString();
			networkGame.name = reader.ReadString();
			networkGame.crc = reader.ReadString();
			networkGame.folder = reader.ReadString();
			networkGame.labelPath = reader.ReadString();
			networkGame.core = reader.ReadString();
			networkGame.media = reader.ReadString();
			networkGame.str = reader.ReadString();
			networkGame.aspect = reader.ReadSingle();
			networkGame.lightgun = reader.ReadPackedInt32();
			networkGame.settings = reader.ReadPackedInt32();
			return networkGame;
		}

		public static void _WriteArrayString_None(NetworkWriter writer, string[] value)
		{
			if (value == null)
			{
				writer.WritePackedInt32(-1);
				return;
			}
			int i = value.Length;
			writer.WritePackedInt32(i);
			for (int j = 0; j < value.Length; j++)
			{
				writer.WriteString(value[j]);
			}
		}

		public static string[] _ReadArrayString_None(NetworkReader reader)
		{
			int num = reader.ReadPackedInt32();
			if (num < 0)
			{
				return null;
			}
			string[] array = new string[num];
			for (int i = 0; i < num; i++)
			{
				array[i] = reader.ReadString();
			}
			return array;
		}

		public static void _WriteArraySingle_None(NetworkWriter writer, float[] value)
		{
			if (value == null)
			{
				writer.WritePackedInt32(-1);
				return;
			}
			int i = value.Length;
			writer.WritePackedInt32(i);
			for (int j = 0; j < value.Length; j++)
			{
				writer.WriteSingle(value[j]);
			}
		}

		public static float[] _ReadArraySingle_None(NetworkReader reader)
		{
			int num = reader.ReadPackedInt32();
			if (num < 0)
			{
				return null;
			}
			float[] array = new float[num];
			for (int i = 0; i < num; i++)
			{
				array[i] = reader.ReadSingle();
			}
			return array;
		}
	}
}
