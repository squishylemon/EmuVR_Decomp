using System;
using UnityEngine;

namespace EmuVR.InputManager
{
	public class LongPressControl
	{
		private struct LongPressTiming
		{
			public float startTime;

			public float delay;
		}

		private LongPressTiming[] longPressTiming;

		public LongPressControl(UnityEngine.Object owner)
		{
			int num = Enum.GetNames(typeof(Button)).Length;
			longPressTiming = new LongPressTiming[num];
			for (int i = 0; i < num; i++)
			{
				longPressTiming[i].startTime = -1f;
				longPressTiming[i].delay = 0f;
			}
		}

		public bool GetLongPress(Button button, LongPressMode mode = LongPressMode.BeginAndStartTimer, float time = 1f)
		{
			if (mode == LongPressMode.BeginAndStartTimer)
			{
				if (GetLongPress(button, LongPressMode.Begin))
				{
					return GetLongPress(button, LongPressMode.StartTimer, time);
				}
				return false;
			}
			float startTime = longPressTiming[(int)button].startTime;
			float delay = longPressTiming[(int)button].delay;
			if (mode == LongPressMode.Begin && InputManager.GetButtonDown(button))
			{
				longPressTiming[(int)button].startTime = -1f;
				longPressTiming[(int)button].delay = 0f;
				return true;
			}
			if (mode == LongPressMode.StartTimer)
			{
				longPressTiming[(int)button].startTime = Time.unscaledTime;
				longPressTiming[(int)button].delay = time;
				return true;
			}
			if (startTime >= 0f)
			{
				if (mode == LongPressMode.Triggered && InputManager.GetButton(button) && Time.unscaledTime >= startTime + delay)
				{
					longPressTiming[(int)button].startTime = -1f;
					return Time.unscaledTime <= startTime + delay + 0.05f;
				}
				if (mode == LongPressMode.Canceled && InputManager.GetButtonUp(button))
				{
					longPressTiming[(int)button].startTime = -1f;
					return true;
				}
			}
			return false;
		}
	}
}
