using System;
using UnityEngine;
using UnityEngine.Rendering;

namespace Klak.Spout
{
	internal static class Util
	{
		private static CommandBuffer _commandBuffer;

		internal static void Destroy(UnityEngine.Object obj)
		{
			if (!(obj == null))
			{
				if (Application.isPlaying)
				{
					UnityEngine.Object.Destroy(obj);
				}
				else
				{
					UnityEngine.Object.DestroyImmediate(obj);
				}
			}
		}

		internal static void IssuePluginEvent(PluginEntry.Event pluginEvent, IntPtr ptr)
		{
			if (_commandBuffer == null)
			{
				_commandBuffer = new CommandBuffer();
			}
			_commandBuffer.IssuePluginEventAndData(PluginEntry.GetRenderEventFunc(), (int)pluginEvent, ptr);
			Graphics.ExecuteCommandBuffer(_commandBuffer);
			_commandBuffer.Clear();
		}
	}
}
