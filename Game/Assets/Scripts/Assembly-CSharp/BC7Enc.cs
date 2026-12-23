using System;
using System.Collections.Generic;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Unity.Collections;
using UnityEngine;
using UnityEngine.Rendering;

public static class BC7Enc
{
	private const int THREADS = 1;

	private static string localCacheFolder = Path.GetFullPath("Saved Data/Cache/Local/");

	private static string extension = ".dds";

	private static readonly SemaphoreSlim semaphore = new SemaphoreSlim(1, 1);

	private static SynchronizationContext mainSyncContext;

	private static readonly HashSet<string> saving = new HashSet<string>();

	private static readonly ReaderWriterLockSlim savingLock = new ReaderWriterLockSlim();

	private static CancellationTokenSource encodeCts = new CancellationTokenSource();

	[DllImport("BC7Enc", CallingConvention = CallingConvention.Cdecl)]
	private static extern int encode(IntPtr srcBuffer, int width, int height, IntPtr outBuffer, TextureFormat fmt, int level, bool genMips, int threads);

	public static void AbortAllEncodes()
	{
		CancellationTokenSource cancellationTokenSource = encodeCts;
		encodeCts = new CancellationTokenSource();
		cancellationTokenSource.Cancel();
		cancellationTokenSource.Dispose();
	}

	public static void Encode(RenderTexture rt, bool isTransparent, int compressionLevel, Action<Texture2D> onDone, bool clearTexture = true)
	{
		Encode(rt, isTransparent ? TextureFormat.DXT5 : TextureFormat.DXT1, compressionLevel, onDone, clearTexture);
	}

	public static void Encode(RenderTexture rt, TextureFormat fmt, int compressionLevel, Action<Texture2D> onDone, bool clearTexture = true)
	{
		if (rt == null)
		{
			Action<Texture2D> action = onDone;
			if (action != null)
			{
				action(null);
			}
			return;
		}
		if (mainSyncContext == null)
		{
			mainSyncContext = SynchronizationContext.Current;
		}
		CancellationToken token = encodeCts.Token;
		AsyncGPUReadback.Request(rt, 0, TextureFormat.RGBA32, (AsyncGPUReadbackRequest req) =>
		{
			if (token.IsCancellationRequested)
			{
				if (clearTexture)
				{
					RenderTexture.ReleaseTemporary(rt);
				}
				mainSyncContext.Post((object _) =>
				{
					Action<Texture2D> action2 = onDone;
					if (action2 != null)
					{
						action2(null);
					}
				}, null);
			}
			else if (req.hasError)
			{
				UnityEngine.Debug.LogError("GPU readback error");
				if (clearTexture)
				{
					RenderTexture.ReleaseTemporary(rt);
				}
				mainSyncContext.Post((object _) =>
				{
					Action<Texture2D> action2 = onDone;
					if (action2 != null)
					{
						action2(null);
					}
				}, null);
			}
			else
			{
				NativeArray<byte> data = req.GetData<byte>();
				int width = req.width;
				int height = req.height;
				int num = ((fmt == TextureFormat.DXT1) ? 8 : 16);
				int num2 = 0;
				int num3 = width;
				int num4 = height;
				int mipCount = 1;
				while (true)
				{
					int num5 = (num3 + 3) / 4;
					int num6 = (num4 + 3) / 4;
					num2 += num5 * num6 * num;
					if (num3 == 1 && num4 == 1)
					{
						break;
					}
					num3 = Math.Max(1, num3 >> 1);
					num4 = Math.Max(1, num4 >> 1);
					if (++mipCount >= 32)
					{
						UnityEngine.Debug.LogWarning("BC7Encoder: Too many mipmaps");
						break;
					}
				}
				byte[] srcBuffer = new byte[data.Length];
				data.CopyTo(srcBuffer);
				byte[] outBuffer = new byte[num2];
				if (clearTexture)
				{
					RenderTexture.ReleaseTemporary(rt);
				}
				Task.Run(async () =>
				{
					await semaphore.WaitAsync(token).ConfigureAwait(false);
					try
					{
						if (token.IsCancellationRequested)
						{
							PostResult(onDone, null);
							return;
						}
						if (EncodeWrapper(srcBuffer, width, height, outBuffer, fmt, compressionLevel, mipCount > 1) <= 0)
						{
							PostResult(onDone, null);
							return;
						}
						if (token.IsCancellationRequested)
						{
							PostResult(onDone, null);
							return;
						}
						mainSyncContext.Post((object _) =>
						{
							CreateTexture(outBuffer, width, height, fmt, mipCount > 1, onDone);
						}, null);
					}
					catch (OperationCanceledException)
					{
						PostResult(onDone, null);
					}
					catch (Exception exception)
					{
						UnityEngine.Debug.LogException(exception);
						PostResult(onDone, null);
					}
					finally
					{
						await Task.Delay(167).ConfigureAwait(false);
						semaphore.Release();
					}
				});
			}
		});
	}

	private static void PostResult(Action<Texture2D> onDone, Texture2D texture)
	{
		mainSyncContext.Post((object _) =>
		{
			if (onDone != null)
			{
				onDone(texture);
			}
		}, null);
	}

	private static int EncodeWrapper(byte[] srcBuffer, int width, int height, byte[] outBuffer, TextureFormat fmt, int level, bool genMips)
	{
		if (srcBuffer == null || outBuffer == null)
		{
			throw new ArgumentNullException();
		}
		if (width <= 0 || height <= 0)
		{
			throw new ArgumentException();
		}
		GCHandle gCHandle = GCHandle.Alloc(srcBuffer, GCHandleType.Pinned);
		GCHandle gCHandle2 = GCHandle.Alloc(outBuffer, GCHandleType.Pinned);
		try
		{
			IntPtr srcBuffer2 = gCHandle.AddrOfPinnedObject();
			IntPtr outBuffer2 = gCHandle2.AddrOfPinnedObject();
			return encode(srcBuffer2, width, height, outBuffer2, fmt, level, genMips, 1);
		}
		finally
		{
			if (gCHandle.IsAllocated)
			{
				gCHandle.Free();
			}
			if (gCHandle2.IsAllocated)
			{
				gCHandle2.Free();
			}
		}
	}

	private static void CreateTexture(byte[] buffer, int width, int height, TextureFormat fmt, bool mipChain, Action<Texture2D> onDone)
	{
		Texture2D texture2D = null;
		try
		{
			texture2D = new Texture2D(width, height, fmt, mipChain);
			texture2D.LoadRawTextureData(buffer);
			texture2D.Apply(false);
		}
		catch (Exception exception)
		{
			UnityEngine.Debug.LogException(exception);
			UnityEngine.Object.DestroyImmediate(texture2D);
			texture2D = null;
		}
		if (onDone != null)
		{
			onDone(texture2D);
		}
	}

	public static void SaveDDS(string filename, Texture2D texture, int resInfo = 0, bool clearTexture = true, Action<bool> onDone = null)
	{
		string path = localCacheFolder + filename + extension;
		if (string.IsNullOrEmpty(filename) || texture == null)
		{
			if (clearTexture)
			{
				UnityEngine.Object.Destroy(texture);
			}
			Action<bool> action = onDone;
			if (action != null)
			{
				action(false);
			}
			throw new ArgumentNullException("Empty path or texture.");
		}
		if (IsSaving(path))
		{
			if (clearTexture)
			{
				UnityEngine.Object.Destroy(texture);
			}
			Action<bool> action2 = onDone;
			if (action2 != null)
			{
				action2(true);
			}
			return;
		}
		AddSaving(path);
		string tempPath = Path.Combine(Path.GetDirectoryName(path), Guid.NewGuid().ToString().Substring(0, 8) + ".tmp");
		byte[] srcBuffer = texture.GetRawTextureData();
		int width = texture.width;
		int height = texture.height;
		TextureFormat fmt = texture.format;
		List<int> outOffsets = new List<int>();
		int num = srcBuffer.Length;
		int num2 = width;
		int num3 = height;
		int num4 = 0;
		while (true)
		{
			int mipSize = GetMipSize(num2, num3, texture.format);
			if (mipSize <= 0)
			{
				break;
			}
			int num5 = Math.Min(mipSize, num);
			outOffsets.Add(num4);
			num4 += num5;
			num -= num5;
			if (num <= 0 || (num2 == 1 && num3 == 1))
			{
				break;
			}
			num2 = Math.Max(1, num2 >> 1);
			num3 = Math.Max(1, num3 >> 1);
		}
		int mipCount = outOffsets.Count;
		if (mipCount == 0)
		{
			mipCount = 1;
			outOffsets.Add(0);
		}
		if (clearTexture)
		{
			UnityEngine.Object.Destroy(texture);
		}
		Task.Run(() =>
		{
			try
			{
				using (FileStream output = new FileStream(tempPath, FileMode.Create, FileAccess.Write, FileShare.None))
				{
					using (BinaryWriter binaryWriter = new BinaryWriter(output))
					{
						binaryWriter.Write(new byte[4] { 68, 68, 83, 32 });
						binaryWriter.Write(124u);
						uint num6 = 528391u;
						if (mipCount > 1)
						{
							num6 |= 0x20000;
						}
						binaryWriter.Write(num6);
						binaryWriter.Write((uint)height);
						binaryWriter.Write((uint)width);
						binaryWriter.Write((uint)GetMipSize(width, height, fmt));
						binaryWriter.Write(0u);
						binaryWriter.Write((uint)mipCount);
						for (int i = 0; i < 10; i++)
						{
							binaryWriter.Write(0u);
						}
						binaryWriter.Write((uint)(resInfo & 0xF));
						binaryWriter.Write(32u);
						binaryWriter.Write(4u);
						if (fmt == TextureFormat.DXT1)
						{
							binaryWriter.Write(new byte[4] { 68, 88, 84, 49 });
						}
						else if (fmt == TextureFormat.DXT5)
						{
							binaryWriter.Write(new byte[4] { 68, 88, 84, 53 });
						}
						else
						{
							binaryWriter.Write(new byte[4] { 68, 88, 49, 48 });
						}
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						uint num7 = 4096u;
						if (mipCount > 1)
						{
							num7 |= 0x400008;
						}
						binaryWriter.Write(num7);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						binaryWriter.Write(0u);
						if (fmt == TextureFormat.BC7)
						{
							binaryWriter.Write(99u);
							binaryWriter.Write(3u);
							binaryWriter.Write(0u);
							binaryWriter.Write(1u);
							binaryWriter.Write(0u);
						}
						for (int j = 0; j < mipCount; j++)
						{
							int num8 = outOffsets[j];
							int num9 = ((j + 1 < outOffsets.Count) ? outOffsets[j + 1] : srcBuffer.Length) - num8;
							if (num9 > 0)
							{
								binaryWriter.Write(srcBuffer, num8, num9);
							}
						}
						binaryWriter.Flush();
					}
				}
				if (File.Exists(path))
				{
					File.Delete(path);
				}
				File.Move(tempPath, path);
				Action<bool> action3 = onDone;
				if (action3 != null)
				{
					action3(true);
				}
			}
			catch (Exception exception)
			{
				if (File.Exists(tempPath))
				{
					File.Delete(tempPath);
				}
				UnityEngine.Debug.LogException(exception);
				Action<bool> action4 = onDone;
				if (action4 != null)
				{
					action4(false);
				}
			}
			RemoveSaving(path);
		});
	}

	public static void LoadDDS(string filename, Action<Texture2D> onDone)
	{
		string path = localCacheFolder + filename + extension;
		if (IsSaving(path))
		{
			Task.Run(async () =>
			{
				while (IsSaving(path))
				{
					await Task.Delay(100).ConfigureAwait(false);
				}
				LoadDDS(filename, onDone);
			});
			return;
		}
		if (!File.Exists(path))
		{
			Action<Texture2D> action = onDone;
			if (action != null)
			{
				action(null);
			}
			return;
		}
		if (mainSyncContext == null)
		{
			mainSyncContext = SynchronizationContext.Current;
		}
		long num = 0L;
		try
		{
			num = new FileInfo(path).Length;
		}
		catch
		{
		}
		bool isAsync = num > 8388608;
		if (isAsync)
		{
			Task.Run(() =>
			{
				ReadDDS(path, onDone, isAsync);
			});
		}
		else
		{
			ReadDDS(path, onDone, isAsync);
		}
	}

	private static void ReadDDS(string path, Action<Texture2D> onDone, bool isAsync)
	{
		try
		{
			int height;
			int width;
			uint mipCount;
			TextureFormat fmt;
			byte[] buffer;
			using (FileStream fileStream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read))
			{
				using (BinaryReader binaryReader = new BinaryReader(fileStream))
				{
					byte[] array = binaryReader.ReadBytes(4);
					if (fileStream.Length <= 128 || array == null || array.Length != 4 || array[0] != 68 || array[1] != 68 || array[2] != 83 || array[3] != 32)
					{
						throw new InvalidDataException("Not a DDS file");
					}
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					height = (int)binaryReader.ReadUInt32();
					width = (int)binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					mipCount = Math.Max(binaryReader.ReadUInt32(), 1u);
					for (int i = 0; i < 10; i++)
					{
						binaryReader.ReadUInt32();
					}
					uint num = binaryReader.ReadUInt32();
					int num2 = 2 << (int)(num % 4 + 8);
					int customTextureMaxResolution = Settings.CustomTextureMaxResolution;
					int num3 = (int)(num / 4);
					customTextureMaxResolution = Mathf.Min(customTextureMaxResolution << num3, 2048);
					int num4 = Mathf.Max(width, height, 512);
					if (num4 > customTextureMaxResolution || (num4 < customTextureMaxResolution && num2 > num4))
					{
						if (isAsync)
						{
							mainSyncContext.Post((object _) =>
							{
								Action<Texture2D> action3 = onDone;
								if (action3 != null)
								{
									action3(null);
								}
							}, null);
						}
						else
						{
							Action<Texture2D> action = onDone;
							if (action != null)
							{
								action(null);
							}
						}
						return;
					}
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					string text = Encoding.ASCII.GetString(binaryReader.ReadBytes(4));
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					binaryReader.ReadUInt32();
					bool num5 = text == "DX10";
					uint num6 = 0u;
					if (num5)
					{
						num6 = binaryReader.ReadUInt32();
						binaryReader.ReadUInt32();
						binaryReader.ReadUInt32();
						binaryReader.ReadUInt32();
						binaryReader.ReadUInt32();
					}
					if (!num5)
					{
						if (text == "DXT1")
						{
							fmt = TextureFormat.DXT1;
						}
						else
						{
							if (!(text == "DXT5"))
							{
								throw new InvalidDataException("Unsupported FOURCC: " + text);
							}
							fmt = TextureFormat.DXT5;
						}
					}
					else
					{
						switch (num6)
						{
						case 98u:
						case 99u:
							fmt = TextureFormat.BC7;
							break;
						case 71u:
							fmt = TextureFormat.DXT1;
							break;
						case 77u:
							fmt = TextureFormat.DXT5;
							break;
						default:
							throw new InvalidDataException("Unsupported DXGI format: " + num6);
						}
					}
					long position = fileStream.Position;
					long num7 = fileStream.Length - position;
					buffer = binaryReader.ReadBytes((int)num7);
				}
			}
			if (isAsync)
			{
				mainSyncContext.Post((object _) =>
				{
					CreateTexture(buffer, width, height, fmt, mipCount > 1, onDone);
				}, null);
			}
			else
			{
				CreateTexture(buffer, width, height, fmt, mipCount > 1, onDone);
			}
		}
		catch (Exception exception)
		{
			UnityEngine.Debug.LogException(exception);
			if (isAsync)
			{
				mainSyncContext.Post((object _) =>
				{
					Action<Texture2D> action3 = onDone;
					if (action3 != null)
					{
						action3(null);
					}
				}, null);
			}
			else
			{
				Action<Texture2D> action2 = onDone;
				if (action2 != null)
				{
					action2(null);
				}
			}
		}
	}
	public static Texture2D GenerateColorTexture(Color color, int width, int height, TextureFormat fmt)
	{
		if (width <= 0 || height <= 0)
		{
			throw new ArgumentException("Width and height must be positive.", "width");
		}
		if (fmt != TextureFormat.DXT1 && fmt != TextureFormat.DXT5 && fmt != TextureFormat.BC7)
		{
			throw new ArgumentException("Only DXT1, DXT5 and BC7 are supported.", "fmt");
		}
		byte[] array = new byte[16];
		if (fmt != TextureFormat.BC7)
		{
			int num = Math.Max(0, Math.Min(31, (int)Math.Round(color.r * 31f)));
			int num2 = Math.Max(0, Math.Min(63, (int)Math.Round(color.g * 63f)));
			int num3 = Math.Max(0, Math.Min(31, (int)Math.Round(color.b * 31f)));
			ushort num4 = (ushort)((num << 11) | (num2 << 5) | num3);
			ushort num5 = (ushort)((num4 > 0) ? ((ushort)(num4 - 1)) : 0);
			if (num4 <= num5)
			{
				num4 = (ushort)(num5 + 1);
			}
			byte b = (byte)(num4 & 0xFF);
			byte b2 = (byte)(num4 >> 8);
			byte b3 = (byte)(num5 & 0xFF);
			byte b4 = (byte)(num5 >> 8);
			if (fmt == TextureFormat.DXT1)
			{
				array = new byte[8] { b, b2, b3, b4, 0, 0, 0, 0 };
			}
			else
			{
				int num6 = Math.Max(0, Math.Min(255, (int)Math.Round(color.a * 255f)));
				byte b5 = (byte)num6;
				byte b6 = (byte)Math.Max(0, num6 - 1);
				array = new byte[16]
				{
					b5, b6, 0, 0, 0, 0, 0, 0, b, b2,
					b3, b4, 0, 0, 0, 0
				};
			}
		}
		else
		{
			EncodeWrapper(new byte[4]
			{
				(byte)(color.r * 255f),
				(byte)(color.g * 255f),
				(byte)(color.b * 255f),
				(byte)(color.a * 255f)
			}, 1, 1, array, fmt, 0, false);
		}
		int num7 = 0;
		int num8 = width;
		int num9 = height;
		int num10 = 1;
		while (true)
		{
			int num11 = (num8 + 3) / 4;
			int num12 = (num9 + 3) / 4;
			num7 += num11 * num12;
			if ((num8 == 1 && num9 == 1) || ++num10 >= 32)
			{
				break;
			}
			num8 = Math.Max(1, num8 >> 1);
			num9 = Math.Max(1, num9 >> 1);
		}
		int num13 = ((fmt == TextureFormat.DXT1) ? 8 : 16);
		byte[] array2 = new byte[num7 * num13];
		for (int i = 0; i < num7; i++)
		{
			Buffer.BlockCopy(array, 0, array2, i * num13, num13);
		}
		Texture2D texture2D = new Texture2D(width, height, fmt, true);
		texture2D.LoadRawTextureData(array2);
		texture2D.Apply(false, true);
		return texture2D;
	}

	private static int GetMipSize(int w, int h, TextureFormat fmt)
	{
		int num = (w + 3) / 4;
		int num2 = (h + 3) / 4;
		int num3 = ((fmt == TextureFormat.DXT1) ? 8 : 16);
		return num * num2 * num3;
	}

	private static bool IsSaving(string item)
	{
		savingLock.EnterReadLock();
		try
		{
			return saving.Contains(item);
		}
		finally
		{
			savingLock.ExitReadLock();
		}
	}

	private static void AddSaving(string item)
	{
		savingLock.EnterWriteLock();
		try
		{
			saving.Add(item);
		}
		finally
		{
			savingLock.ExitWriteLock();
		}
	}

	private static bool RemoveSaving(string item)
	{
		savingLock.EnterWriteLock();
		try
		{
			return saving.Remove(item);
		}
		finally
		{
			savingLock.ExitWriteLock();
		}
	}
}
