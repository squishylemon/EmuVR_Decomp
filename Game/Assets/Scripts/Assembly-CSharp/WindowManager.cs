using System;
using System.Runtime.InteropServices;
using System.Text;
using UnityEngine;

public class WindowManager : MonoBehaviour
{
	public struct Rect
	{
		public int Left { get; set; }

		public int Top { get; set; }

		public int Right { get; set; }

		public int Bottom { get; set; }
	}

	public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);

	private static IntPtr windowHandle = IntPtr.Zero;

	private static Rect windowRect = default(Rect);

	[DllImport("kernel32.dll")]
	private static extern uint GetCurrentThreadId();

	[DllImport("user32.dll", CharSet = CharSet.Auto, SetLastError = true)]
	private static extern int GetClassName(IntPtr hWnd, StringBuilder lpString, int nMaxCount);

	[DllImport("user32.dll")]
	[return: MarshalAs(UnmanagedType.Bool)]
	private static extern bool EnumThreadWindows(uint dwThreadId, EnumWindowsProc lpEnumFunc, IntPtr lParam);

	[DllImport("user32.dll")]
	public static extern bool SetWindowText(IntPtr hwnd, string lpString);

	[DllImport("user32.dll")]
	private static extern IntPtr GetActiveWindow();

	[DllImport("user32.dll")]
	public static extern bool GetWindowRect(IntPtr hwnd, ref Rect rectangle);

	[DllImport("user32.dll")]
	private static extern bool SetForegroundWindow(IntPtr hWnd);

	[DllImport("user32.dll")]
	[return: MarshalAs(UnmanagedType.Bool)]
	private static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);

	[DllImport("user32.dll")]
	[return: MarshalAs(UnmanagedType.Bool)]
	public static extern bool IsZoomed(IntPtr hWnd);

	[DllImport("user32.dll", CharSet = CharSet.Auto, SetLastError = true)]
	public static extern int SetCursorPos(int x, int y);

	[DllImport("user32.dll")]
	public static extern void mouse_event(uint dwFlags, uint dx, uint dy, uint dwData, IntPtr dwExtraInfo);

	[DllImport("user32.dll")]
	public static extern short GetKeyState(int nVirtKey);

	[DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
	private static extern uint SetThreadExecutionState(uint esFlags);

	private void Awake()
	{
		DetectWindowHandle();
		if (!Application.isEditor && (int)windowHandle > 0)
		{
			SetWindowText(windowHandle, "EmuVR v" + GameManager.EMUVR_VERSION);
		}
	}

	private void DetectWindowHandle()
	{
		string unityWindowClassName = (Application.isEditor ? "UnityContainerWndClass" : "UnityWndClass");
		EnumThreadWindows(GetCurrentThreadId(), (IntPtr hWnd, IntPtr lParam) =>
		{
			StringBuilder stringBuilder = new StringBuilder(unityWindowClassName.Length + 1);
			GetClassName(hWnd, stringBuilder, stringBuilder.Capacity);
			if (stringBuilder.ToString() == unityWindowClassName)
			{
				windowHandle = hWnd;
				return false;
			}
			return true;
		}, IntPtr.Zero);
	}

	public static bool IsActive()
	{
		return windowHandle == GetActiveWindow();
	}

	public static void ActivateWindow()
	{
		if ((int)windowHandle > 0)
		{
			SetForegroundWindow(windowHandle);
		}
	}

	public static void Maximize(bool maximize = true)
	{
		if ((int)windowHandle > 0)
		{
			ShowWindow(windowHandle, (!maximize) ? 1 : 3);
		}
	}

	public static bool IsMaximized()
	{
		if ((int)windowHandle > 0)
		{
			return IsZoomed(windowHandle);
		}
		return false;
	}

	public static void RecenterCursor()
	{
		GetWindowRect(windowHandle, ref windowRect);
		SetCursorPos(windowRect.Left + Screen.width / 2, windowRect.Top + Screen.height / 2);
	}

	public static void SendMouseUp()
	{
		mouse_event(4u, 0u, 0u, 0u, IntPtr.Zero);
	}

	public static bool IsCapsLockOn()
	{
		return (GetKeyState(20) & 1) > 0;
	}

	public static void KeepAlive()
	{
		SetThreadExecutionState(3u);
	}
}
