using System;
using System.IO;
using System.Threading.Tasks;
using UnityEngine;

public class CRC32
{
	private static readonly uint[] table;

	private const int CHUNK_SIZE = 4194304;

	private uint hash = uint.MaxValue;

	public float progress;

	public bool isDone;

	public bool isError;

	public string result = string.Empty;

	static CRC32()
	{
		table = new uint[256];
		for (uint num = 0u; num < table.Length; num++)
		{
			uint num2 = num;
			for (int i = 0; i < 8; i++)
			{
				num2 = (((num2 & 1) != 1) ? (num2 >> 1) : ((num2 >> 1) ^ 0xEDB88320u));
			}
			table[num] = num2;
		}
	}

	public static CRC32 ComputeHashAsync(string path)
	{
		try
		{
			return ComputeHashAsync(File.ReadAllBytes(path));
		}
		catch (Exception ex)
		{
			Debug.Log("Checksum error: " + ex.Message);
			return new CRC32
			{
				progress = 1f,
				isDone = true,
				isError = true
			};
		}
	}

	public static CRC32 ComputeHashAsync(byte[] buffer)
	{
		CRC32 crc = new CRC32();
		Task.Run(() =>
		{
			int num = buffer.Length;
			int num2 = 0;
			while (num2 < num)
			{
				crc.hash = (crc.hash >> 8) ^ table[(crc.hash ^ buffer[num2++]) & 0xFF];
				if ((num2 & 0x3FFFF) == 0)
				{
					crc.progress = (float)num2 / (float)num;
				}
			}
			crc.result = (~crc.hash).ToString("x8");
			crc.progress = 1f;
			crc.isDone = true;
		});
		return crc;
	}

	public static string ComputeHash(string path)
	{
		try
		{
			return ComputeHash(File.ReadAllBytes(path));
		}
		catch (Exception ex)
		{
			Debug.Log("Checksum error: " + ex.Message);
			return null;
		}
	}

	public static string ComputeHash(byte[] buffer)
	{
		CRC32 cRC = new CRC32();
		int num = buffer.Length;
		int num2 = 0;
		while (num2 < num)
		{
			cRC.hash = (cRC.hash >> 8) ^ table[(cRC.hash ^ buffer[num2++]) & 0xFF];
		}
		return (~cRC.hash).ToString("x8");
	}
}
