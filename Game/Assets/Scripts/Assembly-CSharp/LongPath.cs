using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;

public static class LongPath
{
	private const string LongPathPrefix = "\\\\?\\";

	private const string UNCPrefix = "\\\\?\\UNC\\";

	private const uint INVALID_FILE_ATTRIBUTES = uint.MaxValue;

	private const uint FILE_ATTRIBUTE_DIRECTORY = 16u;

	public static List<string> Directories = new List<string>();

	[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
	private static extern bool CreateDirectoryW(string lpPathName, IntPtr lpSecurityAttributes);

	[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
	private static extern uint GetFileAttributesW(string lpFileName);

	[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
	private static extern bool CopyFileW(string lpExistingFileName, string lpNewFileName, bool bFailIfExists);

	[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
	private static extern bool MoveFileW(string lpExistingFileName, string lpNewFileName);

	[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
	private static extern IntPtr CreateFileW(string lpFileName, uint dwDesiredAccess, uint dwShareMode, IntPtr lpSecurityAttributes, uint dwCreationDisposition, uint dwFlagsAndAttributes, IntPtr hTemplateFile);

	[DllImport("kernel32.dll", SetLastError = true)]
	private static extern bool CloseHandle(IntPtr hObject);

	public static string GetSafePath(string path)
	{
		if (string.IsNullOrEmpty(path))
		{
			return path;
		}
		string fullPath = Path.GetFullPath(path);
		if (fullPath.StartsWith("\\\\?\\"))
		{
			return fullPath;
		}
		if (fullPath.StartsWith("\\\\"))
		{
			return "\\\\?\\UNC\\" + fullPath.Substring(2);
		}
		return "\\\\?\\" + fullPath;
	}

	public static bool DirectoryExists(string path)
	{
		uint fileAttributesW = GetFileAttributesW(GetSafePath(path));
		if (fileAttributesW != uint.MaxValue)
		{
			return (fileAttributesW & 0x10) != 0;
		}
		return false;
	}

	public static bool Exists(string path)
	{
		uint fileAttributesW = GetFileAttributesW(GetSafePath(path));
		if (fileAttributesW != uint.MaxValue)
		{
			return (fileAttributesW & 0x10) == 0;
		}
		return false;
	}

	public static void CreateDirectory(string path)
	{
		string safePath = GetSafePath(path);
		if (DirectoryExists(safePath))
		{
			return;
		}
		string directoryName = Path.GetDirectoryName(path);
		if (!string.IsNullOrEmpty(directoryName))
		{
			CreateDirectory(directoryName);
		}
		if (!CreateDirectoryW(safePath, IntPtr.Zero))
		{
			int lastWin32Error = Marshal.GetLastWin32Error();
			if (lastWin32Error != 183)
			{
				throw new Win32Exception(lastWin32Error);
			}
		}
	}

	public static void EnsureDirectory(string path)
	{
		string directoryName = Path.GetDirectoryName(path);
		if (!Directories.Contains(directoryName))
		{
			Directories.Add(directoryName);
			CreateDirectory(directoryName);
		}
	}

	public static void Copy(string source, string dest, bool overwrite = true)
	{
		EnsureDirectory(dest);
		if (!CopyFileW(GetSafePath(source), GetSafePath(dest), !overwrite))
		{
			throw new Win32Exception(Marshal.GetLastWin32Error());
		}
	}

	public static void Move(string source, string dest)
	{
		EnsureDirectory(dest);
		if (!MoveFileW(GetSafePath(source), GetSafePath(dest)))
		{
			throw new Win32Exception(Marshal.GetLastWin32Error());
		}
	}

	public static void WriteAllText(string path, string contents)
	{
		EnsureDirectory(path);
		string safePath = GetSafePath(path);
		byte[] bytes = Encoding.UTF8.GetBytes(contents);
		using (FileStream fileStream = new FileStream(safePath, FileMode.Create, FileAccess.Write))
		{
			fileStream.Write(bytes, 0, bytes.Length);
		}
	}
}
