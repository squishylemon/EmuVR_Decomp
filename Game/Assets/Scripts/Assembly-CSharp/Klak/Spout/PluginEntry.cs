using System;
using System.Runtime.InteropServices;
using UnityEngine;
using UnityEngine.Rendering;

namespace Klak.Spout
{
	internal static class PluginEntry
	{
		internal enum Event
		{
			Update = 0,
			Dispose = 1
		}

		internal static bool IsAvailable
		{
			get
			{
				return SystemInfo.graphicsDeviceType == GraphicsDeviceType.Direct3D11;
			}
		}

		[DllImport("KlakSpout")]
		internal static extern IntPtr GetRenderEventFunc();

		[DllImport("KlakSpout")]
		internal static extern IntPtr CreateSender(string name, int width, int height);

		[DllImport("KlakSpout")]
		internal static extern IntPtr CreateReceiver(string name);

		[DllImport("KlakSpout")]
		internal static extern IntPtr GetTexturePointer(IntPtr ptr);

		[DllImport("KlakSpout")]
		internal static extern int GetTextureWidth(IntPtr ptr);

		[DllImport("KlakSpout")]
		internal static extern int GetTextureHeight(IntPtr ptr);

		[DllImport("KlakSpout")]
		[return: MarshalAs(UnmanagedType.Bool)]
		internal static extern bool CheckValid(IntPtr ptr);

		[DllImport("KlakSpout")]
		internal static extern int ScanSharedObjects();

		[DllImport("KlakSpout")]
		internal static extern IntPtr GetSharedObjectName(int index);

		internal static string GetSharedObjectNameString(int index)
		{
			IntPtr sharedObjectName = GetSharedObjectName(index);
			if (!(sharedObjectName != IntPtr.Zero))
			{
				return null;
			}
			return Marshal.PtrToStringAnsi(sharedObjectName);
		}
	}
}
