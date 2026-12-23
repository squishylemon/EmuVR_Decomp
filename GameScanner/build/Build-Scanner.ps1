<#
  Rebuilds "Game Scanner.exe" from GameScanner.ahk.
  Takes the AutoHotkey 1.1 runtime from an original "Game Scanner.exe" and replaces
  its embedded script and FileInstall resources. The original file is only read.
#>
param(
  [Parameter(Mandatory)][string]$BaseExe,
  [Parameter(Mandatory)][string]$Script,
  [Parameter(Mandatory)][string]$ResourceDir,
  [Parameter(Mandatory)][string]$Output
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $BaseExe)) { throw "Original scanner not found: $BaseExe. Set EmuVRDir in Directory.Build.props." }
Add-Type -TypeDefinition @'
using System; using System.Collections.Generic; using System.ComponentModel; using System.Runtime.InteropServices;
public static class ExeResources {
  delegate bool LangProc(IntPtr h, IntPtr t, IntPtr n, ushort lang, IntPtr p);
  [DllImport("kernel32", CharSet=CharSet.Unicode, SetLastError=true)] static extern IntPtr LoadLibraryExW(string f, IntPtr r, uint fl);
  [DllImport("kernel32")] static extern bool FreeLibrary(IntPtr h);
  [DllImport("kernel32", CharSet=CharSet.Unicode)] static extern bool EnumResourceLanguagesW(IntPtr h, IntPtr t, string n, LangProc c, IntPtr p);
  [DllImport("kernel32", CharSet=CharSet.Unicode, SetLastError=true)] static extern IntPtr BeginUpdateResourceW(string f, bool del);
  [DllImport("kernel32", CharSet=CharSet.Unicode, SetLastError=true)] static extern bool UpdateResourceW(IntPtr h, IntPtr t, string n, ushort lang, byte[] d, int size);
  [DllImport("kernel32", SetLastError=true)] static extern bool EndUpdateResourceW(IntPtr h, bool discard);
  static readonly IntPtr RcData = (IntPtr)10;
  public static void Replace(string exe, IDictionary<string, byte[]> items) {
    var langs = new Dictionary<string, ushort>();
    IntPtr m = LoadLibraryExW(exe, IntPtr.Zero, 0x22);
    if (m == IntPtr.Zero) throw new Win32Exception();
    foreach (var k in items.Keys) {
      string key = k; langs[key] = 0x409;
      EnumResourceLanguagesW(m, RcData, key, (h, t, n, l, p) => { langs[key] = l; return false; }, IntPtr.Zero);
    }
    FreeLibrary(m);
    IntPtr u = BeginUpdateResourceW(exe, false);
    if (u == IntPtr.Zero) throw new Win32Exception();
    foreach (var kv in items)
      if (!UpdateResourceW(u, RcData, kv.Key, langs[kv.Key], kv.Value, kv.Value.Length)) {
        var e = new Win32Exception(); EndUpdateResourceW(u, true); throw e;
      }
    if (!EndUpdateResourceW(u, false)) throw new Win32Exception();
  }
}
'@
$text = [IO.File]::ReadAllText($Script).Replace("`r`n", "`n")
$items = New-Object 'System.Collections.Generic.Dictionary[string,byte[]]'
$items['>AUTOHOTKEY SCRIPT<'] = (New-Object Text.UTF8Encoding $false).GetBytes($text)
foreach ($f in Get-ChildItem -LiteralPath $ResourceDir -File) { $items[$f.Name.ToUpperInvariant()] = [IO.File]::ReadAllBytes($f.FullName) }
New-Item -ItemType Directory -Force (Split-Path $Output) | Out-Null
$tmp = "$Output.tmp"
Copy-Item -LiteralPath $BaseExe $tmp -Force
[ExeResources]::Replace($tmp, $items)
Move-Item -LiteralPath $tmp $Output -Force
Write-Host "Built $Output"
