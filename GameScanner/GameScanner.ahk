; <COMPILER: v1.1.37.02>
#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%
SetBatchLines, -1
ListLines Off
#MaxHotkeysPerInterval 2000
#MaxMem 2048
#NoTrayIcon
#SingleInstance, Off
Class ScrollGUI {
	Static Instances := []
	__New(HGUI, Width, Height, GuiOptions := "", ScrollBars := 3, Wheel := 0) {
		Static WS_HSCROLL := "0x100000", WS_VSCROLL := "0x200000"
		Static FN_SCROLL := ObjBindMethod(ScrollGui, "On_WM_Scroll")
		Static FN_SIZE := ObjBindMethod(ScrollGui, "On_WM_Size")
		Static FN_WHEEL := ObjBindMethod(ScrollGUI, "On_WM_Wheel")
		ScrollBars &= 3
		Wheel &= 7
		If ((ScrollBars <> 1) && (ScrollBars <> 2) && (ScrollBars <> 3))
			|| ((Wheel <> 0) && (Wheel <> 1) && (Wheel <> 2) && (Wheel <> 3) && (Wheel <> 4))
			Return False
		If !DllCall("User32.dll\IsWindow", "Ptr", HGUI, "UInt")
			Return False
		VarSetCapacity(RC, 16, 0)
		If !This.AutoSize(HGUI, GuiW, GuiH)
			Return False
		Gui, %HGUI%:-Caption -Resize
		Gui, %HGUI%:Show, w%GuiW% h%GuiH% Hide
		MaxH := GuiW
		MaxV := GuiH
		LineH := Ceil(MaxH / 20)
		LineV := Ceil(MaxV / 20)
		If (Width = 0) || (Width > MaxH)
			Width := MaxH
		If (Height = 0) || (Height > MaxV)
			Height := MaxV
		Styles := (ScrollBars & 1 ? " +" . WS_HSCROLL : "") . (ScrollBars & 2 ? " +" . WS_VSCROLL : "")
		Gui, New, %GuiOptions% %Styles% +hwndHWND
		Gui, %HWND%:Show, w%Width% h%Height% Hide
		Gui, %HWND%:+MaxSize%MaxH%x%MaxV%
		PageH := Width + 1
		PageV := Height + 1
		This.HWND := HWND + 0
		This.HGUI := HGUI
		This.Width := Width
		This.Height := Height
		This.UseShift := False
		If (ScrollBars & 1) {
			This.SetScrollInfo(0, {Max: MaxH, Page: PageH, Pos: 0})
			OnMessage(0x0114, FN_SCROLL)
			If (Wheel & 1)
				OnMessage(0x020E, FN_WHEEL)
			Else If (Wheel & 4) {
				OnMessage(0x020A, FN_WHEEL)
				This.UseShift := True
			}
			This.MaxH := MaxH
			This.LineH := LineH
			This.PageH := PageH
			This.PosH := 0
			This.ScrollH := True
			If (Wheel & 5)
				This.WheelH := True
		}
		If (ScrollBars & 2) {
			This.SetScrollInfo(1, {Max: MaxV, Page: PageV, Pos: 0})
			OnMessage(0x0115, FN_SCROLL)
			If (Wheel & 6)
				OnMessage(0x020A, FN_WHEEL)
			This.MaxV := MaxV
			This.LineV := LineV
			This.PageV := PageV
			This.PosV := 0
			This.ScrollV := True
			If (Wheel & 6)
				This.WheelV := True
		}
		Gui, %HGUI%:+Parent%HWND%
		Gui, %HGUI%:Show, x0 y0
		This.Instances[This.HWND] := &This
		This.Size()
		OnMessage(0x0005, FN_SIZE)
	}
	__Delete() {
		This.Destroy()
	}
	Show(Title := "", ShowOptions := "") {
		ShowOptions := RegExReplace(ShowOptions, "i)\+?AutoSize")
		W := This.Width
		H := This.Height
		Gui, % This.HWND . ":Show", %ShowOptions% w%W% h%H%, %Title%
		Return True
	}
	Destroy() {
		If This.Instances.HasKey(This.HWND) {
			Gui, % This.HWND . ":Destroy"
			This.Instances.Remove(This.HWND, "")
			Return True
		}
	}
	AdjustToChild() {
		VarSetCapacity(RC, 16, 0)
		DllCall("User32.dll\GetWindowRect", "Ptr", This.HGUI, "Ptr", &RC)
		PrevW := NumGet(RC, 8, "Int") - NumGet(RC, 0, "Int")
		PrevH := Numget(RC, 12, "Int") - NumGet(RC, 4, "Int")
		DllCall("User32.dll\ScreenToClient", "Ptr", This.HWND, "Ptr", &RC)
		XC := XN := NumGet(RC, 0, "Int")
		YC := YN := NumGet(RC, 4, "Int")
		If !This.AutoSize(This.HGUI, GuiW, GuiH)
			Return False
		Gui, % This.HGUI . ":Show", x%XC% y%YC% w%GuiW% h%GuiH%
		MaxH := GuiW
		MaxV := GuiH
		Gui, % This.HWND . ":+MaxSize" . MaxH . "x" . MaxV
		If (GuiW < This.Width) || (GuiH < This.Height) {
			Gui, % This.HWND . ":Show", w%GuiW% h%GuiH%
			This.Width := GuiW
			This.SetPage(1, MaxH + 1)
			This.Height := GuiH
			This.SetPage(2, MaxV + 1)
		}
		LineH := Ceil(MaxH / 20)
		LineV := Ceil(MaxV / 20)
		If This.ScrollH {
			This.SetMax(1, MaxH)
			This.LineH := LineH
			If (XC + MaxH) < This.Width {
				XN += This.Width - (XC + MaxH)
				If (XN > 0)
					XN := 0
				This.SetScrollInfo(0, {Pos: XN * -1})
				This.GetScrollInfo(0, SI)
				This.PosH := NumGet(SI, 20, "Int")
			}
		}
		If This.ScrollV {
			This.SetMax(2, MaxV)
			This.LineV := LineV
			If (YC + MaxV) < This.Height {
				YN += This.Height - (YC + MaxV)
				If (YN > 0)
					YN := 0
				This.SetScrollInfo(1, {Pos: YN * -1})
				This.GetScrollInfo(1, SI)
				This.PosV := NumGet(SI, 20, "Int")
			}
		}
		If (XC <> XN) || (YC <> YN)
			DllCall("User32.dll\ScrollWindow", "Ptr", This.HWND, "Int", XN - XC, "Int", YN - YC, "Ptr", 0, "Ptr", 0)
		Return True
	}
	SetMax(SB, Max) {
		SB--
		If (SB <> 0) && (SB <> 1)
			Return False
		If (SB = 0)
			This.MaxH := Max
		Else
			This.MaxV := Max
		Return This.SetScrollInfo(SB, {Max: Max})
	}
	SetLine(SB, Line) {
		SB--
		If (SB <> 0) && (SB <> 1)
			Return False
		If (SB = 0)
			This.LineH := Line
		Else
			This.LineV := Line
		Return True
	}
	SetPage(SB, Page) {
		SB--
		If (SB <> 0) && (SB <> 1)
			Return False
		If (SB = 0)
			This.PageH := Page
		Else
			This.PageV := Page
		Return This.SetScrollInfo(SB, {Page: Page})
	}
	AutoSize(HGUI, ByRef Width, ByRef Height) {
		DHW := A_DetectHiddenWindows
		DetectHiddenWindows, On
		VarSetCapacity(RECT, 16, 0)
		Width := Height := 0
		HWND := HGUI
		CMD := 5
		L := T := R := B := LH := TH := ""
		While (HWND := DllCall("GetWindow", "Ptr", HWND, "UInt", CMD, "UPtr")) && (CMD := 2) {
			WinGetPos, X, Y, W, H, ahk_id %HWND%
			W += X, H += Y
			WinGet, Styles, Style, ahk_id %HWND%
			If (Styles & 0x10000000) {
				If (L = "") || (X < L)
					L := X
				If (T = "") || (Y < T)
					T := Y
				If (R = "") || (W > R)
					R := W
				If (B = "") || (H > B)
					B := H
			}
			Else {
				If (LH = "") || (X < LH)
					LH := X
				If (TH = "") || (Y < TH)
					TH := Y
			}
		}
		DetectHiddenWindows, %DHW%
		If (LH <> "") {
			VarSetCapacity(POINT, 8, 0)
			NumPut(LH, POINT, 0, "Int")
			DllCall("ScreenToClient", "Ptr", HGUI, "Ptr", &POINT)
			LH := NumGet(POINT, 0, "Int")
		}
		If (TH <> "") {
			VarSetCapacity(POINT, 8, 0)
			NumPut(TH, POINT, 4, "Int")
			DllCall("ScreenToClient", "Ptr", HGUI, "Ptr", &POINT)
			TH := NumGet(POINT, 4, "Int")
		}
		NumPut(L, RECT, 0, "Int"), NumPut(T, RECT,  4, "Int")
		NumPut(R, RECT, 8, "Int"), NumPut(B, RECT, 12, "Int")
		DllCall("MapWindowPoints", "Ptr", 0, "Ptr", HGUI, "Ptr", &RECT, "UInt", 2)
		Width := NumGet(RECT, 8, "Int") + 15
		Height := NumGet(RECT, 12, "Int") + 15
		Return True
	}
	GetScrollInfo(SB, ByRef SI) {
		VarSetCapacity(SI, 28, 0)
		NumPut(28, SI, 0, "UInt")
		NumPut(0x17, SI, 4, "UInt")
		Return DllCall("User32.dll\GetScrollInfo", "Ptr", This.HWND, "Int", SB, "Ptr", &SI, "UInt")
	}
	SetScrollInfo(SB, Values) {
		Static SIF := {Max: 0x01, Page: 0x02, Pos: 0x04}
		Static Off := {Max: 12, Page: 16, Pos: 20}
		Mask := 0
		VarSetCapacity(SI, 28, 0)
		NumPut(28, SI, 0, "UInt")
		For Key, Value In Values {
			If SIF.HasKey(Key) {
				Mask |= SIF[Key]
				NumPut(Value, SI, Off[Key], "UInt")
			}
		}
		If (Mask) {
			NumPut(Mask | 0x08, SI, 4, "UInt")
			Return DllCall("User32.dll\SetScrollInfo", "Ptr", This.HWND, "Int", SB, "Ptr", &SI, "UInt", 1, "UInt")
		}
		Return False
	}
	On_WM_Scroll(WP, LP, Msg, HWND) {
		If (Instance := Object(This.Instances[HWND]))
			If ((Msg = 0x0114) && Instance.ScrollH)
				|| ((Msg = 0x0115) && Instance.ScrollV)
				Return Instance.Scroll(WP, LP, Msg, HWND)
	}
	Scroll(WP, LP, Msg, HWND) {
		Static SB_LINEMINUS := 0, SB_LINEPLUS := 1, SB_PAGEMINUS := 2, SB_PAGEPLUS := 3, SB_THUMBTRACK := 5
		If (LP <> 0)
			Return
		SB := (Msg = 0x0114 ? 0 : 1)
		SC := WP & 0xFFFF
		SD := (Msg = 0x0114 ? This.LineH : This.LineV)
		SI := 0
		If !This.GetScrollInfo(SB, SI)
			Return
		PA := PN := NumGet(SI, 20, "Int")
		PN := (SC = 0) ? PA - SD
		: (SC = 1) ? PA + SD
		: (SC = 2) ? PA - NumGet(SI, 16, "UInt")
		: (SC = 3) ? PA + NumGet(SI, 16, "UInt")
		: (SC = 5) ? NumGet(SI, 24, "Int")
		: PA
		If (PA = PN)
			Return 0
		This.SetScrollInfo(SB, {Pos: PN})
		This.GetScrollInfo(SB, SI)
		PN := NumGet(SI, 20, "Int")
		If (SB = 0)
			This.PosH := PN
		Else
			This.PosV := PN
		If (PA <> PN) {
			HS := (Msg = 0x0114) ? PA - PN : 0
			VS := (Msg = 0x0115) ? PA - PN : 0
			DllCall("User32.dll\ScrollWindow", "Ptr", This.HWND, "Int", HS, "Int", VS, "Ptr", 0, "Ptr", 0)
		}
		Return 0
	}
	On_WM_Size(WP, LP, Msg, HWND) {
		If ((WP = 0) || (WP = 2)) && (Instance := Object(This.Instances[HWND]))
			Return Instance.Size(LP & 0xFFFF, (LP >> 16) & 0xFFFF)
	}
	Size(Width := 0, Height := 0) {
		If (Width = 0) || (Height = 0) {
			VarSetCapacity(RC, 16, 0)
			DllCall("User32.dll\GetClientRect", "Ptr", This.HWND, "Ptr", &RC)
			Width := NumGet(RC, 8, "Int")
			Height := Numget(RC, 12, "Int")
		}
		SH := SV := 0
		If This.ScrollH {
			If (Width <> This.Width) {
				This.SetScrollInfo(0, {Page: Width + 1})
				This.Width := Width
				This.GetScrollInfo(0, SI)
				PosH := NumGet(SI, 20, "Int")
				SH := This.PosH - PosH
				This.PosH := PosH
			}
		}
		If This.ScrollV {
			If (Height <> This.Height) {
				This.SetScrollInfo(1, {Page: Height + 1})
				This.Height := Height
				This.GetScrollInfo(1, SI)
				PosV := NumGet(SI, 20, "Int")
				SV := This.PosV - PosV
				This.PosV := PosV
			}
		}
		If (SH) || (SV)
			DllCall("User32.dll\ScrollWindow", "Ptr", This.HWND, "Int", SH, "Int", SV, "Ptr", 0, "Ptr", 0)
		Return 0
	}
	On_WM_Wheel(WP, LP, Msg, HWND) {
		HACT := WinActive("A") + 0
		If (HACT <> HWND) && (Instance := Object(This.Instances[HACT])) {
			SendMessage, 0x0084, 0, % (LP & 0xFFFFFFFF), , ahk_id %HACT%
			OnBar := ErrorLevel
			If (OnBar = 6) && Instance.WheelH
				Return Instance.Wheel(WP, LP, 0x020E, HACT)
			If (OnBar = 7) && Instance.WheelV
				Return Instance.Wheel(WP, LP, 0x020A, HACT)
		}
		If (Instance := Object(This.Instances[HWND])) {
			If ((Msg = 0x020E) && Instance.WheelH)
				|| ((Msg = 0x020A) && (Instance.WheelV || (Instance.WheelH && Instance.UseShift && (WP & 0x0004))))
				Return Instance.Wheel(WP, LP, Msg, HWND)
		}
	}
	Wheel(WP, LP, Msg, HWND) {
		If (Msg = 0x020A) && This.UseShift && (WP & 0x0004)
			Msg := 0x020E
		Msg := (Msg = 0x020A ? 0x0115 : 0x0114)
		SB := ((WP >> 16) > 0x7FFF) || (WP < 0) ? 1 : 0
		Return This.Scroll(SB, 0, Msg, HWND)
	}
}
FileEncoding, UTF-8
A_Pid := DllCall("GetCurrentProcessId")
argument = %1%
argument2 = %2%
if(StartsWith(argument, "-"))
{
	isHeadless := true
	ConsoleLog("Starting Game Scanner in headless mode.")
	SetTimer, HeadlessBlockCheck, 100
}
Process, Exist, %A_ScriptName%
if(ErrorLevel && A_Pid && ErrorLevel != A_Pid && argument2 != "--admin")
{
	WinGet, hwnd, ID, ahk_pid %ErrorLevel%
	WinActivate, ahk_id %hwnd%
	ExitApp
}
emuvr_path := GetParentDir(A_WorkingDir)
sevenzip_path := "7za.exe"
temp_folder := A_WorkingDir "\tmp"
settings_path := "settings.ini"
IfNotExist, %settings_path%
	FileAppend, %default_settings%, %settings_path%
UTC_Delta -= A_NowUTC, Seconds
UTC_Delta := Round(-UTC_Delta / 60)
retroarch_dir        := AbsolutePath("\RetroArch")
roms_dir             := AbsolutePath("\Games")
cores_info_dir       := retroarch_dir "\info"
cores_dir            := retroarch_dir "\cores"
emuvr_settings_path  := emuvr_path "\Saved Data\settings.ini"
version_dll_path     := emuvr_path "\version.dll"
media_file_path      := temp_folder "\media.txt"
mediatype_file_path  := temp_folder "\media_type.txt"
cores_file_path      := temp_folder "\cores.txt"
cores_options_path   := temp_folder "\cores_options.txt"
cores_devices_path   := temp_folder "\cores_devices.txt"
cores_overrides_path := temp_folder "\cores_overrides.txt"
autofill_file_path   := temp_folder "\autofill.txt"
bios_file_path       := temp_folder "\bios.txt"
core_dl_log_path     := temp_folder "\core_dl.tmp"
auto_patch_file      := "AutoPatchData.7z"
core_updater_urls := Trim(""
. "|https://buildbot.libretro.com/nightly/windows/x86_64/latest/"
. "|https://download.emuvr.net/Retroarch/Cores/"
. "|https://www.emuvr.net/download/Retroarch/Cores/"
. "|" . ReadKey(settings_path, "core_updater_buildbot_urls"), "|")
core_updater_priority_urls := Trim(""
. "|https://download.emuvr.net/Retroarch/Cores/Temp/"
. "|https://www.emuvr.net/download/Retroarch/Cores/Temp/"
. "|" . ReadKey(settings_path, "core_updater_priority_urls"), "|")
core_info_urls := Trim(""
. "|https://download.emuvr.net/Retroarch/info.zip"
. "|https://www.emuvr.net/download/Retroarch/info.zip"
. "|https://buildbot.libretro.com/assets/frontend/info.zip"
. "|" . ReadKey(settings_path, "core_info_urls"), "|")
autoconfig_urls := Trim(""
. "|https://download.emuvr.net/Retroarch/autoconfig.zip"
. "|https://www.emuvr.net/download/Retroarch/autoconfig.zip"
. "|" . ReadKey(settings_path, "autoconfig_urls"), "|")
assets_urls := Trim(""
. "|https://download.emuvr.net/Retroarch/assets/"
. "|https://www.emuvr.net/download/Retroarch/assets/"
. "|" . ReadKey(settings_path, "assets_urls"), "|")
emuvr_version_urls := Trim(""
. "|https://download.emuvr.net/version.txt"
. "|https://www.emuvr.net/download/version.txt"
. "|" . ReadKey(settings_path, "emuvr_version_urls"), "|")
FileCreateDir, %temp_folder%
FileInstall, media.txt,           %media_file_path%,      1
FileInstall, media_type.txt,      %mediatype_file_path%,  1
FileInstall, cores.txt,           %cores_file_path%,      1
FileInstall, cores_options.txt,   %cores_options_path%,   1
FileInstall, cores_devices.txt,   %cores_devices_path%,   1
FileInstall, cores_overrides.txt, %cores_overrides_path%, 1
FileInstall, bios.txt,            %bios_file_path%,       1
FileInstall, autofill.txt,        %autofill_file_path%,   1
FileInstall, 7za.exe,             7za.exe,                0
win_title            := "EmuVR Game Scanner"
max_folders          := 0
folder_count         := 0
database=
isDirty              := false
isScanDirty          := ReadKey(settings_path, "should_scan") = "true"
isDownloadDirty      := false
shouldRestartSteamVR := ReadKey(settings_path, "should_restart_steamvr") = "true"
window_height        := ReadKey(settings_path, "window_height")
download_icon        := Chr(0x2193) " "
core_options_icon    := Chr(0x2630)
downloadLastTick     := 0
update_media = Music (Cassete Tape)|Music (Cassette Tape)|Sega Genesis / Sega Mega Drive (Europe)|Sega Genesis|SNES (PAL) / Super Famicom|SNES (PAL)|PlayStation 2|PlayStation 2 (DVD)
StringSplit, update_media, update_media, |
RegRead, steamPath, HKEY_LOCAL_MACHINE\SOFTWARE\Wow6432Node\Valve\Steam, InstallPath
gosub, AutoPatch
gosub, Setup
Gui, New, +hwndHGUI
Gui, Add, GroupBox, Section w970 h104 Disabled
Gui, Font, s11
Gui, Add, GroupBox, xs+10 ys+8 w140 h40 Disabled
Gui, Add, Text, xs+20 ys+24 gGuiEmuvrVersion, Version:
Gui, Add, Text, x+0 w70 -Wrap Right vGuiEmuvrVersion gGuiEmuvrVersion, . . .
Gui, Add, Edit, x+22 ys+20 w444 h30 -Wrap -Multi r1 +E0x10 ReadOnly vGuiRomsDir, %A_Space%%roms_dir%
Gui, Add, GroupBox, xp ys+8 w348 h40 Disabled Hidden vUpdateLinkGroup
Gui, Font, bold
Gui, Add, Link, xp+10 ys+24 w240 h20 -Wrap Hidden vUpdateLink
Gui, Font, s8 normal
Gui, Add, Button, xp+241 yp-5 w94 h26 -Wrap Hidden vHideUpdateLink gHideUpdateLink, Don't show this
Gui, Font
Gui, Font, s12 Bold
Gui, Add, Button, x625 ym+16 w105 h32 -Wrap gF1, Help
Gui, Font, Normal
Gui, Add, Button, x+10 yp w232 h32 -Wrap gAutoDetectFolders, Attempt Autofill
Gui, Add, Button, xs+10 y+10 w140 h38 -Wrap vCommitChangesButton  gCommitChanges,  Save Changes
Gui, Add, Button,  x+10 yp   w140 h38 -Wrap vRevertChangesButton  gRevertChanges,  Revert Changes
Gui, Add, Button,  x+10 yp   w200 h38 -Wrap vUpdateCoreDataButton gUpdateCoreData Disabled, Update Core Data
Gui, Add, Button,  x+10 yp   w200 h38 -Wrap vDownloadCoresButton  gDownloadCores,  Download Missing Cores
Gui, Add, Button,  x+10 yp   w232 h38 -Wrap vScanButton           gScanContent,    Scan Games for EmuVR
Gui, Add, GroupBox, xm w970 h0 Disabled vFoldersGroupBox
Gui, Font, w600 s11
Gui, Add, Text, Section xp+10 yp+15 w300, Folder
Gui, Add, Text, ys xs+300 w280, Media
Gui, Add, Text, ys w280, Core
Gui, Font
gosub, AddFolderEntry
Gui, Add, Button,       ys   xs-1    w284 vEmptyAddFolder gBrowseFolder +E0x10, Add Folder ...
Gui, Add, DropDownList, yp+1 xp+301  w280 vEmptyMediaDropDown Disabled
Gui, Add, DropDownList, yp    x+m    w280 vEmptyCoreDropDown Disabled
Gui, Add, Button,       yp-1  x+m     w30 vEmptyCoreOptionsButton Disabled, %core_options_icon%
Gui, Add, Button,       yp-1  x+m     w30 vEmptyRemoveFolderButton Disabled, X
hideWindow := (argument = "--diag")
gosub, DetectFolders
if(window_height + 0 <= 500)
	window_height := 500
scrollGUI := New ScrollGUI(HGUI, 1000, window_height, "+Resize", 2, 2)
if(!hideWindow)
	scrollGUI.Show(win_title, "xCenter yCenter")
Gui, % scrollGUI.hwnd ":-MaximizeBox +MinSize +MaxSize"
SetDirty(false)
SetScanDirty(isScanDirty)
gosub, UpdateGuiSize
SysGet, maxWin, MonitorWorkArea
maxWinHeight := maxWinBottom - maxWinTop
WinGetPos,,,, winHeight, % "ahk_id " scrollGUI.hwnd
if(winHeight > maxWinHeight && !hideWindow)
{
	window_height := 500
	Gui, % scrollGUI.HWND ":Show", w1000 h%window_height%
}
if(!hideWindow)
	Gui, % scrollGUI.HWND ":Show", Center
OnMessage(0x0233, "WM_DROPFILES")
OnMessage(0x0201, "WM_LBUTTONDOWN")
OnMessage(0x0020, "WM_SETCURSOR")
OnExit, OnExitSub
Gui, Progress:Font, s14
Gui, Progress:Add, Text, w420 Center vScanTitle, Scanning Content . . .
Gui, Progress:Font, s12
Gui, Progress:Add, Text, x30 y+30 w200 Section vScanTextRetroarch, RetroArch
Gui, Progress:Add, Text, xp  y+m  w200 vScanTextEmuVR, EmuVR
Gui, Progress:Font, w700
Gui, Progress:Add, Text, xp  y+m  w200 vScanTextTotal, Total
Gui, Progress:Font, w400
Gui, Progress:Add, Text, xp ys  w220 BackgroundTrans Right vScanTextRetroarchPercentage, 0`%
Gui, Progress:Add, Text, xp y+m w220 BackgroundTrans Right vScanTextEmuVRPercentage, 0`%
Gui, Progress:Font, w700
Gui, Progress:Add, Text, xp y+m w220 BackgroundTrans Right vScanTextPercentage, 0`%
Gui, Progress:Add, Progress, xm vScanProgressBar w420 h30 -Smooth
Gui, Progress:Font
Gui, Progress:Add, Text, wp r2 vScanCurrentFileName
Gui, Progress:Font, s11
Gui, Progress:Add, Button, x338 w100 h30 vProgressButton gProgressButton Default, &Abort
Gui, Progress:-SysMenu
Gui, % "Progress:+Owner" scrollGUI.HWND
Gui, Progress:Show, w450 Hide, Content Scanner
Gui, DProgress:Font, s14
Gui, DProgress:Add, Text, xm y20 w420 vDownloadTitleText, Downloading Cores  ( 1 / 10 )
Gui, DProgress:Font, s12
Gui, DProgress:Add, Text, xm y+20 w400 vDownloadCoreText, Name:`tSnes9x 2010
Gui, DProgress:Add, Text, xm y+10 w400 vDownloadCoreNameText, Core:`tsnes9x_2010
Gui, DProgress:Font, s11
Gui, DProgress:Add, Text, xp  y+20  w400 vDownloadSizeText, Size:`t`t100KB / 1000KB   ( 15`% )
Gui, DProgress:Add, Text, xp  y+m  w400 vDownloadSpeedText, Speed:`t`t2000kb/s
Gui, DProgress:Add, Text, xp y+m w400 Center vDownloadPercentageText, 0`%
Gui, DProgress:Add, Progress, xm vDownloadProgressBar hwndProgressHwnd w420 h30 -Smooth
Gui, DProgress:Font, s11
Gui, DProgress:Add, Button, x338 w100 h30 vDownloadButton gDownloadButton Default, &Abort
Gui, DProgress:-SysMenu
Gui, % "DProgress:+Owner" scrollGUI.HWND
Gui, DProgress:Show, w450 Hide, Download Cores
Gui, CoreOptions:Font
Gui, CoreOptions:Add, GroupBox, Section x15 y15 w304 h86, Core:
Gui, CoreOptions:Font, s10
Gui, CoreOptions:Add, Text,   xs+15 ys+20 w280 vCoreOptionsName
Gui, CoreOptions:Add, Button, xs+14 y+10 w110 h26 vUpdateCore gUpdateCore, Update Core
Gui, CoreOptions:Add, Button, x+m yp h26 w156 gListExtensions, List Supported Files
Gui, CoreOptions:Add, Text, xp yp Hidden vCoreOptions_Core, 0
Gui, CoreOptions:Font
Gui, CoreOptions:Add, GroupBox, Section x15 y+25 w304 h140, Input:
Gui, CoreOptions:Font, s10
Gui, CoreOptions:Add, Checkbox, xs+30 ys+26 vCoreOption_Mouse gRefreshDeviceList, %A_Space%Mouse
Gui, CoreOptions:Add, Checkbox, xp y+m vCoreOption_Keyboard gRefreshDeviceList, %A_Space%Keyboard
Gui, CoreOptions:Add, Checkbox, xp y+m vCoreOption_Lightgun_Toggle gRefreshDeviceList, %A_Space%Light Gun
Gui, CoreOptions:Add, Text, xp y+16 vCoreOption_Device_Label, Device code:
Gui, CoreOptions:Add, ComboBox, x+16 yp-2 w60 vCoreOption_Device gDeviceNumberValidate, 1||
Gui, CoreOptions:Add, DropDownList, xp yp-32 w160 AltSubmit vCoreOption_Lightgun gRefreshDeviceList, Zapper (Orange)|Zapper (Gray)|GunCon (USA)|GunCon (Europe)|GunCon (Japan)|GunCon (Blue)|GunCon (Red)
Gui, CoreOptions:Add, Button, x150  w80 h28 vProgressButton2 gCoreOptionsOK Default, &Ok
Gui, CoreOptions:Add, Button, x+10 w80 h28 vProgressButton3 gCoreOptionsCancel, &Cancel
Gui, CoreOptions:-SysMenu
Gui, % "CoreOptions:+Owner" scrollGUI.HWND
Gui, CoreOptions:+HwndCoreOptionsHwnd
Gui, CoreOptions:Show, w334 Hide, Core Options
if(isHeadless)
{
	if(auto_patch_applied)
	{
		gosub, CommitChanges
		ConsoleLog("`nPatch applied!")
	}
	if(argument = "--commit")
	{
		gosub, CommitChanges
		ConsoleLog("`nSettings were reloaded and saved!")
	}
	else if(argument = "--update-core-data")
	{
		ConsoleLog("Updating core data . . .")
		gosub, UpdateCoreData
	}
	else if(argument = "--download")
	{
		if(GetCoresToDownload(cores_to_download, count))
		{
			ConsoleLog("Downloading " count " missing cores . . .")
			gosub, DownloadCores
			GetCoresToDownload(cores_to_download, remaining_cores_count)
			if(remaining_cores_count)
				ConsoleLog("`nWarning: " remaining_cores_count " cores could not be downloaded succesfully.")
			else
				ConsoleLog("`nYou've downloaded all " count " cores succesfully!")
		}
		else
		{
			ConsoleLog("You don't have any missing cores to download.")
		}
	}
	else if(argument = "--scan")
	{
		ConsoleLog("Scanning Content . . .")
		gosub, ScanContent
		ConsoleLog("`nProgress: 100%")
		ConsoleLog("Scanning Complete!")
	}
	else if(argument = "--diag")
	{
		ConsoleLog("Generating Diagnostics . . .")
		gosub, Diagnostics
		ConsoleLog("`nDiagnostics complete!`nFile saved to ""emuvr_diag.zip""")
	}
	else
	{
		ConsoleLog("`nUsage:   ""Game Scanner.exe"" <option>`n")
		ConsoleLog("--commit             Reload and save settings (Fix missing settings files).")
		ConsoleLog("--update-core-data   Update Core Data.")
		ConsoleLog("--download           Downloading missing cores.")
		ConsoleLog("--scan               Scan content.")
		ConsoleLog("--diag               Generate Diagnostics.")
		ConsoleLog("`nPress [Enter] to continue . . .")
		DllCall("FreeConsole")
		ExitApp
	}
	ConsoleLog("`nGame Scanner has finished.`nPress [Enter] to continue . . .")
	DllCall("FreeConsole")
	ExitApp
}
if(auto_patch_applied)
{
	SetTimer, CheckUpdateCoreData, -1000
	Gui +OwnDialogs
	MsgBox, 0x40, %win_title%, RetroArch patch for EmuVR applied successfully!`n`nNote: If you're running this just to *update* your EmuVR version, there's no need to rescan your games at this time.`n`nIf this is your first run, keep going.`n`nEither way, please click [Update Core Data *] to update the needed data for new cores added in this version.
	Gui -OwnDialogs
	if(mediaHasUpdated)
		gosub, SetDatabase
	gosub, CommitChanges
}
if(shouldRestartSteamVR || auto_patch_applied)
{
	gosub, ApplySteamVRBindings
	Process, Exist, vrmonitor.exe
	if((shouldRestartSteamVR || shouldAddEntries == -1) && ErrorLevel)
		gosub, RestartSteamVR
	else
		WriteKey(settings_path, "should_restart_steamvr", "")
}
if(!isHeadless)
	SetTimer, DetectVersion, -1
return
#IfWinActive, EmuVR Game Scanner
^d::gosub, Diagnostics
^s::gosub, CommitChanges
F1::Run, http://www.emuvr.net/wiki/Installation_Guide
^g::
fileListing := true
gosub, Diagnostics
return
~Shift::
GuiControlGet, updateCoreDataButtonText, %HGUI%:, UpdateCoreDataButton
if(!InStr(updateCoreDataButtonText, "*"))
{
	isForcingCoreDataUpdateButton := true
	GuiControl, %HGUI%:Enable, UpdateCoreDataButton
}
return
~Shift Up::
if(isForcingCoreDataUpdateButton)
{
	isForcingCoreDataUpdateButton := false
	GuiControl, %HGUI%:Disable, UpdateCoreDataButton
}
return
#IfWinActive
WheelUp::
WheelDown::
WinGet, minMax, MinMax, % "ahk_id " scrollGUI.hwnd
if(return minMax < 0)
	Goto, WheelPassThrough
msgBoxHwnd := WinExist("ahk_class #32770 ahk_pid " A_Pid)
if(WinExist("ahk_id " msgBoxHwnd, "Tree View"))
	Goto, WheelPassThrough
desktopHwnd := DllCall("GetDesktopWindow")
ControlGet, dropdownActive, Visible,, ComboLBox1, ahk_id %desktopHwnd%
isMainGuiDisabled := !DllCall("IsWindowEnabled", "Ptr", scrollGUI.hwnd)
MouseGetPos,,, mouseWin, mouseControl, 1
WinGet, mousePid, PID, ahk_id %mouseWin%
if(mousePid == A_Pid && (isMainGuiDisabled || msgBoxHwnd || dropdownActive))
	return
if(StartsWith(mouseControl, "ComboBox"))
{
	scrollGUI.Scroll(A_ThisHotkey == "WheelDown", 0, 0x0115, 0)
	return
}
WheelPassThrough:
SendEvent, {%A_ThisHotkey%}
return
Dummy:
return
AddFolderEntry:
max_folders++
Gui, Add, Edit, xs Section w250 -Wrap r1 +E0x10 ReadOnly Hidden vGuiFolderVar_%max_folders%
Gui, Add, Edit, xp yp      w250 -Wrap r1 +E0x10 ReadOnly Hidden vGuiFolderView_%max_folders%
Gui, Add, Button, -Wrap ys-1   x+3   w30 +E0x10 Hidden vBrowseFolder_%max_folders%  gBrowseFolder, ...
Gui, Add, DropDownList, ys  xs+300  w280        Hidden vMediaDropDown_%max_folders% gMediaDropDown, %mediaDropDownList%
Gui, Add, DropDownList, ys          w280        Hidden vCoreDropDown_%max_folders% gCoreDropDown
Gui, Font, s13
Gui, Add, Button, -Wrap ys-1  x+10   w30 h23    Hidden vCoreOptionsButton_%max_folders% gShowCoreOptions, %core_options_icon%
Gui, Font
Gui, Add, Button, -Wrap ys-1  x+10   w30        Hidden vRemoveFolderButton_%max_folders% gRemoveFolder, X
Gui, Add, Text,         ys+3  x+0    w10        Hidden vCoreOption_Mouse_%max_folders%, 0
Gui, Add, Text,         ys+3  x+0    w10        Hidden vCoreOption_Keyboard_%max_folders%, 0
Gui, Add, Text,         ys+3  x+0    w10        Hidden vCoreOption_NoScanlines_%max_folders%, 0
Gui, Add, Text,         ys+3  x+0    w10        Hidden vCoreOption_Lightgun_%max_folders%, 0
Gui, Add, Text,         ys+3  x+0    w10        Hidden vCoreOption_Device_%max_folders%, 0
return
DetectVersion:
emuvr_version := GetEmuVRVersion()
if(!emuvr_version)
	emuvr_version := "Error"
GuiControl, %HGUI%:, guiEmuvrVersion, %emuvr_version%
if(!isHeadless && emuvr_version != "Error" && !ReadBool(settings_path, "ignore_updates"))
	gosub, CheckUpdates
return
UpdateSplash:
splashText=
Loop, 3
	splashText .= A_Index >= (Mod(splashIndex, 4) + 1) ? "  " : " ."
splashIndex++
SplashImage,,, Loading%splashText%
return
CheckUpdates:
Loop, Parse, emuvr_version_urls, |
{
	try
	{
		req := ComObjCreate("Msxml2.XMLHTTP")
		req.open("GET", A_LoopField . "?" . A_TickCount, true)
		req.send()
		while req.readyState != 4
			sleep 50
		versionRequest := req.ResponseText
		if(StartsWith(versionRequest, "emuvr_version = "))
			break
		versionRequest=
	}
	catch {}
}
SetTimer, CheckUpdateCoreData, -100
emuvr_update_version := ReadVarKey(versionRequest, "emuvr_version")
if(emuvr_update_version == "" || CompareVersion(emuvr_update_version, emuvr_version) <= 0)
	return
GuiControl, %HGUI%:Hide, GuiRomsDir
GuiControl, %HGUI%:Show, UpdateLinkGroup
GuiControl, %HGUI%:Show, HideUpdateLink
GuiControl, %HGUI%:Show, UpdateLink
GuiControl, %HGUI%:, UpdateLink, *New version available: <a href="https://www.emuvr.net/wiki/Changelog#Version_%emuvr_update_version%">%emuvr_update_version%</a>
return
HideUpdateLink:
MsgBox, 0x24, EmuVR - Don't Show Updates, This lets you know when there are any new EmuVR versions available to download.`n`nDo you want to disable this?`n`n(To enable it back, click the version number to the left.)
IfMsgBox, Yes
{
	WriteKey(settings_path, "ignore_updates", "true")
	GuiControl, %HGUI%:Hide, UpdateLinkGroup
	GuiControl, %HGUI%:Hide, HideUpdateLink
	GuiControl, %HGUI%:Hide, UpdateLink
	Sleep, -1
	GuiControl, %HGUI%:Show, GuiRomsDir
}
return
GuiEmuvrVersion:
if(ReadBool(settings_path, "ignore_updates"))
{
	MsgBox, 0x24, EmuVR - Check Updates, Automatically check for new updates?`n`n(This will simply let you know if there are any new EmuVR versions to download manually. This is not an auto-updater.)
	IfMsgBox, Yes
	{
		WriteKey(settings_path, "ignore_updates", "")
		gosub, CheckUpdates
	}
}
else
{
	Run, https://www.emuvr.net/wiki/Changelog#Version_%emuvr_version%
}
return
Diagnostics:
IfWinExist, EmuVR Diagnostics ahk_pid %A_Pid%
	return
Gui, % scrollGUI.hwnd ":+OwnDialogs"
if(isDirty)
{
	MsgBox, 0x30, EmuVR Diagnostics, You need to save before generating a diagnostic file.`n`nAfter clicking OK, please click [Save Changes], then try again.
	return
}
if(isHeadless)
{
	FileDelete, %temp_folder%\diag_tmp
	FileAppend, 1`n, %temp_folder%\diag_tmp
}
FileDelete, emuvr_diag.zip.tmp
FileDelete, emuvr_diag.zip
if(FileExist("emuvr_diag.zip"))
{
	if(isHeadless)
	{
		FileAppend, error_could_not_create`n, %temp_folder%\diag_tmp
		ConsoleLog("`nError, could not create a new ""emuvr_diag.zip""! Please check if the previous file is currently opened in another application or if you don't have file access permissions, then try again.")
	}
	else
	{
		MsgBox, 0x10, Diagnostics Error, Error, could not create "emuvr_diag.zip"!`n`nPlease check if the previous file is currently opened in another application or if you don't have file access permissions, then try again.
	}
	return
}
if(!A_IsAdmin)
{
	if(isHeadless)
	{
		FileAppend, error_not_admin`n, %temp_folder%\diag_tmp
		ConsoleLog("`nError: Game Scanner needs admin rights to generate your diagnostics file.")
		return
	}
	else
	{
		Gui, % scrollGUI.hwnd ":+Disabled"
		Progress, w300 ZY10 A,, Generating Diagnostics File..., EmuVR Diagnostics
		loop
		{
			try
			{
				IfExist, %temp_folder%\diag_tmp
					FileDelete, %temp_folder%\diag_tmp
				if(A_IsCompiled)
					RunWait, *RunAs "%A_ScriptFullPath%" /f --diag --admin,, Hide
				else
					RunWait, *RunAs "%A_AhkPath%" /f "%A_ScriptFullPath%" --diag --admin,, Hide
				break
			}
			catch
			{
				MsgBox(0x31, "Diagnostics Error", "Game Scanner needs admin rights to generate your diagnostics file.`n`nIf you want to continue, try again but click ""Yes"" on the next window to give it permission.", "Try Again", "Abort")
				IfMsgBox, Cancel
					break
			}
		}
		SetProgress(0, "")
		Gui, % scrollGUI.hwnd ":-Disabled"
		WinActivate, % "ahk_id " scrollGUI.hwnd
		Goto, DiagComplete
	}
	return
}
Gui, % scrollGUI.hwnd ":+Disabled"
if(isHeadless)
	Progress, w300 ZY10 T,, Generating Diagnostics File..., EmuVR Diagnostics
else
	Progress, w300 ZY10 A,, Generating Diagnostics File..., EmuVR Diagnostics
diagProgressHwnd := WinExist("EmuVR Diagnostics ahk_pid " A_Pid)
SetProgress(10, "N")
FileDelete, %temp_folder%\diag\*
FileRemoveDir, %temp_folder%\diag, 1
FileCreateDir, %temp_folder%\diag
diagResult=
(
[[ DIAGNOSTICS ]]`r
`r
  This text file displays a quick diagnostics of your EmuVR setup.
  If someone has asked for this, upload the full diagnostics file found in:
`r
    EmuVR > Game Scanner > emuvr_diag.zip
`r
  These files are provided to assist with support and are not intended
  for self-troubleshooting, as your issue could be related to anything
  that isn't obvious, so please send it to whoever asked for your diag.
`r
  The report will contain all your settings and the paths of
  your games and labels.`r`n`r`n`r`n
)
if(isHeadless)
	gosub, DetectVersion
version := emuvr_version ? emuvr_version : "Not found!"
assembly_path := emuvr_path . (A_IsCompiled ? "" : "\Build\EmuVR") . "\EmuVR_Data\Managed\Assembly-CSharp.dll"
diagResult .= "[[ EMUVR ]]`r`n`r`nVersion                 (" SubStr(emuvr_date, 1, 10) ")  [" CRC32(assembly_path) "]   [" version "]`r`n`r`n"
SetProgress(15, "N")
cmd = "%sevenzip_path%" l %auto_patch_file% retroarch.exe
retroarchDate7z := RunCmd(cmd)
Loop, Parse, retroarchDate7z, `n, `r
{
	if(InStr(A_LoopField, "retroarch.exe"))
	{
		StringLeft, retroarchDate7z, A_LoopField, 19
		retroarchDate7z := RegExReplace(retroarchDate7z, " |:|-", "")
		break
	}
}
retroarchDate7z += UTC_Delta, Minutes
FormatTime, retroarchDate7z, %retroarchDate7z%, yyyy-MM-dd HH-mm-ss
retroarchDate := FileGetTime(retroarch_dir "\retroarch.exe")
retroarchDebugDate := FileGetTime(retroarch_dir "\retroarch_debug.exe")
retroarchCrc := CRC32(retroarch_dir "\retroarch.exe")
retroarchDebugCrc := CRC32(retroarch_dir "\retroarch_debug.exe")
IfExist, %retroarch_dir%\retroarch.exe
{
	diagResult .= "retroarch.exe           (" SubStr(retroarchDate, 1, 10) ")  [" retroarchCrc "]   "
	if(retroarchDate = retroarchDate7z)
		diagResult .= "[Match]`r`n"
	else
		diagResult .= "[Mismatch]`r`n"
}
else
{
	diagResult .= "retroarch.exe                         [" retroarchCrc "]   [Not found!]`r`n"
}
IfExist, %retroarch_dir%\retroarch_debug.exe
{
	diagResult .= "retroarch_debug.exe     (" SubStr(retroarchDebugDate, 1, 10) ")  [" retroarchDebugCrc "]   "
	if(FileMD5(retroarch_dir "\retroarch_debug.exe") = "F6346DC5A7A8E18C79AE5FB63AFCFEC1")
		diagResult .= "[Match]`r`n"
	else
		diagResult .= "[Mismatch]`r`n"
}
else
{
	diagResult .= "retroarch_debug.exe                   [" retroarchDebugCrc "]   [Not found!]`r`n"
}
gs_file := A_IsCompiled ? A_ScriptName : "Game Scanner.exe"
version_size := DllCall("Version\GetFileVersionInfoSize", "Str", gs_file, "UInt*", 0, "UInt")
VarSetCapacity(version_info, version_size, 0)
DllCall("Version\GetFileVersionInfo", "Str", gs_file, "UInt", 0, "UInt", version_size, "Ptr", &version_info)
DllCall("Version\VerQueryValue", "Ptr", &version_info, "Str", "\VarFileInfo\Translation", "Ptr*", trans_ptr, "UInt*", 0)
DllCall("Version\VerQueryValue", "Ptr", &version_info, "Str", Format("\StringFileInfo\{:04X}{:04X}\ProductVersion", NumGet(trans_ptr+0, 0, "UShort"), NumGet(trans_ptr+0, 2, "UShort")), "Ptr*", ver_ptr, "UInt*", ver_len)
version_date := StrGet(ver_ptr, ver_len, "UTF-16")
diagResult .= gs_file . "        (" SubStr(FileGetTime(gs_file), 1, 10) ")  [" CRC32(gs_file) "]   [" version_date "]`r`n"
if(FileExist(version_dll_path) || FileExist(emuvr_path "\Mods\*.dll"))
	diagResult .= "`r`n`r`n[[ MODS ]]`r`n`r`n"
Loop, %version_dll_path%
	diagResult .= PadText(A_LoopFileName) "(" SubStr(FileGetTime(A_LoopFileLongPath), 1, 10) ")  [" CRC32(A_LoopFileLongPath) "]`r`n"
Loop, %emuvr_path%\Mods\*.dll
	diagResult .= PadText(A_LoopFileName) "(" SubStr(FileGetTime(A_LoopFileLongPath), 1, 10) ")  [" CRC32(A_LoopFileLongPath) "]`r`n"
FileCopy, emuvr_playlist.txt,                         %temp_folder%\diag
FileCopy, manual_playlist.txt,                        %temp_folder%\diag
FileCopy, custom_media.txt,                           %temp_folder%\diag
FileCopy, %emuvr_settings_path%,                      %temp_folder%\diag
FileCopy, %retroarch_dir%\emuvr_override.cfg,         %temp_folder%\diag
FileCopy, %retroarch_dir%\emuvr_core_override.cfg,    %temp_folder%\diag
FileCopy, %retroarch_dir%\retroarch.cfg,              %temp_folder%\diag
FileCopy, %retroarch_dir%\retroarch-core-options.cfg, %temp_folder%\diag
censoredSettings = last_address,host_password,headless_password,headless_cmd_password,headless_webhook
loop, Parse, censoredSettings, `,
{
	if(ReadKey(temp_folder "\diag\settings.ini", A_LoopField))
		WriteKey(temp_folder "\diag\settings.ini", A_LoopField, "XXXXXXXX")
}
FileCopyDir, %retroarch_dir%\config, %temp_folder%\diag\data\_config
FileCopy, %A_AppData%\..\LocalLow\EmuVR\EmuVR\output_log.txt, %temp_folder%\diag\emuvr_log.txt
FileCopy, %emuvr_path%\MelonLoader\Latest.log, %temp_folder%\diag\melon_log.txt
FileCopy, %temp_folder%\cache, %temp_folder%\diag\cache.txt
FileCopy, %emuvr_path%\Custom\UGC\Cache\cache, %temp_folder%\diag\ugc_cache.txt
FileCopy, %emuvr_path%\Custom\UGC\Cache\log.txt, %temp_folder%\diag\ugc_log.txt
SetProgress(20, "N")
Loop, %roms_dir%\*, 0, 1
{
	if(InList(A_LoopFileName, "emuvr_core.txt,emuvr_override_auto.cfg,emuvr_override_custom.cfg,emuvr_netplay_override_custom.cfg,emuvr_opt_override_auto.cfg,emuvr_opt_override_custom.cfg,emuvr_netplay_ex_override.cfg")
		|| (InList(A_LoopFileExt, "cue,gdi,m3u,m3u8,str,evrdos,win") && A_LoopFileSizeKB < 30))
	{
		dir := StrReplace(A_LoopFileDir, roms_dir, temp_folder "\diag\data")
		path := StrReplace(A_LoopFileFullPath, roms_dir, temp_folder "\diag\data")
		FileCreateDir, %dir%
		FileCopy, %A_LoopFileFullPath%, %path%
		FileCopyTime(A_LoopFileFullPath, path, "C")
	}
}
SetProgress(40, "N")
orphans1=
bins=
reg = imS)(*ANYCRLF)^ *FILE "(.*)" [A-Z]+ *$
Loop, %roms_dir%\*.cue, 0, 1
{
	bin=
	FileRead, cueFile, %A_LoopFileFullPath%
	result=
	matchPos=1
	While matchPos := RegExMatch(cueFile, reg, result, matchPos + StrLen(result))
	{
		bin := AbsolutePath(result1, A_LoopFileDir)
		bins .= bin "|"
		if(!FileExist(bin))
			orphans1 .= StrReplace(A_LoopFileFullPath, roms_dir, "") "`r`n" StrReplace(AbsolutePath(bin, A_LoopFileDir), roms_dir, "") "`r`n`r`n"
	}
}
if(orphans1)
{
	orphans1 := "### CUE without BIN ###`r`n`r`n" orphans1
	orphans1 := Trim(orphans1, "`r`n")
}
SetProgress(43, "N")
orphans2=
loop, Parse, database, `n, `r
{
	StringSplit, entry, A_LoopField, |
	folder := entry1
	core   := entry3
	if core in kronos_libretro,mednafen_psx_hw_libretro,mednafen_psx_libretro,mednafen_saturn_libretro,pcsx_rearmed_libretro,yabasanshiro_libretro,yabause_libretro
	{
		loop, %folder%\*.bin, 0, 1
		{
			if(!InStr(bins, A_LoopFileFullPath "|"))
				orphans2 .= StrReplace(A_LoopFileFullPath, roms_dir, "") "`r`n"
		}
	}
}
if(orphans2)
{
	orphans2 := "### BIN without CUE ###`r`n`r`n" orphans2
	orphans2 := Trim(orphans2, "`r`n")
}
if(orphans1 || orphans2)
{
	orphans := orphans1 "`r`n`r`n`r`n" orphans2
	orphans := Trim(orphans, "`r`n")
	FileAppend, %orphans%, %temp_folder%\diag\orphans.txt
}
SetProgress(45, "N")
logList=
Loop, %retroarch_dir%\temp_cache\*_libretro.log, 0, 0
	logList .= A_LoopFileFullPath "`r`n"
Loop, %retroarch_dir%\temp_cache\*_netplay.log, 0, 0
	logList .= A_LoopFileFullPath "`r`n"
if(logList)
{
	FileCreateDir, %temp_folder%\diag\logs
	Sort, logList, R
	logList := Trim(logList, "`r`n")
	Loop, Parse, logList, `n, `r
	{
		if(A_Index > 30)
			break
		logContent=
		FileRead, logContent, %A_LoopField%
		prefix := InStr(A_LoopField, "_netplay.log") ? "copied to your clipboard:" : "--connect"
		logContent := RegExReplace(logContent, "im)(*ANYCRLF)(?<=" . prefix . " )(.*)$", "XXXXXXXX")
		SplitPath, A_LoopField, filename
		FileDelete, %temp_folder%\diag\logs\%filename%
		FileAppend, %logContent%, %temp_folder%\diag\logs\%filename%
		FileGetTime, mTime, %A_LoopField%
		FileGetTime, cTime, %A_LoopField%, C
		FileSetTime, mTime, %temp_folder%\diag\logs\%filename%
		FileSetTime, cTime, %temp_folder%\diag\logs\%filename%, C
	}
}
SetProgress(50, "N")
if(fileListing)
{
	fileListing := RunCmd("dir .. /s")
	FileDelete, %temp_folder%\diag\files_list.txt
	FileAppend, %fileListing%, %temp_folder%\diag\files_list.txt
	fileListing=
}
retroarchList=
retroarchList0=
retroarchList1=
retroarchList2=
retroarchList3=
retroarchList4=
Loop, %retroarch_dir%\*, 2
	retroarchList0 .= PadIfFolder(A_LoopFileFullPath) "`r`n"
Loop, %retroarch_dir%\*, 0
	retroarchList1 .= PadIfFolder(A_LoopFileFullPath) "`r`n"
SetProgress(55, "N")
Loop, %retroarch_dir%\cores\*, 1
	retroarchList2 .= PadIfFolder(A_LoopFileFullPath) "`r`n"
Loop, %retroarch_dir%\info\*, 1
	retroarchList3 .= PadIfFolder(A_LoopFileFullPath) "`r`n"
SetProgress(60, "N")
Loop, %retroarch_dir%\system\*, 1, 1
	retroarchList4 .= PadIfFolder(A_LoopFileFullPath) "`r`n"
SetProgress(65, "N")
retroarchListTemp=
Loop, 5
{
	index := A_Index - 1
	Sort, retroarchList%index%
	retroarchListTemp .= retroarchList%index% "`r`n`r`n"
}
retroarchListTemp2=
Loop, Parse, retroarchListTemp, `n,`r
{
	if(FileExist(A_LoopField) = "D")
		retroarchListTemp2 .= StrReplace(A_LoopField, emuvr_path . "\") . "`r`n"
	else if(InStr(A_LoopField, "Retroarch\cores\"))
		retroarchListTemp2 .= PadText(StrReplace(A_LoopField, emuvr_path . "\"), 60) . FileGetTime(A_LoopField) . "    " . PadText(FileGetSize(A_LoopField, "K") " KB", 8, -8, " ", false) . "`r`n"
	else if(A_LoopField != "")
		retroarchListTemp2 .= PadText(StrReplace(A_LoopField, emuvr_path . "\"), 60) . FileGetTime(A_LoopField) . "`r`n"
	else
		retroarchListTemp2 .= "`r`n"
}
retroarchList=
assetsList1=
assetsList2=
Loop, Parse, retroarchListTemp2, `n,`r
{
	if(StartsWith(A_LoopField, "Retroarch\system\dolphin-emu\"))
		assetsList1 .= A_LoopField . "`r`n"
	else if(StartsWith(A_LoopField, "Retroarch\system\PPSSPP\"))
		assetsList2 .= A_LoopField . "`r`n"
	else
		retroarchList .= A_LoopField . "`r`n"
}
retroarchList := Trim(retroarchList, "`r`n")
FileDelete, %temp_folder%\diag\retroarch_list.txt
FileAppend, %retroarchList%, %temp_folder%\diag\retroarch_list.txt
if(assetsList1 || assetsList2)
{
	assetsList := Trim(assetsList1 "`r`n`r`n" assetsList2, "`r`n")
	FileDelete, %temp_folder%\diag\retroarch_assets.txt
	FileAppend, %assetsList%, %temp_folder%\diag\retroarch_assets.txt
}
SetProgress(70, "N")
gamesList=
Loop, %roms_dir%\*, 1, 1
	gamesList .= PadIfFolder(A_LoopFileFullPath) "`r`n"
if(gamesList)
{
	StringReplace, gamesList, gamesList, %roms_dir%,, All
	Sort, gamesList
	gamesList := Trim(gamesList, "`r`n")
	FileDelete, %temp_folder%\diag\games_list.txt
	FileAppend, %gamesList%, %temp_folder%\diag\games_list.txt
}
SetProgress(80, "N")
customList=
Loop, %emuvr_path%\Custom\*, 0, 1
	customList .= A_LoopFileFullPath "`r`n"
if(customList)
{
	StringReplace, customList, customList, %emuvr_path%\Custom,, All
	Sort, customList
	customList := Trim(customList, "`r`n")
	FileDelete, %temp_folder%\diag\custom_list.txt
	FileAppend, %customList%, %temp_folder%\diag\custom_list.txt
}
SetProgress(85, "N")
biosResult=
lastCore=
Loop, parse, bios_list, `n, `r
{
	StringSplit, biosEntry, A_LoopField, |
	biosCore    := biosEntry1
	biosMedia   := biosEntry2
	biosRelPath := biosEntry3
	biosHash    := biosEntry4
	find := "|" . (biosMedia ? biosMedia "|" : "") . biosCore . "|"
	if(!InStr(database, find))
		continue
	if(biosResult == "")
		biosResult=
(
[[ BIOS ]]`r
`r
  This file lists the expected BIOS files for each chosen core.`r
  For each file placed and named correctly, it will check if your`r
  downloaded BIOS matches Libretro's database, otherwise you've got`r
  an incorrect file and will need to find another one.`r
`r
  Note that not *all* files might be needed for a specific game or`r
  system, this just lists the known database, so be sure to check`r
  each core's BIOS particularities here:`r
  https://docs.libretro.com/library/bios/`r
  http://www.emuvr.net/wiki/Installation_Guide#BIOS_Files`r`n
)
	VarSetCapacity(biosPath, 2048)
	DllCall("GetFullPathName", "str", AbsolutePath(biosRelPath, retroarch_dir "\system"), "uint", 512, "str", biosPath, "str*", 0)
	if(lastCore != biosCore)
	{
		lastCore := biosCore
		biosResult .= "`r`n" StrReplace(CoreToName(biosCore), download_icon, "") "`r`n"
	}
	if(biosCore = "pcsx2_libretro")
	{
		found := false
		Loop, %retroarch_dir%\system\*.bin, 0, 1
		{
			if(A_LoopFileSize == 4194304)
			{
				currentHash := FileMD5(A_LoopFileFullPath)
				if(InStr(biosHash, currentHash))
				{
					relPath := "\" RelativePath(A_LoopFileFullPath)
					biosResult .= PadText(relPath, 50) . "[Match (USA)]" . "`r`n"
					found := true
				}
			}
		}
		if(!found)
			biosResult .= PadText("...", 50) "[No USA BIOS Found!]" . "`r`n"
	}
	else if(biosHash = "asset")
	{
		biosResult .= "System Assets                                     "
		. (FileExist(biosPath) ? "[Found]" : "[Not Found!]") . "`r`n"
	}
	else
	{
		relPath := "\" RelativePath(biosPath)
		biosResult .= PadText(relPath, 50)
		if(FileExist(biosPath))
		{
			currentHash := FileMD5(biosPath)
			biosResult .= (InStr(biosHash, currentHash) ? "[Match]`r`n" : "[Hash mismatch!]`r`n")
		}
		else
		{
			biosResult .= "[Not found!]`r`n"
		}
	}
}
if(biosResult)
{
	biosResult := Trim(biosResult, "`r`n")
	FileDelete, %temp_folder%\diag\bios.txt
	FileAppend, %biosResult%, %temp_folder%\diag\bios.txt
}
SetProgress(95, "N")
gpuInfo=
Loop, Reg, HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}, K
{
	if RegExMatch(A_LoopRegName, "^\d+$")
	{
		regPath = %A_LoopRegKey%\%A_LoopRegSubkey%\%A_LoopRegName%
		RegRead, gpuName, %regPath%, DriverDesc
		RegRead, gpuVersion, %regPath%, DriverVersion
		if(!gpuName)
			continue
		gpuRam := RunCmd("reg query """ regPath """ /v ""HardwareInformation.qwMemorySize""")
		RegExMatch(gpuRam, "REG_QWORD\s+(0x[0-9a-fA-F]+)", result)
		gpuRam := Round((result1 + 0) / 1024 / 1024 / 256) * 256
		gpuInfo .= PadText("`r`nGPU:") gpuName (gpuRam ? "    " gpuRam " MB" : "") "  (" gpuVersion ")"
	}
}
moboInfo := PadText("`r`nMotherboard:") WmiGet("Win32_BaseBoard", "Manufacturer")
moboInfo .= " " WmiGet("Win32_BaseBoard", "Product")
moboInfo .= StrReplace(" (" StrReplace(StrReplace(Trim(WmiGet("Win32_BaseBoard", "Version")), "None", ""), "Not Available", "") ")", " ()", "")
displayInfo=
SysGet, MonitorCount, MonitorCount
SysGet, MonitorPrimary, MonitorPrimary
Loop, %MonitorCount%
{
	SysGet, Monitor, Monitor, %A_Index%
	displayInfo .= PadText("`r`nDisplay" (A_Index > 1 ? " " A_Index : "") ":") (MonitorRight - MonitorLeft) " x " (MonitorBottom - MonitorTop)
	if(A_Index == MonitorPrimary)
	{
		try
		{
			refreshList := WmiGet("Win32_VideoController", "CurrentRefreshRate", true)
			for refreshItem in refreshList
			{
				refresh := refreshItem["CurrentRefreshRate"]
				if refresh is number
				{
					displayInfo .= " (" refresh "Hz)"
					break
				}
			}
		}
	}
}
bootTimeInfo=
bootTime := StrSplit(WmiGet("Win32_OperatingSystem", "LastBootUpTime"), ".")[1]
FormatTime, bootTimePretty, %bootTime%, d
if(bootTime && bootTimePretty)
{
	FormatTime, bootTimeHour, %bootTime%, H
	FormatTime, bootTimePretty, %bootTime% L0x0409, % "MM/dd/yyyy hh:mm " (bootTimeHour < 12 ? "AM" : "PM")
	bootTime -= A_Now, Seconds
	bootTime *= -1
	if(bootTime <= 3600)
		bootTime := Round(bootTime / 60) " minutes"
	else if(bootTime < 7200)
		bootTime := Floor(bootTime / 3600) " hour and " Floor(Mod(bootTime, 3600) / 60) " minutes"
	else if(bootTime <= 10800)
		bootTime := Floor(bootTime / 3600) " hours and " Floor(Mod(bootTime, 3600) / 60) " minutes"
	else if(bootTime <= 86400)
		bootTime := Round(bootTime / 3600) " hours"
	else if(Floor(bootTime / 86400) <= 1)
		bootTime := "1 day"
	else if(Floor(bootTime / 86400) <= 2)
		bootTime := "2 days"
	else
		bootTime := Round(bootTime / 86400) " days"
	bootTimeInfo := PadText("`r`nSystem boot time:") bootTimePretty " (" bootTime " ago)"
}
diagResult .= "`r`n`r`n[[ MISC ]]`r`n"
diagResult .= PadText("`r`nCPU:") WmiGet("Win32_Processor", "Name")
diagResult .= gpuInfo
diagResult .= PadText("`r`nRAM:") StrReplace(format("{:1.3f}", WmiGet("Win32_ComputerSystem", "TotalPhysicalMemory") / 1024 / 1024 / 1000), ".", ",") " MB"
diagResult .= moboInfo
diagResult .= displayInfo
diagResult .= PadText("`r`nSystem language:") GetLanguage()
diagResult .= bootTimeInfo
diagResult .= PadText("`r`nWindows version:")
diagResult .= WmiGet("Win32_OperatingSystem", "Caption")
diagResult .= " " WmiGet("Win32_OperatingSystem", "OSArchitecture")
diagResult .= " (" WmiGet("Win32_OperatingSystem", "Version") ")"
diagResult .= PadText("`r`nWindows path:") WmiGet("Win32_OperatingSystem", "WindowsDirectory")
diagResult .= PadText("`r`nEmuVR installation path:") emuvr_path
diagResult .= (argument2 = "--admin") ? (PadText("`r`nNeeds Admin Mode:") "True" "`r`n") : "`r`n"
FileRead, logFile, %A_AppData%\..\Local\Oculus\DeviceCache.json
Loop, Parse, logFile, `,{}[]
{
	split := StrSplit(Trim(A_LoopField, """"), """:""")
	if(split[1] = "subtype")
		model := Format("{:L}", split[2])
	if(split[1] = "type" && split[2] = "headset")
	{
		if(model = "dk2")
			model = Oculus Rift DK2
		else if(model = "cv1")
			model = Oculus Rift CV1
		else if(SubStr(model, 1, 2) = "km")
			model = Oculus Rift S
		else if(model = "quest")
			model = Oculus Quest
		else if(model = "quest2")
			model = Oculus Quest 2
		else
			model := Format("{:U}", model)
		diagResult .= PadText("`r`nOculus HMD:") model
		model=
	}
}
RegRead, bitrateMbps, HKEY_CURRENT_USER\SOFTWARE\Oculus\RemoteHeadset, BitrateMbps
RegRead, encodeWidth, HKEY_CURRENT_USER\SOFTWARE\Oculus\RemoteHeadset, EncodeWidth
RegRead, distortionCurve, HKEY_CURRENT_USER\SOFTWARE\Oculus\RemoteHeadset, DistortionCurve
if(bitrateMbps != "")
	diagResult .= PadText("`r`nOculus Link Enc. Bitrate:", 30, 2) bitrateMbps " Mbps"
if(encodeWidth != "")
	diagResult .= PadText("`r`nOculus Link Enc. Width:", 30, 2) encodeWidth
if(distortionCurve != "")
	diagResult .= PadText("`r`nOculus Link Dist. Curve:", 30, 2) (distortionCurve = 1 ? "High" : "Low")
oafFile = %temp_folder%\data.sqlite
FileDelete, oafFile
FileCopy, %A_AppData%\Oculus\sessions\_oaf\data.sqlite, %oafFile%, 1
if(FileExist(oafFile))
{
	FileInstall, sqlite3.7z, %temp_folder%\sqlite3.7z, 0
	RunWait, "%sevenzip_path%" e "%temp_folder%\sqlite3.7z" -o"%temp_folder%" -aoa,, Hide
	RunWait, sqlite3.exe "%oafFile%" "select writefile('oafBlob'`, value) from Objects where hashkey = '__LOCAL_MACHINE_PRIMARY_KEY__';", %temp_folder%, Hide
	FileRead, oaf, %temp_folder%\oafBlob
	FileDelete, %temp_folder%\sqlite3.7z
	FileDelete, %temp_folder%\sqlite3.exe
	FileDelete, %temp_folder%\oafBlob
	FileDelete, %oafFile%
	if(oaf)
	{
		pos := RegExMatch(oaf, "render_resolution_width")
		if(pos)
		{
			oculusWidth := SubStr(oaf, pos + 25, 2)
			oculusWidth := NumGet(oculusWidth, 2, "Char") * 256 + NumGet(oculusWidth, 0, "Char")
			oculusHeight := Round((oculusWidth / 16) * 0.5512, 0) * 16
		}
		pos := RegExMatch(oaf, "fps_setting[^s]")
		if(pos)
		{
			oculusRefreshRate := SubStr(oaf, pos + 13, 2)
			oculusRefreshRate := NumGet(oculusRefreshRate, 2, "Char") * 256 + NumGet(oculusRefreshRate, 0, "Char")
		}
		if(oculusWidth)
			diagResult .= PadText("`r`nOculus Link Resolution:", 30, 2) oculusWidth " x " oculusHeight (oculusRefreshRate > 72 ? " (" oculusRefreshRate "Hz)" : "")
		else if(oculusRefreshRate > 72)
			diagResult .= PadText("`r`nOculus Link Refresh Rate:", 30, 2) oculusRefreshRate "Hz"
	}
}
FileRead, logFile, %steamPath%\logs\vrhw_steamvr.vdf
Loop, Parse, logFile, `n, `r
{
	split := StrSplit(Trim(StrReplace(A_LoopField, "`t", ""), """"), """""")
	if(split[1] = "model")
		model := split[2]
	if(split[1] = "class" && (split[2] = "1" || split[2] = "2"))
	{
		diagResult .= PadText("`r`nSteamVR Device:") StrReplace(model, "Miramar", "Oculus Quest 2")
		model=
	}
}
FileRead, steamvrSettings, %steamPath%\config\steamvr.vrsettings
if(steamvrSettings)
{
	group=
	steamvrScaleOverride=
	steamvrScale=
	steamvrEmuvrScale=
	steamvrRefreshRate=
	Loop, Parse, steamvrSettings, `n, `r
	{
		split := StrSplit(A_LoopField, ":", ", """)
		if(split[2] = "{")
			group := split[1]
		if(group = "steamvr" && split[1] = "supersampleManualOverride" && split[2] = "true")
			steamvrScaleOverride := true
		if(group = "steamvr" && split[1] = "supersampleScale")
			steamvrScale := RTrim(Round(split[2], 2), ".0")
		if(group = "steamvr" && split[1] = "preferredRefreshRate")
			steamvrRefreshRate := split[2]
		if(group = "system.generated.emuvr.exe" && split[1] = "resolutionScale")
			steamvrEmuvrScale := RTrim(Round(split[2] * 0.01, 2), ".0")
	}
	diagResult .= PadText("`r`nSteamVR Resolution Scale:", 30, 2)
	if(steamvrEmuvrScale != "")
		diagResult .= steamvrEmuvrScale "x (EmuVR Override)"
	else if(!steamvrScaleOverride)
		diagResult .= "Auto"
	else if(steamvrScale != "")
		diagResult .= steamvrScale "x"
	else if(steamvrSettings != "")
		diagResult .= "1x"
	if(steamvrRefreshRate)
		diagResult .= PadText("`r`nSteamVR Refresh Rate:", 30, 2) steamvrRefreshRate "Hz"
}
if(FileExist(A_MyDocuments "\steamvr"))
{
	missingBindings=
	bindingList = knuckles|holographic|hpmotioncontroller
	Loop, parse, bindingList, |
	{
		if(!FileExist(A_MyDocuments "\steamvr\input\imports\_emuvr_" A_LoopField ".json"))
			missingBindings .= A_LoopField ", "
	}
	if(missingBindings)
		diagResult .= PadText("`r`nSteamVR Bindings Missing:", 30, 2) Trim(missingBindings, ", ")
}
RegRead, vdStreamer, HKEY_LOCAL_MACHINE\SOFTWARE\Virtual Desktop`, Inc.\Virtual Desktop Streamer, Version
if(vdStreamer)
	diagResult .= PadText("`r`nVirtual Desktop Streamer:", 30, 2) vdStreamer
noSystem32 := true
EnvGet, envPath, Path
Loop, parse, envPath, `;
{
	if(A_LoopField = (A_WinDir "\System32"))
	{
		noSystem32 := false
		break
	}
}
if(noSystem32)
	diagResult .= "`r`nIncomplete PATH environment variable."
FileDelete, %temp_folder%\diag\diag.txt
FileAppend, %diagResult%, %temp_folder%\diag\diag.txt
FileDelete, emuvr_diag.zip
diagError := FileExist("emuvr_diag.zip")
if(!diagError)
	RunWait, %comspec% /D /c " "%sevenzip_path%"  a emuvr_diag.zip .\tmp\diag\* -sdel",, Hide
diagError := !FileExist("emuvr_diag.zip")
FileDelete, %temp_folder%\diag\*
FileRemoveDir, %temp_folder%\diag, 1
SetProgress(0, "")
Gui, % scrollGUI.hwnd ":-Disabled"
DiagComplete:
if(isHeadless)
{
	FileDelete, %temp_folder%\diag_tmp
	if(diagError)
	{
		FileAppend, error_could_not_create`n, %temp_folder%\diag_tmp
		ConsoleLog("`nError, could not create a new ""emuvr_diag.zip""! Please check if the previous file is currently opened in another application or if you don't have file access permissions, then try again.")
	}
}
else
{
	FileRead, diag_tmp, %temp_folder%\diag_tmp
	FileDelete, %temp_folder%\diag_tmp
	if(InStr(diag_tmp, "error_could_not_create"))
	{
		MsgBox, 0x10, Diagnostics Error, Error, could not create "emuvr_diag.zip"!`n`nPlease check if the previous file currently opened in another application, or if you don't have file access permissions, then try again.
	}
	else if(InStr(diag_tmp, "error_not_admin"))
	{
		MsgBox(0x10, "Diagnostics Error", "Action needed!`n`nGame Scanner needs admin rights to generate your diagnostics file.`n`n1. IMPORTANT: Please let whoever asked you for this diagnostic file know that you needed to run it again manually with admin rights.`n`n2. Close Game Scanner, right click it and select ""Run as administrator"", then press Ctrl + D again after it's loaded and it should work.", "Ok, I'll do that!", "", "", "100")
	}
	else if(diag_tmp || !FileExist("emuvr_diag.zip"))
	{
		MsgBox, 0x10, Diagnostics Error, Error, the diagnostics file could not be created!
	}
	else
	{
		SetTimer, HookMsgBox, -100
		MsgBox(0x41, "Diagnostics Complete!", "Your diagnostics file is ready!`n`nThe ""emuvr_diag.zip"" file can be found in your`n""Game Scanner"" folder.`n`nClick the button below and it will show you the file.", "Show me the file", "Close", "", 120)
	HookMsgBox:
		IfWinExist, Diagnostics Complete!
			DllCall("SetWindowSubclass", "Ptr", WinExist(), "Ptr", RegisterCallback("DialogProc"), "UPtr", 2, "Ptr", 0)
		return
		DialogProc(hwnd, uMsg, wParam, lParam, uIdSubclass, dwRefData)
		{
			if (uMsg != 0x111 || (wParam & 0xFFFF) != 1)
				return DllCall("DefSubclassProc", "Ptr", hwnd, "UInt", uMsg, "Ptr", wParam, "Ptr", lParam)
			Run, explorer.exe /select`,"%A_WorkingDir%\emuvr_diag.zip"
		}
	}
}
return
CommitChanges:
Loop, %folder_count%
{
	GuiControlGet, item1, %HGUI%:, GuiFolderVar_%A_Index%
	GuiControlGet, item2, %HGUI%:, MediaDropDown_%A_Index%
	GuiControlGet, item3, %HGUI%:, CoreDropDown_%A_Index%
	if(item1 == "" || item2 == "" || item3 == "")
	{
		SoundPlay, *48
		MsgBox, 0x10, Blank Options, There are unselected options in one or more folders.`n`nPlease set Media and Core options for every folder before saving your changes.
		return
	}
}
gosub, CheckUpdateCoreData
SetDirty(false)
shouldUpdateCoresDropDown=
mediaList=
folders=
Loop, parse, database, `n, `r
{
	StringSplit, dataEntry, A_LoopField, |
	entryFolder      := dataEntry1
	entryMedia       := dataEntry2
	entryCore        := dataEntry3
	entryMouse       := dataEntry4
	entryKeyboard    := dataEntry5
	entryNoScanlines := dataEntry6
	entryLightgun    := dataEntry7
	entryDevice      := dataEntry8
	folders   .= entryFolder "`n"
	mediaList .= entryMedia "|"
	emuvrCoreFile         := entryFolder "\emuvr_core.txt"
	disabledEmuvrCoreFile := entryFolder "\disabled_emuvr_core.txt"
	if(FileExist(disabledEmuvrCoreFile))
		FileMove, %disabledEmuvrCoreFile%, %emuvrCoreFile%
	WriteKey(emuvrCoreFile, "media", entryMedia)
	WriteKey(emuvrCoreFile, "core", entryCore)
	if(auto_patch_applied && ReadKey(emuvrCoreFile, "media_type"))
		WriteKey(emuvrCoreFile, "media_type", "")
	if(entryMouse || entryMouse != CoreDefaultOption(entryCore, "mouse", entryFolder))
		WriteKey(emuvrCoreFile, "mouse", entryMouse ? "true" : "false")
	else
		WriteKey(emuvrCoreFile, "mouse", "")
	if(entryKeyboard || entryKeyboard != CoreDefaultOption(entryCore, "keyboard", entryFolder))
		WriteKey(emuvrCoreFile, "keyboard", entryKeyboard ? "true" : "false")
	else
		WriteKey(emuvrCoreFile, "keyboard", "")
	if(entryNoScanlines || entryNoScanlines != CoreDefaultOption(entryCore, "noscanlines"))
		WriteKey(emuvrCoreFile, "noscanlines", entryNoScanlines ? "true" : "false")
	else
		WriteKey(emuvrCoreFile, "noscanlines", "")
	WriteKey(emuvrCoreFile, "lightgun", entryLightgun ? entryLightgun : "")
	if(entryMouse || entryKeyboard || entryLightgun)
		WriteKey(emuvrCoreFile, "device_number", entryDevice)
	else
		WriteKey(emuvrCoreFile, "device_number", "")
	aspectRatio := ReadKey(emuvrCoreFile, "aspect_ratio")
	newAspectRatio := aspectRatio
	if(InList(newAspectRatio, "Auto,auto,-0.97,1.3331"))
		newAspectRatio=
	if(!newAspectRatio)
	{
		if(ListInList(entryMedia "," parent_media[entryMedia], "Nintendo 3DS,Nintendo DS,Game Boy Advance,PSP,Vectrex") || InList(entryCore, "fake08_libretro,retro8_libretro,wgc_libretro"))
			newAspectRatio := "auto"
		else if(StartsWith(entryCore, "mupen64plus_next_"))
			newAspectRatio := "-1.1"
		else if(InList(entryCore, "dosbox_core_libretro,dosbox_svn_libretro,qemu_libretro"))
			newAspectRatio := "-0.97"
		else if(StartsWith(entryCore, "puae"))
			newAspectRatio := "1.3331"
	}
	if(aspectRatio != newAspectRatio)
		WriteKey(emuvrCoreFile, "aspect_ratio", newAspectRatio)
	if(auto_patch_applied
		&& entryCore = "fceumm_libretro"
		&& entryLightgun
		&& entryDevice = "2258"
		&& FileExist(cores_dir "\fceumm_libretro.dll"))
	{
		entryDevice := "2260"
		WriteKey(emuvrCoreFile, "device_number", entryDevice)
		FileDelete, % cores_dir "\fceumm_libretro.dll"
		shouldUpdateCoresDropDown := true
	}
	emuvrOverride=
	emuvrOptOverride=
	emuvrNetOverride=
	emuvrOverrideFile    := entryFolder "\emuvr_override_auto.cfg"
	emuvrOptOverrideFile := entryFolder "\emuvr_opt_override_auto.cfg"
	emuvrNetOverrideFile := entryFolder "\emuvr_netplay_ex_override.cfg"
	FileDelete, %emuvrOverrideFile%
	FileDelete, %emuvrOptOverrideFile%
	FileDelete, %emuvrNetOverrideFile%
	if(entryMouse || entryKeyboard || entryLightgun)
	{
		player = 1
		if(entryDevice >= 2000)
		{
			rest := mod(entryDevice, 1000)
			player := Round((entryDevice - rest) / 1000)
			entryDevice := rest
		}
		if(entryDevice > 1)
		{
			emuvrOverride = %emuvrOverride%`r`ninput_libretro_device_p%player% = "%entryDevice%"
			if(player == 1)
			{
				if(entryLightgun)
				{
					emuvrOverride = %emuvrOverride%`r`ninput_libretro_device_p2 = "0"
					emuvrNetOverride = %emuvrNetOverride%`r`ninput_libretro_device_p2 = "%entryDevice%"
				}
				else
				{
					emuvrOverride = %emuvrOverride%`r`ninput_libretro_device_p2 = "%entryDevice%"
				}
			}
		}
		if(entryLightgun)
		{
			if(entryCore = "fceumm_libretro")
			{
				if(player == 2)
					emuvrOverride .= "`r`n" . ReadOverride("zapper")
				else
					emuvrOverride .= "`r`n" . ReadOverride("zapper_vs")
			}
			if(player == 2)
				emuvrOverride .= "`r`n" . ReadOverride("lightgun_p2")
			if(entryCore == "mame_libretro")
				emuvrOverride .= "`r`n" . ReadOverride("lightgun_mame")
			else
				emuvrOverride .= "`r`n" . ReadOverride("lightgun_aux")
		}
	}
	overrideKeys := GetOverrideKeys(entryCore, entryMedia)
	Loop, Parse, overrideKeys, |
	{
		if(StartsWith(A_LoopField, "!"))
			continue
		overrideContent := "`r`n" . ReadOverride(A_LoopField)
		if(InStr(A_LoopField, "_netplay_"))
			emuvrNetOverride .= overrideContent
		else if(InStr(A_LoopField, "_opt_"))
			emuvrOptOverride .= overrideContent
		else
			emuvrOverride    .= overrideContent
	}
	if(emuvrOverride)
	{
		emuvrOverride := "# This file is automatically generated by Game Scanner.`r`n# Do not edit this file. If you want to add your own`r`n# custom settings for this folder, create a file named`r`n# ""emuvr_override_custom.cfg"" in this same directory,`r`n# then add your overriding RetroArch settings there.`r`n" . emuvrOverride
		FileAppend, %emuvrOverride%, %emuvrOverrideFile%
	}
	if(emuvrOptOverride)
	{
		emuvrOptOverride := "# This file is automatically generated by Game Scanner.`r`n# Do not edit this file. If you want to add your own`r`n# custom core options for this folder, create a file named`r`n# ""emuvr_opt_override_custom.cfg"" in this same directory,`r`n# then add your overriding RetroArch core options there.`r`n" . emuvrOptOverride
		FileAppend, %emuvrOptOverride%, %emuvrOptOverrideFile%
	}
	if(emuvrNetOverride)
	{
		emuvrNetOverride := "# This file is automatically generated by Game Scanner.`r`n# Do not edit this file.`r`n" . emuvrNetOverride
		FileAppend, %emuvrNetOverride%, %emuvrNetOverrideFile%
	}
	if(entryCore == "wgc_libretro")
	{
		found=
		Loop, %entryFolder%\*.win, 0, 1
		{
			found := true
			break
		}
		if(!found)
		{
			example = # Full instructions at https://www.emuvr.net/wiki/Window_Capture`n`n# Write the window title (or part of it) you want to capture,`n# or use your executable filename including ".exe",`n# or just "monitor1", "monitor2" to capture your desktop.`n`n# Write multiple lines and it will periodically`n# check every line, fallbacking to the next one.`n`n# This core only captures the window's image, and`n# you'll still need to start, focus and control`n# the app or game yourself.`n`n# Examples:`n# - Chrome`n# - YouTube`n# - Twitch`n# Stardew Valley`n# notepad.exe`n# pcsx2-qtx64-avx2.exe`n# yuzu.exe`n`n
			FileAppend, %example%# This example will capture your desktop:`nmonitor1`n, %entryFolder%\Example (Desktop).win, CP1252
			FileAppend, %example%# This example will capture the topmost`n# window containing "- Chrome" in its title:`n- Chrome`n, %entryFolder%\Example (Chrome).win, CP1252
		}
	}
}
StringTrimRight, folders, folders, 1
Loop, parse, detectedCoreFileList, `n, `r
{
	field := A_LoopField
	found := false
	Loop, parse, folders, `n, `r
	{
		if(A_LoopField "\emuvr_core.txt" = field)
		{
			found := true
			break
		}
	}
	if(!found)
		FileMove, %A_LoopField%, % StrReplace(A_LoopField, "\emuvr_core.txt", "\disabled_emuvr_core.txt")
}
Sort, folders
Sort, lastCommitedFolders
if(folders != lastCommitedFolders)
	SetScanDirty(true)
lastCommitedFolders := folders
if(shouldUpdateCoresDropDown)
	gosub, UpdateCoresDropDown
mediaList := Trim(mediaList, "|")
Loop, Parse, mediaDropDownList, |
{
	labelFolder := emuvr_path "\Custom\Labels\" RegExReplace(A_LoopField, "[\/:*?\""<>|]", "_")
	if(InList(A_LoopField, mediaList, "|"))
		FileCreateDir, %labelFolder%
	else
		FileRemoveDir, %labelFolder%
}
SetDirty(false)
GuiControl, %HGUI%:Focus, ScanButton
return
DetectFolders:
database=
lastCommitedFolders=
detectedCoreFileList=
Loop, %roms_dir%\*, 2, 1
{
	emuvrCoreFile := GetCoreRecursive(A_LoopFileFullPath)
	if(emuvrCoreFile && !InStr(detectedCoreFileList, emuvrCoreFile))
	{
		detectedCoreFileList .= emuvrCoreFile "`n"
		SplitPath, emuvrCoreFile,, newFolder
		DBAppendFolder(newFolder)
		lastCommitedFolders .= newFolder "`n"
	}
}
StringTrimRight, detectedCoreFileList, detectedCoreFileList, 1
StringTrimRight, lastCommitedFolders, lastCommitedFolders, 1
Sort, database
Sort, detectedCoreFileList
Sort, lastCommitedFolders
if(auto_patch_applied && CompareVersion(prevEmuvrVersion, "1.0.9.1") < 1)
	StringReplace, database, database, |PlayStation 2|play_libretro|, |PlayStation 2|pcsx2_libretro|, 1
gosub, ReloadDatabase
return
RevertChanges:
Gui +OwnDialogs
SoundPlay, *32
MsgBox(0x21, "Revert Changes", "This will discard your current changes and return to the last saved state.`n`nAre you sure?", "&Revert")
IfMsgBox, Cancel
	return
gosub, DetectFolders
SetDirty(false)
GuiControl, %HGUI%:Focus, emptyAddFolder
return
AutoDetectFolders:
Gui +OwnDialogs
SoundPlay, *64
MsgBox(0x41, "Autofill", "Autofill will search for known folder names in your Content Folder and try to assign the most probable system for each one not already in your list.`n`nSubfolders of added/matched folders will be ignored.`n`nPlease check for missing or mismatched folders/systems to add manually afterwards.", "&Autofill")
IfMsgBox, Cancel
	return
autoDetectedFolders=
Loop, %roms_dir%\*, 2, 1
{
	folderPath := A_LoopFileFullPath
	skip := false
	foundFolders := Trim(autoDetectedFolders "`n" database, "`n")
	Loop, Parse, foundFolders, `n
	{
		StringSplit, dataEntry, A_LoopField, |
		if(InStr(folderPath, dataEntry1 "\") || folderPath = dataEntry1)
		{
			skip := true
			break
		}
	}
	if(skip)
		continue
	foundMedia := AutoDetectFolderMedia(folderPath)
	if(foundMedia)
	{
		if(autoDetectedFolders != "")
			autoDetectedFolders .= "`n"
		autoDetectedFolders .= folderPath "|" foundMedia "|" 1
	}
}
database := Trim(database "`n" autoDetectedFolders, "`n")
gosub, ReloadDatabase
if(autoDetectedFolders)
{
	SetDirty(true)
	gosub, SetDatabase
	autoDetectedCount := 0
	Loop, Parse, autoDetectedFolders, `n, `r
		autoDetectedCount++
	missedFolders=
	Loop, %roms_dir%\*, 2, 0
	{
		if(!InStr(database, A_LoopFileFullPath) && !StartsWith(A_LoopFileName, "ExampleSystemFolder"))
			missedFolders .= "\" A_LoopFileName "`n"
	}
	missedFolders := Trim(missedFolders, "`n")
	msg = New detected folders: %autoDetectedCount%`n`n`nATTENTION!`n`nPlease don't forget to manually check for missing or mismatched folders/systems and add them manually!`n`nAutofill just saves you some time, but it might not guess *all* your system folders correctly.
	if(missedFolders)
		msg = %msg%`n`n`nThe following top level folders did not match any known name and were *not* added automatically:`n`n%missedFolders%
	SoundPlay, *64
	MsgBox, 0x30, Autofill Completed, %msg%
}
else
{
	SoundPlay, *64
	MsgBox, 0x40, Autofill Completed, No *new* folders detected at this time. All recognizable folder names have already been detected and added.`n`nIf you still have any system folder missing from your list, please add them manually using the  [ Add Folder ... ]  button.
}
return
AutoDetectFolderMedia(folderPath)
{
	global prediction_list, mediaDropDownList
	SplitPath, folderPath, folderName
	nameNeedles := folderName "`n" RegExReplace(folderName, " ?\(.*\)", "")
	nameNeedles .= "`n" StrReplace(nameNeedles, " ", "")
	nameNeedles .= "`n" StrReplace(nameNeedles, "-", "")
	nameNeedles .= "`n" StrReplace(nameNeedles, "_", "")
	nameNeedles .= "`n" StrSplit(folderName, " ")[1]
	nameNeedles := RemoveDuplicates(nameNeedles)
	foundMedia=
	Loop, parse, nameNeedles, `n
	{
		name := A_LoopField
		Loop, parse, prediction_list, `n
		{
			Split(media, matchList, "|", A_LoopField)
			if(InList(name, matchList) && InList(media, mediaDropDownList, "|"))
			{
				foundMedia := media
				break
			}
			if(foundMedia)
				break
		}
	}
	return foundMedia
}
ReloadDatabase:
GuiControlGet, lastFocusedControl, %HGUI%:FocusV
SendMessage, 0x0B, 0,,, ahk_id %HGUI%
databaseIsLocked := true
Loop, %max_folders%
{
	GuiControl, %HGUI%:Hide, GuiFolderView_%A_Index%
	GuiControl, %HGUI%:Hide, BrowseFolder_%A_Index%
	GuiControl, %HGUI%:Hide, MediaDropDown_%A_Index%
	GuiControl, %HGUI%:Hide, CoreDropDown_%A_Index%
	GuiControl, %HGUI%:Hide, CoreOptionsButton_%A_Index%
	GuiControl, %HGUI%:Hide, RemoveFolderButton_%A_Index%
}
folder_count = 0
Loop, parse, database, `n, `r
{
	folder_count++
	StringSplit, dataEntry, A_LoopField, |
	entryFolder      := dataEntry1
	entryMedia       := dataEntry2
	entryCore        := dataEntry3
	entryMouse       := dataEntry4
	entryKeyboard    := dataEntry5
	entryNoScanlines := dataEntry6
	entryLightgun    := dataEntry7
	entryDevice      := dataEntry8
	if(folder_count > max_folders)
		gosub, AddFolderEntry
	GuiControl, %HGUI%:Show, GuiFolderView_%A_Index%
	GuiControl, %HGUI%:Show, BrowseFolder_%A_Index%
	GuiControl, %HGUI%:Show, MediaDropDown_%A_Index%
	GuiControl, %HGUI%:Show, CoreDropDown_%A_Index%
	GuiControl, %HGUI%:Show, CoreOptionsButton_%A_Index%
	GuiControl, %HGUI%:Show, RemoveFolderButton_%A_Index%
	GuiControl, %HGUI%:, GuiFolderVar_%A_Index%, %entryFolder%
	GuiControl, %HGUI%:, GuiFolderView_%A_Index%, % RelativePath(entryFolder, roms_dir)
	GuiControl, %HGUI%:, CoreDropDown_%A_Index%, |
	if(auto_patch_applied)
	{
		updatedMedia := GetUpdatedMedia(entryMedia)
		if(updatedMedia)
			entryMedia := updatedMedia
	}
	corenames=
	if(InStr("|" mediaDropDownList "|", "|" entryMedia "|"))
	{
		mediaIndex := -1
		for i, item in mediaDropDownArray
		{
			if(item = entryMedia)
			{
				mediaIndex := i
				break
			}
		}
		GuiControl, %HGUI%:Choose, MediaDropDown_%A_Index%, |%mediaIndex%
		corenames := CoresFromMedia(entryMedia)
		GuiControl, %HGUI%:, CoreDropDown_%A_Index%, %corenames%
	}
	else
	{
		GuiControl, %HGUI%:Choose, MediaDropDown_%A_Index%, 0
	}
	if(InStr(corenames "|", "|" CoreToName(entryCore) "|"))
	{
		GuiControl, %HGUI%:ChooseString, CoreDropDown_%A_Index%, % "|" CoreToName(entryCore)
	}
	else
	{
		GuiControl, %HGUI%:Choose, CoreDropDown_%A_Index%, 1
		GuiControlGet, corename, %HGUI%:, CoreDropDown_%A_Index%
		entryCore        := NameToCore(corename)
		entryMouse       := CoreDefaultOption(entryCore, "mouse", entryFolder)
		entryKeyboard    := CoreDefaultOption(entryCore, "keyboard", entryFolder)
		entryNoScanlines := CoreDefaultOption(entryCore, "noscanlines", entryFolder)
		entryLightgun    := CoreDefaultOption(entryMedia, "lightgun", entryFolder)
		entryDevice      := GetCoreDeviceOrDefault(entryCore, "", GetDeviceOption(entryMouse, entryKeyboard, entryLightgun))
	}
	GuiControl, %HGUI%:, CoreOption_Mouse_%A_Index%,       %entryMouse%
	GuiControl, %HGUI%:, CoreOption_Keyboard_%A_Index%,    %entryKeyboard%
	GuiControl, %HGUI%:, CoreOption_NoScanlines_%A_Index%, %entryNoScanlines%
	GuiControl, %HGUI%:, CoreOption_Lightgun_%A_Index%,    %entryLightgun%
	GuiControl, %HGUI%:, CoreOption_Device_%A_Index%,      %entryDevice%
}
GuiControlGet, pos1, %HGUI%:pos, RemoveFolderButton_%folder_count%
if(folder_count == 0)
{
	GuiControlGet, pos1, %HGUI%:pos, RemoveFolderButton_1
	pos1Y -= pos1H
}
emptyY := pos1Y + pos1H + 6
GuiControl, %HGUI%:Move, EmptyAddFolder,          % "Y" emptyY
GuiControl, %HGUI%:Move, EmptyMediaDropDown,      % "Y" emptyY + 1
GuiControl, %HGUI%:Move, EmptyCoreDropDown,       % "Y" emptyY + 1
GuiControl, %HGUI%:Move, EmptyCoreOptionsButton,  % "Y" emptyY
GuiControl, %HGUI%:Move, EmptyRemoveFolderButton, % "Y" emptyY
GuiControlGet, pos2, %HGUI%:pos, FoldersGroupBox
GuiControl, %HGUI%:Move, FoldersGroupBox, % "H" emptyY - pos2Y + 35
Sleep, -1
databaseIsLocked := false
SendMessage, 0x0B, 1,,, ahk_id %HGUI%
WinSet, Redraw,, ahk_id %HGUI%
GuiControlGet, isVisible, %HGUI%:Visible, %lastFocusedControl%
GuiControlGet, isEnabled, %HGUI%:Enabled, %lastFocusedControl%
GuiControl, %HGUI%:Focus, % (isVisible && isEnabled) ? lastFocusedControl : "emptyAddFolder"
Gui, %HGUI%:Submit, NoHide
gosub, UpdateGuiSize
return
SetDatabase:
if(databaseIsLocked)
	return
oldDatabase := database
database=
Loop, %folder_count%
{
	GuiControlGet, item1, %HGUI%:, GuiFolderVar_%A_Index%
	GuiControlGet, item2, %HGUI%:, MediaDropDown_%A_Index%
	GuiControlGet, item3, %HGUI%:, CoreDropDown_%A_Index%
	GuiControlGet, item4, %HGUI%:, CoreOption_Mouse_%A_Index%
	GuiControlGet, item5, %HGUI%:, CoreOption_Keyboard_%A_Index%
	GuiControlGet, item6, %HGUI%:, CoreOption_NoScanlines_%A_Index%
	GuiControlGet, item7, %HGUI%:, CoreOption_Lightgun_%A_Index%
	GuiControlGet, item8, %HGUI%:, CoreOption_Device_%A_Index%
	database .= "`n" item1 "|" item2 "|" NameToCore(item3) "|" item4 "|" item5 "|" item6 "|" item7 "|" item8
}
database := Trim(database, "`n")
if(oldDatabase != database)
	SetDirty(true)
return
UpdateGuiSize:
if(!scrollGUI.HWND)
	return
scrollGUI.AdjustToChild()
Gui, % scrollGUI.HWND ":+MinSizex500"
if (A_ScreenDPI > 100 && !hideWindow)
	Gui, % scrollGUI.HWND ":Show", w1000 h%window_height%
return
DBAppendFolder(newFolder)
{
	global database
	emuvrCoreFile := newFolder "\emuvr_core.txt"
	IfNotExist, %emuvrCoreFile%
		emuvrCoreFile := newFolder "\disabled_emuvr_core.txt"
	if(database != "")
		database .= "`n"
	media       := ReadKey(emuvrCoreFile, "media")
	core        := StrSplit(ReadKey(emuvrCoreFile, "core"), "|")[1]
	mouse       := ReadKey(emuvrCoreFile, "mouse")
	keyboard    := ReadKey(emuvrCoreFile, "keyboard")
	noscanlines := ReadKey(emuvrCoreFile, "noscanlines")
	lightgun    := ReadKey(emuvrCoreFile, "lightgun")
	device      := ReadKey(emuvrCoreFile, "device_number")
	database .= newFolder
	database .= "|" (media ? media : AutoDetectFolderMedia(newFolder))
	database .= "|" (core ? core : "?")
	if(core)
	{
		mouse       := GetCoreOptionOrDefault(core, mouse, "mouse")
		keyboard    := GetCoreOptionOrDefault(core, keyboard, "keyboard")
		noscanlines := GetCoreOptionOrDefault(core, noscanlines, "noscanlines")
		lightgun    := GetMediaLightgunOrDefault(media, lightgun)
		device      := GetCoreDeviceOrDefault(core, device, GetDeviceOption(mouse, keyboard, lightgun))
		database .= "|" mouse
		database .= "|" keyboard
		database .= "|" noscanlines
		database .= "|" lightgun
		database .= "|" device
	}
	else
	{
		database .= "|?|?|?|?"
	}
}
DBReplaceFolder(newFolder, index)
{
	global database
	tempDatabase := database
	database=
	Loop, parse, tempDatabase, `n
	{
		if(A_Index != index)
			database .= "`n" A_LoopField
		else
			DBAppendFolder(newFolder)
	}
	StringTrimLeft, database, database, 1
}
BrowseFolder:
Gui, %HGUI%:Submit, NoHide
if(InStr(A_GuiControl, "AddFolder"))
{
	newFolder := NewFolderDialog(roms_dir)
	if(newFolder)
	{
		DBAppendFolder(newFolder)
		gosub, ReloadDatabase
		Loop, 100
			scrollGUI.Scroll(3, 0, 0x0115, 0)
		SetDirty(true)
		gosub, SetDatabase
	}
}
else
{
	index := SubStr(A_GuiControl, InStr(A_GuiControl, "_") + 1)
	oldFolder := GuiFolderVar_%index%
	addedIndex := index
	newFolder := NewFolderDialog(GetParentDir(oldFolder))
	if(newFolder && newFolder != oldFolder)
	{
		DBReplaceFolder(newFolder, index)
		gosub, ReloadDatabase
		SetDirty(true)
		gosub, SetDatabase
	}
}
return
NewFolderDialog(folder := "")
{
	Gui +OwnDialogs
	global roms_dir, scrollGUI, database, dropFolder
	if(folder == "")
		folder := roms_dir
	if(dropFolder)
		newFolder := dropFolder
	else
		newFolder := SelectFolderEx(folder, "Choose content subfolder", scrollGUI.HWND)
	dropFolder=
	if(newFolder && newFolder != folder)
	{
		if(!InStr(newFolder, roms_dir) || newFolder = roms_dir)
		{
			SoundPlay, *48
			MsgBox, 0x10, Change Folder, Please select a folder inside your designated roms directory:`n`n%roms_dir%
			return ""
		}
		if(InStr(database, newFolder "|"))
		{
			SoundPlay, *48
			MsgBox, 0x10, Change Folder, This folder has already been added. Please choose a different folder.
			return ""
		}
		return newFolder
	}
	return ""
}
RefreshDeviceList:
Gui, CoreOptions:Submit, NoHide
if(A_GuiControl = "CoreOption_Lightgun_Toggle")
{
	if(CoreOption_Lightgun_Toggle)
	{
		GuiControl, CoreOptions:, CoreOption_Mouse, 0
		GuiControl, CoreOptions:, CoreOption_Keyboard, 0
		GuiControl, CoreOptions:Choose, CoreOption_Lightgun, % GetMediaLightgunOrDefault(MediaDropDown_%coreOptionsIndex%, "true")
	}
	else
	{
		GuiControl, CoreOptions:Choose, CoreOption_Lightgun, 0
	}
}
else if(CoreOption_Mouse || CoreOption_Keyboard)
{
	GuiControl, CoreOptions:, CoreOption_Lightgun_Toggle, 0
}
GuiControlGet, lightgun, CoreOptions:, CoreOption_Lightgun_Toggle
GuiControl, % "CoreOptions:" (lightgun ? "Show" : "Hide"), CoreOption_Lightgun
enableDevice := CoreOption_Mouse || CoreOption_Keyboard || CoreOption_Lightgun_Toggle
GuiControl, % "CoreOptions:" (enableDevice ? "Enable" : "Disable"), CoreOption_Device_Label
GuiControl, % "CoreOptions:" (enableDevice ? "Enable" : "Disable"), CoreOption_Device
Gui, CoreOptions:Submit, NoHide
GuiControlGet, core, CoreOptions:, CoreOptions_Core
deviceOption := GetDeviceOption(CoreOption_Mouse, CoreOption_Keyboard, CoreOption_Lightgun_Toggle)
deviceList := StrReplace(GetCoreDevices(core, deviceOption), ",", "|")
deviceList := (InStr(deviceList, "1|") == 1) ? SubStr(deviceList, 3) : deviceList
GuiControl, CoreOptions:, CoreOption_Device, % "|1|" deviceList
if(!InStr(A_GuiControl, "CoreOptionsButton_"))
{
	defaultDevice := GetCoreDeviceOrDefault(core, "", deviceOption)
	GuiControl, CoreOptions:Text, CoreOption_Device, %defaultDevice%
}
return
DeviceNumberValidate:
Gui, CoreOptions:Submit, NoHide
deviceNumber := RegExReplace(CoreOption_Device, "[^0-9]", "")
if(deviceNumber == CoreOption_Device)
	return
if(deviceNumber == "")
	deviceNumber = 1
GuiControl, CoreOptions:Text, CoreOption_Device, %deviceNumber%
return
MediaDropDown:
index := SubStr(A_GuiControl, InStr(A_GuiControl, "_") + 1)
oldMedia := %A_GuiControl%
Gui, %HGUI%:Submit, NoHide
if(StartsWith(%A_GuiControl%, "===") || %A_GuiControl% == " ")
{
	mediaIndex := -1
	for i, item in mediaDropDownArray
	{
		if(item = oldMedia)
		{
			mediaIndex := i
			break
		}
	}
	GuiControl, %HGUI%:Choose, MediaDropDown_%index%, |%mediaIndex%
	Gui, %HGUI%:Submit, NoHide
	return
}
oldCore_%index% := CoreDropDown_%index%
corenames := CoresFromMedia(%A_GuiControl%)
if(oldMedia = %A_GuiControl%)
{
	GuiControl, +AltSubmit, CoreDropDown_%index%
	GuiControlGet, coreIndex,, CoreDropDown_%index%
	GuiControl, -AltSubmit, CoreDropDown_%index%
	GuiControl, %HGUI%:, CoreDropDown_%index%, %corenames%
	GuiControl, %HGUI%:Choose, CoreDropDown_%index%, |%coreIndex%
}
else
{
	GuiControl, %HGUI%:, CoreDropDown_%index%, %corenames%
	if(oldCore_%index% != "" && InStr(corenames, "|" oldCore_%index%))
		GuiControl, %HGUI%:ChooseString, CoreDropDown_%index%, % "|" oldCore_%index%
	else
		GuiControl, %HGUI%:Choose, CoreDropDown_%index%, |1
}
gosub, SetDatabase
return
CoreDropDown:
if(!databaseIsLocked)
{
	Gui, %HGUI%:Submit, NoHide
	index := SubStr(A_GuiControl, InStr(A_GuiControl, "_") + 1)
	core := NameToCore(CoreDropDown_%index%)
	media := MediaDropDown_%index%
	GuiControlGet, folder, %HGUI%:, GuiFolderVar_%index%
	emuvrCoreFile := GetCoreRecursive(folder "\emuvr_core.txt")
	fileCore := ReadKey(emuvrCoreFile, "core")
	mouse=
	keyboard=
	noscanlines=
	lightgun=
	device=
	if(fileCore != "" && fileCore = core)
	{
		mouse       := GetCoreOptionOrDefault(fileCore, ReadKey(emuvrCoreFile, "mouse"), "mouse")
		keyboard    := GetCoreOptionOrDefault(fileCore, ReadKey(emuvrCoreFile, "keyboard"), "keyboard")
		noscanlines := GetCoreOptionOrDefault(fileCore, ReadKey(emuvrCoreFile, "noscanlines"), "noscanlines")
		lightgun    := GetMediaLightgunOrDefault(fileCore, ReadKey(emuvrCoreFile, "lightgun"))
		device      := GetCoreDeviceOrDefault(fileCore, ReadKey(emuvrCoreFile, "device_number"), GetDeviceOption(mouse, keyboard, lightgun))
	}
	else
	{
		mouse       := CoreDefaultOption(core, "mouse", folder)
		keyboard    := CoreDefaultOption(core, "keyboard", folder)
		noscanlines := CoreDefaultOption(core, "noscanlines", folder)
		lightgun    := CoreDefaultOption(media, "lightgun", folder)
		device      := GetCoreDeviceOrDefault(core, "", GetDeviceOption(mouse, keyboard, lightgun))
	}
	GuiControl, %HGUI%:, CoreOption_Mouse_%index%, %mouse%
	GuiControl, %HGUI%:, CoreOption_Keyboard_%index%, %keyboard%
	GuiControl, %HGUI%:, CoreOption_NoScanlines_%index%, %noscanlines%
	GuiControl, %HGUI%:, CoreOption_Lightgun_%index%, %lightgun%
	GuiControl, %HGUI%:, CoreOption_Device_%index%, %device%
}
gosub, SetDatabase
return
CoresFromMedia(media)
{
	global media_cores_list, core_corename_list
	tempMedia=
	tempCores=
	cores=
	Loop, parse, media_cores_list, `n
	{
		Split(tempMedia, tempCores, A_Tab, A_LoopField)
		if(tempMedia = media)
		{
			cores := tempCores
			break
		}
	}
	corenames=
	Loop, parse, core_corename_list, `n
	{
		templine := A_LoopField
		Loop, parse, cores, |
		{
			if(StartsWith(templine, A_LoopField "|"))
				corenames .= "|" CoreToName(A_LoopField)
		}
	}
	if(corenames == "")
		corenames := "|" CoreToName("wgc_libretro")
	return corenames
}
CoreDefaultOption(core, option, folder = "")
{
	global core_options_list, prediction_list_lg, parent_media
	result := 0
	options=
	found=
	Loop, Parse, core_options_list, `n, `r
	{
		Split(tempcore, options, A_Tab, A_LoopField)
		if(tempcore = core || tempcore = parent_media[core])
		{
			found := true
			break
		}
	}
	if(found)
	{
		option0=
		StringSplit, tempoption, options, |
		if(option = "mouse")
			result := tempoption1
		else if(option = "keyboard")
			result := tempoption2
		else if(option = "noscanlines")
			result := tempoption3
		else if(option = "lightgun")
			result := tempoption4
	}
	if(folder)
	{
		SplitPath, folder, folderName
		if(((option = "mouse" || option = "keyboard") && RegExMatch(folderName, "i)[^a-zA-Z0-9]" option "\W?$"))
			|| (option = "lightgun" && RegExMatch(folderName, "i)[^a-zA-Z0-9](" prediction_list_lg ")\W?$")))
		{
			result := 1
		}
	}
	if(result && option = "lightgun")
		result := GetMediaLightgunOrDefault(core, "true")
	return result
}
GetCoreOptionOrDefault(core, value, option)
{
	if(value = "true")
		return 1
	else if(value = "false")
		return 0
	else
		return CoreDefaultOption(core, option)
}
GetDeviceOption(mouse, keyboard, lightgun)
{
	deviceOption=
	if(mouse || keyboard)
		deviceOption := "mouse"
	else if(lightgun)
		deviceOption := "lightgun"
	return deviceOption
}
GetCoreDevices(core, option)
{
	global core_devices_list
	result=
	devices=
	found=
	Loop, Parse, core_devices_list, `n, `r
	{
		Split(tempcore, devices, A_Tab, A_LoopField)
		if(tempcore = core)
		{
			found := true
			break
		}
	}
	if(found)
	{
		StringSplit, tempdevices, devices, |
		if(option = "mouse" || option = "keyboard")
			result := tempdevices1
		else if(option = "lightgun")
			result := tempdevices2
	}
	return result
}
GetCoreDeviceOrDefault(core, value, option)
{
	if(option == "")
		return 1
	if value is integer
	{
		if(value < 1)
			return 1
		else
			return value
	}
	else
	{
		devices := GetCoreDevices(core, option)
		if(devices == "")
			return 1
		StringSplit, tempdevice, devices, `,
		return tempdevice1
	}
}
GetMediaLightgunOrDefault(media, value)
{
	global mediafile, coresoptionsfile, parent_media
	if(value = "true")
	{
		mediaList := ReadVarKey(mediafile, media) "|" ReadVarKey(mediafile, parent_media[media])
		Loop, parse, mediaList, |
		{
			result := ReadVarKey(coresoptionsfile, A_LoopField)
			if(result)
				return result
		}
		return 1
	}
	else if(value >= 1 && value <= 7)
	{
		return value
	}
	return 0
}
RemoveFolder:
removedIndex := SubStr(A_GuiControl, InStr(A_GuiControl, "_") + 1)
DBRemoveFolder(removedIndex)
gosub, ReloadDatabase
SetDirty(true)
return
DBRemoveFolder(index)
{
	global database
	tempDatabase=
	Loop, parse, database, `n
	{
		if(A_Index != index)
			tempDatabase .= A_LoopField "`n"
	}
	StringTrimRight, database, tempDatabase, 1
}
SetDirty(newDirty)
{
	global
	isDirty := newDirty
	GuiControl, % HGUI (isDirty ? ":Enable" : ":Disable"), CommitChangesButton
	GuiControl, % HGUI (isDirty ? ":Enable" : ":Disable"), RevertChangesButton
	GuiControl, % HGUI ((!isDirty && folder_count) ? ":Enable" : ":Disable"), ScanButton
	GuiControl, % HGUI ((GetCoresToDownload() && !isDirty) ? ":Enable" : ":Disable"), DownloadCoresButton
}
SetScanDirty(newScanDirty)
{
	global
	isScanDirty := newScanDirty
	scanDirtyString := isScanDirty ? "true" : ""
	if(scanDirtyString != ReadKey(settings_path, "should_scan"))
		WriteKey(settings_path, "should_scan", scanDirtyString)
	GuiControl, %HGUI%:, ScanButton, % isScanDirty ? "  Scan Games for EmuVR *" : "Scan Games for EmuVR"
}
SetDownloadDirty(newDownloadDirty)
{
	global
	isDownloadDirty := newDownloadDirty
	GuiControl, % HGUI (isDownloadDirty ? ":Enable" : ":Disable"), DownloadCoresButton
}
GuiEscape:
GuiClose:
if(isHeadless || WinExist("EmuVR Diagnostics ahk_pid " A_Pid))
	return
Gui +OwnDialogs
if(isDirty)
{
	SoundPlay, *32
	MsgBox(0x33, "Exiting - Save Changes?", "Do you want to save your changes?", "&Save", "Do&n't save", "Go &back")
	IfMsgBox, Yes
		gosub, CommitChanges
	IfMsgBox, Cancel
		return
}
if(!isDirty && GetCoresToDownload())
{
	SoundPlay, *32
	MsgBox(0x33, "Exiting - Download Missing Cores?", "If you don't download the missing cores set to your folders, you won't be able to play those games in EmuVR.`n`nWhat do you want to do?", "&Download", "&Ignore", "Go &back")
	IfMsgBox, Yes
		gosub, DownloadCores
	IfMsgBox, Cancel
		return
}
if(isScanDirty)
{
	if(isDirty)
	{
		SoundPlay, *32
		MsgBox(0x31, "Exiting - Rescan new folders?", "You've added, removed or swapped folders in your last commit.`n`nA new Game Scan is recommended to update your EmuVR content.`n`nYou also have unsaved changes: you'll need to go back and choose between Commiting or Reverting your new changes before being able to Scan.", "Go &back", "&Exit")
		IfMsgBox, Ok
			return
	}
	else
	{
		SoundPlay, *32
		MsgBox(0x33, "Exiting - Rescan new folders?", "You've added, removed or swapped folders.`n`nA new Game Scan is recommended to update the available content for EmuVR.", "&Scan", "Do&n't scan", "Go &back")
		IfMsgBox, Yes
			gosub, ScanContent
		IfMsgBox, Cancel
			return
	}
}
if(scrollGUI.Height != 500 && !hideWindow)
	WriteKey(settings_path, "window_height", scrollGUI.Height)
ExitApp
ExitApp
#IfWinActive
^Esc::ExitApp
AddUnique(item, ByRef list, delimiter = "|")
{
	unique := true
	Loop, parse, list, %delimiter%
	{
		if(A_LoopField = item)
		{
			unique := false
			break
		}
	}
	if(unique)
	{
		if(list != "")
			list .= delimiter
		list .= item
	}
}
CoreToName(core)
{
	global core_corename_list
	Loop, parse, core_corename_list, `n
	{
		Split(tempcore, tempname, "|", A_LoopField)
		if(tempcore = core)
			return tempname
	}
	return "(?) " core
}
NameToCore(name)
{
	global core_corename_list
	Loop, parse, core_corename_list, `n
	{
		Split(tempcore, tempname, "|", A_LoopField)
		if(tempname = name)
			return tempcore
	}
}
MediaToMediaType(media)
{
	global media_mediatype_list, parent_media
	Loop, parse, media_mediatype_list, `n
	{
		Split(tempmedia, tempmediatype, A_Tab, A_LoopField)
		if(tempmedia = media || tempmedia = parent_media[media])
			return tempmediatype
	}
}
WriteKey(path, key, value)
{
	static error_char := Chr(0xfffd)
	FileRead, file, %path%
	if(InStr(file, error_char))
		FileRead, file, *P1252 %path%
	if(value != "")
		value := key " = """ value """"
	reg = im)(*ANYCRLF)^\Q%key%\E *= *["“”](.*)["“”] *$
	result := RegExReplace(file, reg, value, count)
	StringReplace, result, result, `n`n, `n, All
	StringReplace, result, result, `r`r, `r, All
	StringReplace, result, result, `r`n`r`n, `r`n, All
	StringReplace, result, result, `r`n`r`n, `r`n, All
	result := Trim(result, "`r`n")
	if(value != "" && count == 0)
		result := Trim(RTrim(result, "`r`n") . "`r`n" . value, "`r`n")
	FileDelete, %path%
	FileAppend, %result%, %path%
}
RemoveDuplicates(List = "",delimiter = "`n")
{
	Loop, Parse, List, %delimiter%
		List := (A_Index = 1 ? A_LoopField : List . (InStr(delimiter List delimiter
	,delimiter A_LoopField delimiter) ? "" : delimiter A_LoopField))
	return List
}
SelectFolderEx(StartingFolder := "", Prompt := "", OwnerHwnd := 0, OkBtnLabel := "")
{
	Static OsVersion := DllCall("GetVersion", "UChar")
	, IID_IShellItem := 0
	, InitIID := VarSetCapacity(IID_IShellItem, 16, 0)
	& DllCall("Ole32.dll\IIDFromString", "WStr", "{43826d1e-e718-42ee-bc55-a1e261c37bfe}", "Ptr", &IID_IShellItem)
	, Show := A_PtrSize * 3
	, SetOptions := A_PtrSize * 9
	, SetFolder := A_PtrSize * 12
	, SetTitle := A_PtrSize * 17
	, SetOkButtonLabel := A_PtrSize * 18
	, GetResult := A_PtrSize * 20
	SelectedFolder := ""
	If (OsVersion < 6)
	{
		FileSelectFolder, SelectedFolder, *%StartingFolder%, 3, %Prompt%
		Return SelectedFolder
	}
	OwnerHwnd := DllCall("IsWindow", "Ptr", OwnerHwnd, "UInt") ? OwnerHwnd : 0
	If !(FileDialog := ComObjCreate("{DC1C5A9C-E88A-4dde-A5A1-60F82A20AEF7}", "{42f85136-db7e-439c-85f1-e4075d135fc8}"))
		Return ""
	VTBL := NumGet(FileDialog + 0, "UPtr")
	DllCall(NumGet(VTBL + SetOptions, "UPtr"), "Ptr", FileDialog, "UInt", 0x00002028, "UInt")
	If (StartingFolder <> "")
		If !DllCall("Shell32.dll\SHCreateItemFromParsingName", "WStr", StartingFolder, "Ptr", 0, "Ptr", &IID_IShellItem, "PtrP", FolderItem)
			DllCall(NumGet(VTBL + SetFolder, "UPtr"), "Ptr", FileDialog, "Ptr", FolderItem, "UInt")
	If (Prompt <> "")
		DllCall(NumGet(VTBL + SetTitle, "UPtr"), "Ptr", FileDialog, "WStr", Prompt, "UInt")
	If (OkBtnLabel <> "")
		DllCall(NumGet(VTBL + SetOkButtonLabel, "UPtr"), "Ptr", FileDialog, "WStr", OkBtnLabel, "UInt")
	If !DllCall(NumGet(VTBL + Show, "UPtr"), "Ptr", FileDialog, "Ptr", OwnerHwnd, "UInt")
	{
		If !DllCall(NumGet(VTBL + GetResult, "UPtr"), "Ptr", FileDialog, "PtrP", ShellItem, "UInt")
		{
			GetDisplayName := NumGet(NumGet(ShellItem + 0, "UPtr"), A_PtrSize * 5, "UPtr")
			If !DllCall(GetDisplayName, "Ptr", ShellItem, "UInt", 0x80028000, "PtrP", StrPtr)
				SelectedFolder := StrGet(StrPtr, "UTF-16"), DllCall("Ole32.dll\CoTaskMemFree", "Ptr", StrPtr)
			ObjRelease(ShellItem)
		}
	}
	If (FolderItem)
		ObjRelease(FolderItem)
	ObjRelease(FileDialog)
	Return SelectedFolder
}
WM_DROPFILES(WParam, LParam, Msg, HWND)
{
	Gui +OwnDialogs
	Static DragQueryFile := "Shell32.dll\DragQueryFile" . (A_IsUnicode ? "W" : "A")
	Global DropTarget, dropFolder
	Dropped := ""
	Files := DllCall(DragQueryFile, "Ptr", WParam, "UInt", -1, "Ptr", 0, "UInt", 0, "UInt")
	Length := DllCall(DragQueryFile, "Ptr", WParam, "UInt", 0, "Ptr", 0, "UInt", 0, "UInt") + 1
	VarSetCapacity(File, Length * (A_IsUnicode ? 2 : 1), 0)
	DllCall(DragQueryFile, "Ptr", WParam, "UInt", 0, "Str", File, "UInt", Length, "UInt")
	DllCall("Shell32.dll\DragFinish", "Ptr", WParam)
	if(FileExist(file) == "D")
	{
		dropFolder := file
		gosub, BrowseFolder
	}
	else
	{
		SoundPlay, *48
		MsgBox, 0x10, Error, Please use folders only.
	}
	Return 0
}
WM_LBUTTONDOWN(WParam, LParam, Msg, HWND)
{
	if(StartsWith(A_GuiControl, "CoreDropDown_") && (WParam & 0x0004))
	{
		ControlGet, list, List,,, ahk_id %HWND%
		wgc := CoreToName("wgc_libretro")
		if(!InStr(list, wgc))
			GuiControl,, %A_GuiControl%, %wgc%
	}
}
WM_SETCURSOR()
{
	static isShowingTooltip, hoveringControl, prevHoveringControl, hoveringControlHwnd
	SetTimer, CheckControl, % isShowingTooltip ? -1 : -50
	return
CheckControl:
	MouseGetPos,,,, hoveringControlHwnd, 2
	GuiControlGet, hoveringControl, Name, %hoveringControlHwnd%
	if(prevHoveringControl == hoveringControl)
		return
	prevHoveringControl := hoveringControl
	if(hoveringControl == "UpdateCoreDataButton")
	{
		SetTimer, DisplayToolTip, -300
	}
	else if(isShowingTooltip)
	{
		ToolTip
		isShowingTooltip := false
	}
	return
DisplayToolTip:
	if(hoveringControl == "UpdateCoreDataButton")
	{
		GuiControlGet, text,, %hoveringControlHwnd%
		if(!InStr(text, "*"))
		{
			isShowingTooltip := true
			ToolTip, Your Core Data is already up to date
		}
	}
	return
}
MsgBox(Options := "", Title := "", Text := "Press Ok to Continue.", B1 := "", B2 := "", B3 := "", W = "", Time := "")
{
	If (B1 != "") || (B2 != "") || (B3 != "")
		SetTimer, ChangeButtonNames, 10
	MsgBox, % Options, EmuVR_Msgbox, % Text, % Time
	Return
ChangeButtonNames:
	SetWinDelay, -1
	SetControlDelay, -1
	IfWinNotExist, EmuVR_Msgbox
		Return
	SetTimer, ChangeButtonNames, off
	WinActivate, EmuVR_Msgbox
	WinSetTitle, A,, % Title
	ControlSetText, Button1, % (B1 = "") ? "&Ok" : B1, % Title
	Try ControlSetText, Button2, % (B2 = "") ? "&Cancel" : B2, % Title
		Try ControlSetText, Button3, % (B3 = "") ? "&Close" : B3, % Title
			sizes =
	sizes := StrSplit(W, "|")
	Loop, % sizes.MaxIndex()
	{
		index := sizes.MaxIndex() + 1 - A_Index
		width := sizes[index]
		ControlGetPos, x,, w,, Button%index%
		offset += width - w
		x -= offset
		ControlMove, Button%index%, x,, %width%
	}
	Return
}
ShowCoreOptions:
Gui, %HGUI%:Submit, NoHide
coreOptionsIndex := SubStr(A_GuiControl, InStr(A_GuiControl, "_") + 1)
GuiControlGet, mouse,    %HGUI%:, CoreOption_Mouse_%coreOptionsIndex%
GuiControlGet, keyboard, %HGUI%:, CoreOption_Keyboard_%coreOptionsIndex%
GuiControlGet, lightgun, %HGUI%:, CoreOption_Lightgun_%coreOptionsIndex%
GuiControlGet, device,   %HGUI%:, CoreOption_Device_%coreOptionsIndex%
corename := StrReplace(CoreDropDown_%coreOptionsIndex%, download_icon, "")
GuiControl, CoreOptions:, CoreOptionsName, %corename%
GuiControl, CoreOptions:, CoreOptions_Core, % NameToCore(CoreDropDown_%coreOptionsIndex%)
GuiControl, CoreOptions:, CoreOption_Mouse, % mouse
GuiControl, CoreOptions:, CoreOption_Keyboard, % keyboard
GuiControl, CoreOptions:, CoreOption_Lightgun_Toggle, % (lightgun > 0)
GuiControl, CoreOptions:Choose, CoreOption_Lightgun, % lightgun
gosub, RefreshDeviceList
GuiControl, CoreOptions:Text, CoreOption_Device, %device%
GuiControl, CoreOptions:, UpdateCore, Update Core
if(FileExist(cores_dir "\" NameToCore(CoreDropDown_%coreOptionsIndex%) ".dll"))
	GuiControl, CoreOptions:Enable, UpdateCore
else
	GuiControl, CoreOptions:Disable, UpdateCore
Gui, % scrollGUI.HWND ":+Disabled"
Gui, CoreOptions:Show, xCenter yCenter
GuiControl, CoreOptions:Focus, CoreOption_Mouse
return
UpdateCore:
Gui +OwnDialogs
GuiControl, CoreOptions:Disable, UpdateCore
coreDeletionFailed=
coreToDelete := cores_dir "\" NameToCore(CoreDropDown_%coreOptionsIndex%) ".dll"
coreBackup := coreToDelete ".bak"
FileCopy, %coreToDelete%, %coreBackup%, 1
FileDelete, %coreToDelete%
if(FileExist(coreToDelete))
{
	Process, Exist, retroarch.exe
	if(ErrorLevel)
	{
		MsgBox(0x31, "EmuVR Game Scanner - Update Core Failed", "The core could not be updated. A lingering RetroArch instance was detected and it might be locking the core file.`n`nAttempt to kill it and continue the update process?", "&Kill It", "Cancel")
		IfMsgBox, Ok
		{
			Loop, 10
			{
				Process, Exist, retroarch.exe
				raPid := ErrorLevel
				if(raPid)
				{
					Process, Close, %raPid%
					Process, WaitClose, %raPid%, 2
				}
			}
			FileDelete, %coreToDelete%
			if(FileExist(coreToDelete))
				coreDeletionFailed := true
		}
		else
		{
			coreDeletionFailed := true
		}
	}
	else
	{
		coreDeletionFailed := true
	}
	if(coreDeletionFailed)
	{
		MsgBox(0x30, "EmuVR Game Scanner - Update Core Failed", "The core could not be updated. `n`nTry to delete the following file manually:`n\EmuVR\RetroArch\cores\" NameToCore(CoreDropDown_%coreOptionsIndex%) ".dll`n`nClick the button below to confirm you've deleted the file and continue the process.", "&It's gone now", "", "", "120")
		if(FileExist(coreToDelete))
		{
			MsgBox, 0x30, EmuVR Game Scanner - Update Core Failed, % "Core update failed.`n`nThis core can't be updated until this file can be succesfully deleted:`n\EmuVR\RetroArch\cores\" NameToCore(CoreDropDown_%coreOptionsIndex%) ".dll"
			FileDelete, %coreBackup%
			GuiControl, CoreOptions:Enable, UpdateCore
			return
		}
	}
}
cores_to_download_override := NameToCore(CoreDropDown_%coreOptionsIndex%)
Gui, CoreOptions:+Disabled
gosub, DownloadCores
if(!FileExist(coreToDelete))
{
	FileMove, %coreBackup%, %coreToDelete%
	gosub, UpdateCoreNamesList
	gosub, UpdateCoresDropDown
	GuiControl, CoreOptions:Enable, UpdateCore
}
else
{
	GuiControl, CoreOptions:, UpdateCore, Core Updated!
	FileDelete, %coreBackup%
}
return
ListExtensions:
Gui +OwnDialogs
core         := NameToCore(CoreDropDown_%coreOptionsIndex%)
coreInfoFile := cores_info_dir "\" core ".info"
currentMedia := MediaDropDown_%coreOptionsIndex%
if(!FileExist(coreInfoFile))
{
	MsgBox, 0x30, Supported File Types, % StrReplace(CoreDropDown_%coreOptionsIndex%, "(?) ") "`n`nThis core doesn't have any file extensions data yet.`n`nYou need to click [Update Core Data] before scanning (or add your accompanying .info file manually to ""EmuVR\RetroArch\info\""), or else no games will be detected from this folder."
	return
}
extensions := RegExReplace(StrReplace(ReadKey(coreInfoFile, "supported_extensions"), "|", ","), "(zip|7z)", "")
if(core = "ffmpeg_libretro")
	extensions := "str," extensions
else if(core = "dosbox_pure_libretro")
	extensions := "dosz,zip,evrdos," . RegExReplace(extensions, "(exe,|com,|bat,|dosz,)", "")
else if(StartsWith(core, "dosbox_"))
	extensions := "evrdos"
else if(core = "scummvm_libretro")
	extensions := "scummvm"
else if(ListInList(currentMedia "," parent_media[currentMedia], "Arcade,Neo Geo (Cartridge),Sega Dreamcast") || RegExMatch(core, "^(fbneo|fbalpha|mame)"))
	extensions := "zip,7z," extensions
Loop, 4
	extensions := StrReplace(extensions, ",,", ",")
if(!extensions)
	extensions := "zip"
extensions := "," Trim(extensions, ",")
extensions := StrReplace(extensions, ",", "`n.")
MsgBox, 0x40, Supported File Types, % CoreDropDown_%coreOptionsIndex% "`n`nWhen clicking [Scan Games for EmuVR], this core will accept files of the following types:`n" extensions
return
CoreOptionsOK:
Gui, % scrollGUI.HWND ":-Disabled"
Gui, CoreOptions:Submit
GuiControl, %HGUI%:, CoreOption_Mouse_%coreOptionsIndex%,    %CoreOption_Mouse%
GuiControl, %HGUI%:, CoreOption_Keyboard_%coreOptionsIndex%, %CoreOption_Keyboard%
GuiControl, %HGUI%:, CoreOption_Lightgun_%coreOptionsIndex%, %CoreOption_Lightgun%
GuiControl, %HGUI%:, CoreOption_Device_%coreOptionsIndex%,   %CoreOption_Device%
SetDirty(true)
gosub, SetDatabase
return
CoreOptionsGuiEscape:
CoreOptionsGuiClose:
CoreOptionsCancel:
Gui, % scrollGUI.HWND ":-Disabled"
Gui, CoreOptions:Cancel
return
ProgressButton:
GuiControlGet, currentProgressButtonName,, ProgressButton
if(currentProgressButtonName == "&Abort")
{
	shouldAbortScan := true
	SoundPlay, *64
}
else if currentProgressButtonName in &Close,&OK
{
	Gui, % scrollGUI.HWND ":-Disabled"
	Gui, Progress:Cancel
	GuiControlGet, isEnabled, %HGUI%:Enabled, ScanButton
	GuiControl, %HGUI%:Focus, % isEnabled ? "ScanButton" : "emptyAddFolder"
}
SetProgress(0, "", false)
gosub, CleanTempFiles
return
AbortScan:
shouldAbortScan := false
GuiControl, Progress:, ScanTitle, Scan Aborted
Gui, Progress:Font, s12 w400
GuiControl, Progress:Font, ScanTextRetroarch
GuiControl, Progress:Font, ScanTextEmuVR
GuiControl, Progress:Font, ScanTextRetroarchPercentage
GuiControl, Progress:Font, ScanTextEmuVRPercentage
GuiControl, Progress:, ScanTextRetroarch, RetroArch
GuiControl, Progress:, ScanTextEmuVR, EmuVR
GuiControl, Progress:, ProgressButton, &Close
SetProgress(0, "", false)
return
ResetProgress:
GuiControl, Progress:, ScanTitle, Detecting New Content . . .
Gui, Progress:Font, s12 w400
GuiControl, Progress:Font, ScanTextRetroarch
GuiControl, Progress:Font, ScanTextEmuVR
GuiControl, Progress:Font, ScanTextRetroarchPercentage
GuiControl, Progress:Font, ScanTextEmuVRPercentage
GuiControl, Progress:, ScanTextRetroarch, RetroArch
GuiControl, Progress:, ScanTextEmuVR, EmuVR
GuiControl, Progress:, ScanTextRetroarchPercentage, 0`%
GuiControl, Progress:, ScanTextEmuVRPercentage, 0`%
GuiControl, Progress:, ScanTextPercentage, 0`%
GuiControl, Progress:, ScanProgressBar, 0
GuiControl, Progress:, ScanCurrentFileName,
GuiControl, Progress:, ProgressButton, &Abort
scanProgress=
scanItemPath=
SetProgress(0, "", false)
return
ProgressGuiEscape:
ProgressGuiClose:
gosub, ProgressButton
return
CleanTempFiles:
FileDelete, %temp_folder%\retroarch_in
FileDelete, %temp_folder%\retroarch_out
FileDelete, %temp_folder%\retroarch_stdout
FileDelete, %temp_folder%\crc_in
FileDelete, %temp_folder%\crc_out
FileDelete, %temp_folder%\*.dll.zip
if(scanPID)
	RunWait, %comspec% /D /c taskkill /f /t /pid %scanPID%,, Hide
if(downloaderPID)
	RunWait, %comspec% /D /c taskkill /f /t /pid %downloaderPID%,, Hide
downloaderPID=
return
CleanExampleFiles:
if(FileGetSize("emuvr_playlist.txt") < 10)
	return
canClear=
Loop, %roms_dir%\*, 2
{
	if(!StartsWith(A_LoopFileName, "ExampleSystemFolder"))
	{
		canClear := true
		break
	}
}
if(!canClear)
	return
FileDelete, %roms_dir%\COPY YOUR GAMES HERE, ONE FOLDER FOR EACH SYSTEM
for _,char in ["X","Y","Z"]
	FileRemoveDir, %roms_dir%\ExampleSystemFolder%char%
canClear=
Loop, %emuvr_path%\Custom\Labels\\*, 2
{
	if(!StartsWith(A_LoopFileName, "ExampleSystemFolder"))
	{
		canClear := true
		break
	}
}
if(!canClear)
	return
for _,char in ["X","Y","Z"]
	FileRemoveDir, %emuvr_path%\Custom\Labels\ExampleSystemFolder%char%
return
ScanUpdateProgress:
if(shouldAbortScan)
{
	if(scanPID)
		RunWait, %comspec% /D /c taskkill /f /t /pid %scanPID%,, Hide
	SetTimer, ScanUpdateProgress, Off
	return
}
if(scanUpdateMode = "retroarch")
{
	tailLines := 10
	tailPath := temp_folder "\retroarch_stdout"
	scanReg := "\[EMUVR_PLAYLIST\]\: (\d+\/\d+)\: Scanning (.+)\.\.\."
}
else if(scanUpdateMode = "zip")
{
	tailLines := 3000
	tailPath := temp_folder "\crc_out"
	scanReg := "^(Listing archive:) (.+)"
}
else if(scanUpdateMode = "normal")
{
	tailLines := 10
	tailPath := temp_folder "\crc_out"
	scanReg := "^ *(\d+)% \d+ (.+)$"
}
tail := FileGetTail(tailPath, tailLines, true)
Loop, Parse, tail, `n, `r
{
	if(RegExMatch(A_LoopField, scanReg, result))
	{
		if(scanUpdateMode = "retroarch")
		{
			Split(scanPart, scanTotal, "/", result1)
			scanProgress := Round(scanPart / scanTotal * 100)
		}
		else if(scanUpdateMode = "zip")
		{
			Loop, parse, crcZipList, `n
			{
				if(A_LoopField = result2)
				{
					newScanProgress := Round(A_Index / (crcZipListCount + crcNormalListCount) * 95)
					if(newScanProgress > scanProgress)
						scanProgress := newScanProgress
					break
				}
			}
		}
		else if(scanUpdateMode = "normal")
		{
			listCount := crcZipListCount + crcNormalListCount
			scanProgress := Round(((result1 / 100) * (crcNormalListCount / listCount) + (crcZipListCount / listCount)) * 95)
		}
		scanItemPath := StrReplace(result2, emuvr_path "\Games", "...")
		break
	}
}
if(scanProgress < 1)
	scanProgress := 1
retroarchMode := (scanUpdateMode = "retroarch")
scanTotalProgress := Round(scanProgress * (retroarchMode ? 0.8 : 0.2)) + (retroarchMode ? 0 : 80)
temp := retroarchMode ? "RetroArch" : "EmuVR"
GuiControl, Progress:, ScanText%temp%Percentage, %scanProgress%`%
GuiControl, Progress:, ScanTextPercentage,       %scanTotalProgress%`%
GuiControl, Progress:, ScanProgressBar,          %scanTotalProgress%
GuiControl, Progress:, ScanCurrentFileName,      %scanItemPath%
SetProgress(scanTotalProgress, "N", false)
return
ScanContent:
ignoreCache := GetKeyState("Shift")
Loop, %folder_count%
{
	GuiControlGet, coreName, %HGUI%:, CoreDropDown_%A_Index%
	if(InStr(coreName, "(?) ") && !isHeadless)
	{
		MsgBox(0x31, "EmuVR Game Scanner - Warning", "Attention!`n`nYou still need to click  [Update Core Data *]  before scanning (or add your accompanying .info file manually to ""EmuVR\RetroArch\info\"").`n`nSome of your selected cores still need data about compatible file types.`n`nThis means each core displaying a ""(?)"" won't be able to detect any games.", "Go &Back", "Scan Anyway")
		IfMsgBox, Ok
			return
		else
			break
	}
}
gosub, ResetProgress
Gui, Progress:Show, xCenter yCenter
Gui, % scrollGUI.HWND ":+Disabled"
shouldAbortScan := false
if(ignoreCache)
	GuiControl, Progress:, ScanTitle, Detecting Content (Cache Refresh) . . .
FileRead, manualPlaylistTemp, manual_playlist.txt
manualPlaylistTemp := Trim(manualPlaylistTemp, "`r`n")
add=
manualIgnoreList=
emuvrPlaylist=
Loop, parse, manualPlaylistTemp, `n, `r
{
	index := Mod(A_Index - 1, 3)
	if(index == 0)
	{
		add := false
		if(!RegExMatch(A_LoopField, "i)^Games\\.+\..+"))
			continue
		path := AbsolutePath(A_LoopField, emuvr_path)
		if(pos := RegExMatch(path, "i)(.zip|.7z)\K#"))
			filePath := SubStr(path, 1, pos - 1)
		else
			filePath := path
		if(!FileExist(filePath))
			continue
		add := true
	}
	if(index == 1 && add)
	{
		if(!A_LoopField)
			SplitPath, filePath,,,, name
		else
			name := A_LoopField
	}
	if(index == 2 && add && (InStr(A_LoopField, "|crc") || InStr(A_LoopField, "|serial")))
	{
		emuvrPlaylist .= path "`n" name "`n" A_LoopField "`n"
		manualIgnoreList .= filePath "`n"
	}
}
cueCache   := {}
folderData := {}
scanCache=
retroarchScanDatabaseList=
retroarchScanList=
emuvrScanList=
Loop, %roms_dir%\*, 2, 1
{
	if(shouldAbortScan)
	{
		gosub, AbortScan
		return
	}
	emuvrCoreFile := GetCoreRecursive(A_LoopFileFullPath)
	if(!emuvrCoreFile)
		continue
	core := ReadKey(emuvrCoreFile, "core")
	coreInfoFile := cores_info_dir "\" core ".info"
	currentMedia := ReadKey(emuvrCoreFile, "media")
	isDisc := ListInList(currentMedia "," parent_media[currentMedia], "3DO,GameCube,Neo Geo CD,Nintendo 3DS,PC Engine CD / TurboGrafx-CD,PC-FX,Philips CDi,PlayStation,PlayStation 2 (CD),PlayStation 2 (DVD),PSP,Sega CD / Sega Mega-CD,Sega Saturn,Video (DVD),Video (VHS),Wii") || (StartsWith(core, "dosbox_") && core != "dosbox_pure_libretro")
	extensions := StrReplace(ReadKey(coreInfoFile, "supported_extensions"), "|", ",")
	if(core = "ffmpeg_libretro")
		extensions := "str," extensions
	else if(core = "dosbox_pure_libretro")
		extensions := "dosz,zip,evrdos," . RegExReplace(extensions, "(exe,|com,|bat,|dosz,)", "")
	else if(StartsWith(core, "dosbox_"))
		extensions := "evrdos"
	else if(core = "scummvm_libretro")
		extensions := "scummvm"
	if(isDisc)
		extensions := StrReplace(StrReplace(extensions, "7z", ""), "zip", "")
	Loop, 5
		extensions := StrReplace(extensions, ",,", ",")
	if(!extensions)
		extensions := "zip"
	Sort, extensions, D`, U
	extensions := Trim(extensions, ",")
	isArcade := ListInList(currentMedia "," parent_media[currentMedia], "Arcade,Neo Geo (Cartridge),Sega Dreamcast") || RegExMatch(core, "^(fbneo|fbalpha|mame)") || InList(extensions, "zip|zip,7z|7z,zip", "|")
	databaseList=
	databaseListTemp := ReadKey(coreInfoFile, "database")
	if(isArcade)
	{
		databaseListTemp .= "|FB Alpha - Arcade Games|FBNeo - Arcade Games|MAME"
		Sort, databaseListTemp, UD|
	}
	Loop, parse, databaseListTemp, |
	{
		databaseEntry := retroarch_dir "\database\rdb\" A_LoopField ".rdb"
		if(FileExist(databaseEntry))
			databaseList .= databaseEntry "|"
	}
	databaseList := Trim(databaseList, "|")
	SplitPath, emuvrCoreFile,, retroarchScanDatabaseEntry
	retroarchScanDatabaseEntry .= "\>"
	if(databaseList && !InStr(retroarchScanDatabaseList, retroarchScanDatabaseEntry))
		retroarchScanDatabaseList .= retroarchScanDatabaseEntry . databaseList "`n"
	folderData[emuvrCoreFile] := { "core": core, "extensions": extensions, "media": currentMedia, "isArcade": isArcade }
	cueBinsTemp := {}
	cueBins := {}
	if(InList("cue", extensions))
	{
		reg = imS)(*ANYCRLF)^ *FILE "(.*)" [A-Z]+ *$
		Loop, %A_LoopFileFullPath%\*.cue
		{
			FileRead, cueFile, %A_LoopFileFullPath%
			result=
			matchPos=1
			While matchPos := RegExMatch(cueFile, reg, result, matchPos + StrLen(result))
				cueBinsTemp[A_LoopFileFullPath] .= AbsolutePath(result1, A_LoopFileDir) "|"
		}
	}
	if(InList("gdi", extensions))
	{
		reg = \s\"(.*(bin|raw))\"|(\S*\.(bin|raw))
		Loop, %A_LoopFileFullPath%\*.gdi
		{
			FileRead, gdiFile, %A_LoopFileFullPath%
			Loop, Parse, gdiFile, `n, `r
			{
				RegExMatch(A_LoopField, reg, result)
				if(result != "")
					cueBinsTemp[A_LoopFileFullPath] .= AbsolutePath(result, A_LoopFileDir) "|"
			}
		}
	}
	for key, value in cueBinsTemp
	{
		Loop, parse, % Trim(key "|" value, "|"), "|"
			cueBins[A_LoopField] := {"cue" : key, "hash" : FileGetSize(A_LoopField) "," FileGetTime(A_LoopField, true, "M", "yyyyMMddHHmmss")}
	}
	m3uEntries=
	if(ListInList("m3u,m3u8", extensions))
	{
		Loop, %A_LoopFileFullPath%\*.m3u
		{
			FileRead, m3uFile, %A_LoopFileFullPath%
			loop, Parse, m3uFile, `n, `r
				m3uEntries .= AbsolutePath(A_LoopField, A_LoopFileDir) "`n"
		}
	}
	Loop, %A_LoopFileFullPath%\*
	{
		if(!InList(A_LoopFileExt, extensions))
		{
			if(isDisc || (A_LoopFileExt != "zip" && A_LoopFileExt != "7z"))
				continue
		}
		if(InStr(manualIgnoreList, A_LoopFileFullPath "`n"))
			continue
		if(cueBins[A_LoopFileFullPath])
		{
			cue := cueBins[A_LoopFileFullPath].cue
			if(!cueCache[cue])
				cueCache[cue] := {"hashA": "", "hashB" : currentMedia "," core ","}
			cueCache[cue].hashA .= cueBins[A_LoopFileFullPath].hash ","
			if(cue != A_LoopFileFullPath)
				continue
		}
		if(m3uEntries && InList(A_LoopFileFullPath, m3uEntries, "`n"))
			continue
		if(isArcade
			&& A_LoopFileExt = "chd"
			&& (A_LoopFileDir "\emuvr_core.txt" != emuvrCoreFile)
			&& FileExist(A_LoopFileDir ".zip"))
			continue
		if(A_LoopFileName = "neogeo.zip")
			continue
		emuvrScanList .= A_LoopFileFullPath "`n"
		if(!cueBinsTemp[A_LoopFileFullPath])
		{
			scanCache .= A_LoopFileFullPath "|"
			. A_LoopFileSize ","
			. FileGetTime(A_LoopFileFullPath, true, "M", "yyyyMMddHHmmss") ","
			. currentMedia ","
			. core ","
			. "`n"
		}
		if(databaseList
			&& core != "ffmpeg_libretro"
			&& core != "imageviewer_libretro"
			&& core != "pcsx2_libretro"
			&& core != "fake08_libretro"
			&& core != "retro8_libretro"
			&& currentMedia != "Nintendo 3DS"
			&& parent_media[currentMedia] != "Nintendo 3DS"
			&& A_LoopFileExt != "gdi"
			&& A_LoopFileExt != "rvz"
			&& !InStr(core, "dosbox_"))
		{
			retroarchScanList .= A_LoopFileFullPath "`n"
		}
	}
}
emuvrScanList     := Trim(emuvrScanList, "`n")
retroarchScanList := Trim(retroarchScanList, "`n")
Sort, emuvrScanList
Sort, retroarchScanList
For key, value in cueCache
	scanCache .= key "|" value.hashA value.hashB "`n"
scanCache := Trim(StrReplace(scanCache, emuvr_path "\"), "`n")
Sort, scanCache
savedCache=
if(!ignoreCache)
	FileRead, savedCache, %temp_folder%\cache
Split(savedCacheHashes, savedCachePlaylist, ">>>>>`r`n", savedCache)
newFilesList=
sortPlaylist=
Loop, parse, scanCache, `n, `r
{
	path := SubStr(A_LoopField, 1, InStr(A_LoopField, "|") - 1)
	if(InStr(manualIgnoreList, A_LoopField "`n"))
		continue
	else if(!InStr(savedCacheHashes, A_LoopField "`r`n"))
	{
		newFilesList .= emuvr_path "\" path "`n"
		continue
	}
	Loop, parse, savedCachePlaylist, `n, `r
	{
		if(InStr(A_LoopField, path "#") || InStr(A_LoopField, path "|||||"))
		{
			sortPlaylist .= A_LoopField "`n"
			break
		}
	}
}
temp=
if(newFilesList)
{
	Loop, parse, retroarchScanList, `n, `r
	{
		if(InStr(newFilesList, A_LoopField "`n"))
			temp .= A_LoopField "`n"
	}
}
retroarchScanList := Trim(temp, "`n")
if(shouldAbortScan)
{
	gosub, AbortScan
	return
}
Gui, Progress:Font, s12 w700
GuiControl, Progress:, ScanTitle, Scanning Content . . .
GuiControl, Progress:Font, ScanTextRetroarch
GuiControl, Progress:Font, ScanTextRetroarchPercentage
GuiControl, Progress:, ScanTextRetroarch, RetroArch . . .
if(ignoreCache)
	GuiControl, Progress:, ScanTitle, Scanning Content (Cache Refresh) . . .
retroarchIgnoreList=
retroarchPlaylist=
if(retroarchScanList)
{
	retroarchScanList := "`n" retroarchScanList "`n<`n" retroarchScanDatabaseList
	FileDelete, %temp_folder%\retroarch_in
	FileAppend, %retroarchScanList%, %temp_folder%\retroarch_in
	scanUpdateMode := "retroarch"
	SetTimer, ScanUpdateProgress, 100
	FileDelete, %temp_folder%\retroarch_out
	FileDelete, %temp_folder%\retroarch_stdout
	RunWait, %comspec% /D /c " "%retroarch_dir%\retroarch.exe" -v --menu --headless --emuvr "playlist_generator" --ttl 0 --scan-playlist "%temp_folder%\retroarch_in" --appendconfig "emuvr_override.cfg|emuvr_headless.cfg" > "%temp_folder%\retroarch_stdout" " 2>&1, %retroarch_dir%, Hide, scanPID
	scanPID=
	SetTimer, ScanUpdateProgress, Off
	Sleep, 100
	FileRead, retroarchPlaylist, *t %temp_folder%\retroarch_out
	retroarchPlaylist := Trim(retroarchPlaylist, "`r`n ")
	FileDelete, %temp_folder%\retroarch_in
	FileDelete, %temp_folder%\retroarch_out
	FileDelete, %temp_folder%\retroarch_stdout
	if(shouldAbortScan)
	{
		gosub, AbortScan
		return
	}
	GuiControl, Progress:, ScanTextRetroarchPercentage, 99`%
	GuiControl, Progress:, ScanCurrentFileName, . . .
	currentFolder=
	extensions=
	add=
	Loop, Parse, retroarchPlaylist, `n, `r
	{
		if(Mod(A_Index - 1, 3) == 0)
		{
			SplitPath, A_LoopField,, folder, extension
			if(currentFolder != folder)
			{
				currentFolder := folder
				emuvrCoreFile := GetCoreRecursive(folder)
				extensions    := folderData[emuvrCoreFile].extensions
				isArcade      := folderData[emuvrCoreFile].isArcade
			}
			add := true
			if(((  pos := InStr(A_LoopField, ".zip#", 0, 0)) && pos += 3)
				|| ((pos := InStr(A_LoopField, ".7z#",  0, 0)) && pos += 2))
			{
				zipPath := SubStr(A_LoopField, 1, pos)
				if(InList(extension, extensions) && !isArcade)
					emuvrPlaylist .= A_LoopField "`n"
				else if(ListInList("zip,7z", extensions))
					emuvrPlaylist .= zipPath "`n"
				else
					add := false
				if(add)
					retroarchIgnoreList .= zipPath "`n"
			}
			else if(InList(extension, extensions))
			{
				emuvrPlaylist .= A_LoopField "`n"
				retroarchIgnoreList .= A_LoopField "`n"
			}
			else
			{
				add := false
			}
		}
		else if(add)
		{
			emuvrPlaylist .= A_LoopField "`n"
		}
	}
}
Gui, Progress:Font, s12 w400
GuiControl, Progress:Font, ScanTextRetroarch
GuiControl, Progress:Font, ScanTextRetroarchPercentage
GuiControl, Progress:, ScanTextRetroarch, RetroArch
GuiControl, Progress:, ScanTextEmuVR, EmuVR . . .
GuiControl, Progress:, ScanTextRetroarchPercentage, 100`%
Gui, Progress:Font, s12 w700
GuiControl, Progress:Font, ScanTextEmuVR
GuiControl, Progress:Font, ScanTextEmuVRPercentage
GuiControl, Progress:, ScanTextEmuVRPercentage, 1`%
GuiControl, Progress:, ScanTextPercentage, 80`%
GuiControl, Progress:, ScanProgressBar, 80
SetProgress(80, "", false)
crcZipList=
crcNormalList=
crcSkipList=
Loop, parse, emuvrScanList, `n
{
	if(!InStr(newFilesList, A_LoopField "`n"))
		continue
	if(retroarchIgnoreList && InStr(retroarchIgnoreList, A_LoopField "`n"))
		continue
	SplitPath, A_LoopField,, folder, extension
	if(currentFolder != folder)
	{
		currentFolder := folder
		emuvrCoreFile := GetCoreRecursive(folder)
		currentCore   := folderData[emuvrCoreFile].core
		currentMedia  := folderData[emuvrCoreFile].media
		isArcade      := folderData[emuvrCoreFile].isArcade
	}
	if(StartsWith(currentCore, "dosbox_") || currentCore = "ffmpeg_libretro" || FileGetSize(A_LoopField, "M") > 128)
	{
		crcSkipList .= A_LoopField "`n"
		continue
	}
	if(extension = "zip" || extension = "7z")
	{
		if(isArcade)
			crcNormalList .= A_LoopField "`n"
		else
			crcZipList    .= A_LoopField "`n"
		continue
	}
	crcNormalList .= A_LoopField "`n"
}
Sort, crcZipList, F UppercaseSort
StrReplace(crcZipList,    "`n",, crcZipListCount)
StrReplace(crcNormalList, "`n",, crcNormalListCount)
if(crcZipList)
{
	FileDelete, %temp_folder%\crc_in
	FileDelete, %temp_folder%\crc_out
	FileAppend, %crcZipList%, %temp_folder%\crc_in
	scanUpdateMode := "zip"
	SetTimer, ScanUpdateProgress, 100
	RunWait, %comspec% /D /c " %sevenzip_path% l -slt -sccUTF-8 -an -ai@"tmp\crc_in" " > tmp\crc_out,, Hide, scanPID
	scanPID=
	SetTimer, ScanUpdateProgress, Off
	FileRead, crcResult, %temp_folder%\crc_out
	FileDelete, %temp_folder%\crc_in
	FileDelete, %temp_folder%\crc_out
	Sleep, 100
	GuiControl, Progress:, ScanCurrentFileName, . . .
	zipPath=
	path=
	crc=
	currentFolder=
	Loop, parse, crcResult, `n, `r
	{
		if(StartsWith(A_LoopField, "Listing archive: "))
		{
			zipPath := StrReplace(A_LoopField, "Listing archive: ", "")
			SplitPath, zipPath,, folder,, name
			if(currentFolder != folder)
			{
				currentFolder := folder
				emuvrCoreFile := GetCoreRecursive(folder)
				extensions    := folderData[emuvrCoreFile].extensions
			}
			continue
		}
		if(StartsWith(A_LoopField, "Path = "))
		{
			path := StrReplace(A_LoopField, "Path = ", "")
			SplitPath, path,,, ext
			continue
		}
		if(!InList(ext, extensions))
			continue
		if(zipPath && A_LoopField != "CRC = " && StartsWith(A_LoopField, "CRC = "))
		{
			emuvrPlaylist .= zipPath "`n" name "`n" StrReplace(A_LoopField, "CRC = ", "") "|crc`n"
			zipPath=
			path=
			continue
		}
	}
}
if(crcNormalList)
{
	scanUpdateMode := "normal"
	SetTimer, ScanUpdateProgress, 100
	FileAppend, %crcNormalList%, %temp_folder%\crc_in
	RunWait, %comspec% /D /c " mode 1000 > NUL && %sevenzip_path% -ba -bso2 -bse0 -bsp2 -spf -sccUTF-8 h @"tmp\crc_in" " 2> tmp\crc_out,, Hide, scanPID
	scanPID=
	SetTimer, ScanUpdateProgress, Off
	FileRead, crcResult, %temp_folder%\crc_out
	FileDelete, %temp_folder%\crc_in
	FileDelete, %temp_folder%\crc_out
	Sleep, 100
	currentFolder=
	Loop, parse, crcResult, `r`n
	{
		crc := SubStr(A_LoopField, 1, 8)
		if(crc == "" || InStr(crc, " "))
			continue
		path := SubStr(A_LoopField, InStr(A_LoopField, ":\") - 1)
		SplitPath, path,, folder,, name
		name := RegExReplace(name, "(?: ?\[[^\]]*])+$")
		if(currentFolder != folder)
		{
			currentFolder := folder
			emuvrCoreFile := GetCoreRecursive(folder)
			currentCore   := folderData[emuvrCoreFile].core
		}
		if(InList(currentCore, "fake08_libretro,retro8_libretro"))
			name := DecodePico8Title(path)
		emuvrPlaylist .= path "`n" name "`n" crc "|crc`n"
	}
}
crcSkipList := Trim(crcSkipList, "`r`n")
Loop, parse, crcSkipList, `n, `r
{
	SplitPath, A_LoopField,,,, name
	name := RegExReplace(name, "(?: ?\[[^\]]*])+$")
	emuvrPlaylist .= A_LoopField "`n" name "`nDETECT|crc`n"
}
emuvrPlaylist := StrReplace(emuvrPlaylist, emuvr_path "\")
emuvrPlaylist := Trim(emuvrPlaylist, "`n")
StrReplace(manualIgnoreList, "`n",, manualFilesCount)
StrReplace(emuvrPlaylist, "`n",, newFilesCount)
newFilesCount := Floor((newFilesCount + 1) / 3) - manualFilesCount
Loop, Parse, emuvrPlaylist, `n, `r
	sortPlaylist .= A_LoopField . (Mod(A_Index - 1, 3) == 2 ? "`n" : "|||||")
Sort, sortPlaylist
emuvrPlaylist := StrReplace(sortPlaylist, "|||||", "`n")
emuvrPlaylist := Trim(emuvrPlaylist, "`n")
StrReplace(emuvrPlaylist, "`n",, playlistCount)
playlistCount := Floor((playlistCount + 1) / 3)
if(!A_IsCompiled)
{
	IfExist, emuvr_playlist.txt
	{
		time := FileGetTime("emuvr_playlist.txt", false, "M", "yyyy-MM-dd")
		IfExist, Baks\%time% emuvr_playlist.txt
			time := FileGetTime("emuvr_playlist.txt", false, "M", "yyyy-MM-dd HH-mm-ss")
		FileMove, emuvr_playlist.txt, Baks\%time% emuvr_playlist.txt, 1
	}
	IfExist, %temp_folder%\cache
	{
		time := FileGetTime(temp_folder "\cache", false, "M", "yyyy-MM-dd")
		IfExist, Baks\%time% cache
			time := FileGetTime(temp_folder "\cache", false, "M", "yyyy-MM-dd HH-mm-ss")
		FileMove, %temp_folder%\cache, Baks\%time% cache, 1
	}
}
FileDelete, emuvr_playlist.txt
FileAppend, %emuvrPlaylist%, emuvr_playlist.txt
scanCache := Trim(scanCache "`n>>>>>`n" sortPlaylist, "`n")
FileDelete, %temp_folder%\cache
FileAppend, %scanCache%, %temp_folder%\cache
Gui, Progress:Font, s12 w400
GuiControl, Progress:Font, ScanTextEmuVR
GuiControl, Progress:Font, ScanTextEmuVRPercentage
GuiControl, Progress:, ScanTextRetroarch, RetroArch
GuiControl, Progress:, ScanTextEmuVR, EmuVR
GuiControl, Progress:, ScanTextRetroarchPercentage, 100`%
GuiControl, Progress:, ScanTextEmuVRPercentage, 100`%
GuiControl, Progress:, ScanProgressBar, 100
GuiControl, Progress:, ScanTextPercentage, 100`%
GuiControl, Progress:, ScanCurrentFileName, Total scanned games: `t%playlistCount%`nNew games detected: `t%newFilesCount%
GuiControl, Progress:, ScanTitle, Scan Complete!
GuiControl, Progress:, ProgressButton, &OK
SetProgress(100, "N", false)
SoundPlay, *64
if(!WinActive("Content Scanner"))
	Gui, % scrollGUI.hwnd ":Flash"
SetScanDirty(false)
gosub, CleanTempFiles
gosub, CleanExampleFiles
return
CheckUpdateCoreData:
autoconfigVersion := ReadVarKey(versionRequest, "autoconfig_version")
infoVersion := ReadVarKey(versionRequest, "info_version")
FileRead, currentAutoconfigVersion, %retroarch_dir%\autoconfig\dinput\evr.txt
FileRead, currentInfoVersion, %retroarch_dir%\autoconfig\dinput\evr.txt
if(autoconfigVersion > currentAutoconfigVersion || infoVersion > currentInfoVersion)
{
	GuiControl, %HGUI%:, UpdateCoreDataButton, Update Core Data *
	GuiControl, %HGUI%:Enable, UpdateCoreDataButton
	return
}
Loop, parse, bios_list, `n, `r
{
	StringSplit, assetEntry, A_LoopField, |
	assetCore := assetEntry1
	assetFile := assetEntry3
	if(assetEntry4 != "asset" || !InStr(database, "|" assetCore "|"))
		continue
	VarSetCapacity(assetPath, 2048)
	DllCall("GetFullPathName", "str", AbsolutePath(assetFile, retroarch_dir "\system"), "uint", 512, "str", assetPath, "str*", 0)
	FileRead, assetVersion, %assetPath%
	newAssetVersion := ReadVarKey(versionRequest, assetCore . "_assets_v2")
	if((!assetVersion && !newAssetVersion) || newAssetVersion > assetVersion)
	{
		GuiControl, %HGUI%:, UpdateCoreDataButton, Update Core Data *
		GuiControl, %HGUI%:Enable, UpdateCoreDataButton
		return
	}
}
if(InStr(database, "|mame_libretro|"))
{
	mameCfgPath := retroarch_dir "\saves\mame\cfg\default.cfg"
	FileGetSize, size, %mameCfgPath%
	if(size < 400)
	{
		GuiControl, %HGUI%:, UpdateCoreDataButton, Update Core Data *
		GuiControl, %HGUI%:Enable, UpdateCoreDataButton
		return
	}
}
GuiControl, %HGUI%:, UpdateCoreDataButton, Update Core Data
GuiControl, %HGUI%:Disable, UpdateCoreDataButton
return
UpdateCoreData:
forceDownloadAssets := GetKeyState("Shift")
gosub, CheckUpdateCoreData
Gui +OwnDialogs
if(forceDownloadAssets)
	Progress, A B2 H80 CWEDC5C5,, `nForce Updating Core Data...
else
	Progress, A B2 H80,, `nUpdating Core Data...
Sleep, 10
SendMessage, 0x0B, 0,,, ahk_id %HGUI%
Progress, 30
if(forceDownloadAssets || autoconfigVersion > currentAutoconfigVersion)
{
	hasNewAssets := true
	autoconfig_dest := temp_folder "\autoconfig.zip"
	FileDelete, %autoconfig_dest%
	success := false
	Loop, Parse, autoconfig_urls, |
	{
		success := false
		Loop, 5
		{
			DownloadFile(A_LoopField "?" A_TickCount, autoconfig_dest)
			FileGetSize, downloaded_size, %autoconfig_dest%
			if(!downloadError && downloaded_size > 2000)
			{
				success := true
				break
			}
		}
		if(success)
			break
	}
}
Progress, 60
if(forceDownloadAssets || infoVersion > currentInfoVersion)
{
	hasNewAssets := true
	core_info_dest := temp_folder "\info.zip"
	FileDelete, %core_info_dest%
	success := false
	Loop, Parse, core_info_urls, |
	{
		success := false
		Loop, 5
		{
			DownloadFile(A_LoopField "?" A_TickCount, core_info_dest)
			FileGetSize, downloaded_size, %core_info_dest%
			if(!downloadError && downloaded_size > 2000)
			{
				success := true
				break
			}
		}
		if(success)
			break
	}
}
if(hasNewAssets)
{
	if(!success)
	{
		SoundPlay, *16
		if(isHeadless)
			ConsoleLog("`nCore info could not be downloaded.")
		else
			MsgBox, 0x10, Update Error, The update could not be downloaded.
		Progress, Off
		SendMessage, 0x0B, 1,,, ahk_id %HGUI%
		return
	}
	if(FileExist(autoconfig_dest))
	{
		RunWait, "%sevenzip_path%" x "%autoconfig_dest%" -o"%retroarch_dir%\autoconfig" -aoa,, Hide
		FileDelete, %autoconfig_dest%
	}
	if(FileExist(core_info_dest))
	{
		RunWait, "%sevenzip_path%" x "%core_info_dest%" -o"%retroarch_dir%\info" -aoa,, Hide
		FileDelete, %core_info_dest%
	}
}
Progress, 85
gosub, DownloadAssets
gosub, UpdateCoresDropDown
if(downloadedAssets)
	hasNewAssets := true
if(downloadAssetsFailed)
{
	SoundPlay, *16
	if(isHeadless)
		ConsoleLog("`nThe update could not be fully downloaded. Please try again later.")
	else
		MsgBox, 0x10, Update Error, The update could not be fully downloaded. Please try again later.
}
Progress, Off
SendMessage, 0x0B, 1,,, ahk_id %HGUI%
WinSet, Redraw,, ahk_id %HGUI%
gosub, CheckUpdateCoreData
if(downloadAssetsFailed)
	return
if(isHeadless)
{
	if(!hasNewAssets)
		ConsoleLog("`nCore Data was already up to date!")
	else
		ConsoleLog("`nCore Data updated!")
}
else if(!hasNewAssets)
{
	SoundPlay, *64
	MsgBox, 0x40, Core Data Update, Your Core Data was already up to date!`n`nNo new data needed to be downloaded.`n`n`n`Note that this button does *not* update or redownload your actual cores.`n`nThis updates information about systems, cores and assets, needed to scan games properly.`n`nIf you want to update a downloaded core instead, open its Core Options menu and click [Update Core].
}
else
{
	SoundPlay, *64
	MsgBox, 0x40, Core Data Updated, Core Data Updated!`n`nNote that you've just updated your core *data* for Game Scanner.`n`nThis does *not* update or redownload your actual cores.`n`nThis updates information about systems, cores and assets, needed to scan games properly.`n`nIf you want to update a downloaded core instead, open its Core Options menu and click [Update Core].
}
GuiControl, %HGUI%:Focus, emptyAddFolder
return
UpdateCoresDropDown:
wasDirty := isDirty
gosub, UpdateCoreNamesList
Sleep, 100
Loop, %folder_count%
{
	GuiControlGet, selection, %HGUI%:, MediaDropDown_%A_Index%
	GuiControl, %HGUI%:Choose, MediaDropDown_%A_Index%, ||%selection%
	Sleep, 10
}
SetDirty(wasDirty)
return
DownloadAssets:
downloadedAssets := false
downloadAssetsFailed := false
Loop, parse, bios_list, `n, `r
{
	StringSplit, assetEntry, A_LoopField, |
	assetCore := assetEntry1
	assetFile := assetEntry3
	if(assetEntry4 != "asset" || !InStr(database, "|" assetCore "|"))
		continue
	VarSetCapacity(assetPath, 2048)
	DllCall("GetFullPathName", "str", AbsolutePath(assetFile, retroarch_dir "\system"), "uint", 512, "str", assetPath, "str*", 0)
	FileRead, assetVersion, %assetPath%
	newAssetVersion := ReadVarKey(versionRequest, assetCore . "_assets_v2")
	isNew := (!assetVersion && !newAssetVersion) || newAssetVersion > assetVersion
	if(forceDownloadAssets || isNew)
	{
		assets_dest := temp_folder "\assets_" assetCore ".zip"
		FileDelete, %assets_dest%
		success := false
		Loop, Parse, assets_urls, |
		{
			success := false
			Loop, 5
			{
				DownloadFile(A_LoopField . "v2/" . assetCore . ".zip?" A_TickCount, assets_dest)
				FileGetSize, downloaded_size, %assets_dest%
				if(!downloadError && downloaded_size > 500)
				{
					success := true
					break
				}
			}
			if(success)
				break
		}
		if(success && FileExist(assets_dest))
		{
			RunWait, "%sevenzip_path%" x "%assets_dest%" -o"%emuvr_path%" -aoa,, Hide
			FileDelete, %assets_dest%
			downloadedAssets := true
		}
		else
		{
			downloadAssetsFailed := true
		}
	}
}
if(InStr(database, "|mame_libretro|"))
{
	mameCfgPath := retroarch_dir "\saves\mame\cfg\default.cfg"
	FileGetSize, size, %mameCfgPath%
	if(size < 400)
	{
		mameCfgContent = <?xml version="1.0"?><mameconfig version="10"><system name="default"><input><port type="P1_BUTTON1"><newseq type="standard">JOYCODE_1_BUTTON1 OR MOUSECODE_1_BUTTON1 OR GUNCODE_1_BUTTON1</newseq></port><port type="P1_BUTTON2"><newseq type="standard">JOYCODE_1_BUTTON2 OR MOUSECODE_1_BUTTON3</newseq></port><port type="P1_BUTTON3"><newseq type="standard">JOYCODE_1_BUTTON3 OR MOUSECODE_1_BUTTON2</newseq></port><port type="P1_BUTTON4"><newseq type="standard">JOYCODE_1_BUTTON4</newseq></port><port type="P1_BUTTON5"><newseq type="standard">JOYCODE_1_BUTTON5</newseq></port><port type="P1_BUTTON6"><newseq type="standard">JOYCODE_1_BUTTON6</newseq></port><port type="P1_BUTTON7"><newseq type="standard">JOYCODE_1_BUTTON7</newseq></port><port type="P1_BUTTON8"><newseq type="standard">JOYCODE_1_BUTTON8</newseq></port><port type="P1_BUTTON9"><newseq type="standard">JOYCODE_1_BUTTON9</newseq></port><port type="P1_BUTTON10"><newseq type="standard">JOYCODE_1_BUTTON10</newseq></port><port type="P1_BUTTON11"><newseq type="standard">NONE</newseq></port><port type="P1_BUTTON12"><newseq type="standard">NONE</newseq></port><port type="P1_BUTTON13"><newseq type="standard">NONE</newseq></port><port type="P1_BUTTON14"><newseq type="standard">NONE</newseq></port><port type="P1_BUTTON15"><newseq type="standard">NONE</newseq></port><port type="UI_AUDIT"><newseq type="standard">EVR_VER_01</newseq></port></input></system></mameconfig>
		FileCreateDir, %retroarch_dir%\saves\mame\cfg
		FileMove, %mameCfgPath%, %mameCfgPath%.bak, 1
		FileAppend, %mameCfgContent%, %mameCfgPath%
	}
}
forceDownloadAssets := false
return
DownloadCores:
FormatTime, core_dl_time, %A_NowUTC%, yyyy-MM-dd HH:mm:ss
FileAppend, `n`n`n---------------------------------`n  DOWNLOAD: %core_dl_time%`n---------------------------------`n`n, %core_dl_log_path%
gosub, ResetDownload
Gui, %HGUI%:Submit, NoHide
Gui DProgress:+OwnDialogs
corePriorityList=
GetCoresToDownload(cores_to_download, cores_to_download_count)
if(cores_to_download == "")
	return
Gui, DProgress:Show, xCenter yCenter
Gui, % scrollGUI.HWND ":+Disabled"
Loop, parse, cores_to_download, `n, `r
{
	downloading_core      := A_LoopField
	downloading_core_name := StrReplace(CoreToName(downloading_core), Chr(0x2193) " ")
	downloading_core_dest := temp_folder "\" downloading_core ".dll.zip"
	GuiControl, DProgress:, DownloadTitleText, % "Downloading Cores  ( " A_Index " / " cores_to_download_count " )"
	GuiControl, DProgress:, DownloadCoreText, Core:`t%downloading_core%
	GuiControl, DProgress:, DownloadCoreNameText, Name:`t%downloading_core_name%
	SetTimer, DownloadProgressUpdate, 100
	FileDelete, %downloading_core_dest%
	if(!corePriorityList)
	{
		Loop, Parse, core_updater_priority_urls, |
		{
			try
			{
				whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
				whr.Open("GET", A_LoopField . "list.txt?" A_TickCount, true)
				whr.SetTimeouts(5000, 5000, 10000, 10000)
				whr.Send()
				whr.WaitForResponse()
				corePriorityList := whr.ResponseText
				if(whr.Status != 200 || !StartsWith(corePriorityList, "core_priority_list"))
					throw { Message: whr.Status }
			}
			catch
			{
				corePriorityList := "error"
			}
			if(corePriorityList != "error")
			{
				core_updater_urls = %A_LoopField%|%core_updater_urls%
				break
			}
		}
	}
	incompleteDownloadError=
	Loop, Parse, core_updater_urls, |
	{
		if(A_Index == 1 && corePriorityList != "error" && !InStr(corePriorityList, downloading_core))
			continue
		downloading_core_source := Trim(A_LoopField, "/") "/" downloading_core ".dll.zip"
		success := false
		maxAttempts := 5
		While(A_Index <= maxAttempts)
		{
			if(shouldAbortDownload)
				break
			DownloadFile(downloading_core_source, downloading_core_dest, true)
			FileGetSize, downloaded_size, %downloading_core_dest%
			if(!downloadError && downloaded_size > 5000)
			{
				success := true
				break
			}
			if(downloadError = "Download Incomplete" && maxAttempts != 10)
				maxAttempts := 10
			if(A_Index == 10)
				incompleteDownloadError := true
		}
		if(success)
			break
	}
	SetTimer, DownloadProgressUpdate, Off
	if(shouldAbortDownload)
	{
		gosub, AbortDownload
		return
	}
	FileGetSize, downloaded_core_size, %downloading_core_dest%
	FileAppend, % PadText("Downloaded:    " . downloading_core, 38) . ReadableNumber(currentDownloadFinalSize) . " B  -->  " . ReadableNumber(downloaded_core_size) . " B" . ((currentDownloadFinalSize != downloaded_core_size || downloaded_core_size == 0) ? " (Failed!)" : "") . "`n", %core_dl_log_path%
}
GuiControl, DProgress:, DownloadSizeText
GuiControl, DProgress:, DownloadSpeedText
GuiControl, DProgress:, DownloadPercentageText, 0`%
GuiControl, DProgress:, DownloadProgressBar, 0
SetProgress(0, "N", false)
cores_downloaded_count := 0
Loop, parse, cores_to_download, `n, `r
{
	unpacking_core        := A_LoopField
	unpacking_core_name   := StrReplace(CoreToName(unpacking_core), Chr(0x2193) " ")
	unpacking_core_source := temp_folder "\" unpacking_core ".dll.zip"
	GuiControl, DProgress:, DownloadTitleText, % "Extracting Cores  ( " A_Index " / " cores_to_download_count " )"
	GuiControl, DProgress:, DownloadCoreText, Core:`t%unpacking_core%
	GuiControl, DProgress:, DownloadCoreNameText, Name:`t%unpacking_core_name%
	if(FileExist(unpacking_core_source))
	{
		cmd = "%sevenzip_path%" e "%unpacking_core_source%" -o"%cores_dir%" "%unpacking_core%.dll" -aoa
		7z_log := RunCmd(cmd)
		FileDelete, %unpacking_core_source%
		FileGetSize, extracted_core_size, %cores_dir%\%unpacking_core%.dll
		FileAppend, `n[ 7-Zip Extraction ]`n--------------------`n%7z_log%`n--------------------`n, %core_dl_log_path%
		FileAppend, % PadText("Extracted:     " . unpacking_core, 38) . ReadableNumber(extracted_core_size) . " B`n", %core_dl_log_path%
	}
	if(shouldAbortDownload)
	{
		gosub, AbortDownload
		return
	}
	if(FileExist(cores_dir "\" unpacking_core ".dll"))
		cores_downloaded_count++
	currentUnpackPercentage := Round(A_Index / cores_to_download_count * 100)
	GuiControl, DProgress:, DownloadPercentageText, %currentUnpackPercentage%`%
	GuiControl, DProgress:, DownloadProgressBar, % Round(currentUnpackPercentage)
	SetProgress(currentUnpackPercentage, "N", false)
}
progress := cores_downloaded_count ? 95 : 1
GuiControl, DProgress:, DownloadPercentageText, %progress%`%
GuiControl, DProgress:, DownloadProgressBar, %progress%`%
GuiControl, DProgress:Disable, DownloadButton
SetProgress(progress, "N", false)
gosub, DownloadAssets
progress := cores_downloaded_count ? 99 : 1
GuiControl, DProgress:, DownloadPercentageText, %progress%`%
GuiControl, DProgress:, DownloadProgressBar, %progress%
GuiControl, DProgress:Disable, DownloadButton
SetProgress(progress, "N", false)
old_cores_to_download_override := cores_to_download_override
cores_to_download_override=
gosub, CleanTempFiles
gosub, UpdateCoresDropDown
GuiControl, DProgress:, DownloadTitleText,      % cores_downloaded_count ? "Download Complete!" : "Download Failed!"
GuiControl, DProgress:, DownloadPercentageText, % cores_downloaded_count ? "100%" : "[ Download Failed ]"
GuiControl, DProgress:, DownloadProgressBar, 100
GuiControl, DProgress:Enable, DownloadButton
GuiControl, DProgress:, DownloadButton, &OK
SetProgress(0, "N", false)
if(!cores_downloaded_count)
	SendMessage, 0x0410, 2,,, ahk_id %progressHwnd%
gosub, CheckUpdateCoreData
if(GetCoresToDownload(cores_to_download) && !isHeadless)
{
	if(old_cores_to_download_override)
	{
		if(ListInList(old_cores_to_download_override, cores_to_download, "`n"))
		{
			SoundPlay, *16
			if(incompleteDownloadError)
				MsgBox, 0x10, Core Downloader, The core couldn't be downloaded!`n`nPlease try again later, or you won't be able to play games for this core in EmuVR.
			else
				MsgBox, 0x10, Core Downloader, The core couldn't be downloaded!`n`nPlease try to download it manually using RetroArch and restart Game Scanner, or you won't be able to play games for this core in EmuVR.
			return
		}
		SoundPlay, *64
		return
	}
	SoundPlay, *16
	MsgBox, 0x10, Core Downloader, Some cores couldn't be downloaded!`n`nPlease try to download them manually using RetroArch and restart Game Scanner, or you won't be able to play games for these cores in EmuVR.`n`nLook for cores with a down arrow icon %download_icon%in their names to know which ones were not downloaded.
	return
}
SoundPlay, *64
return
DownloadButton:
GuiControlGet, currentDownloadButtonName,, DownloadButton
if(currentDownloadButtonName == "&Abort")
{
	shouldAbortDownload := true
	SoundPlay, *64
}
else if currentDownloadButtonName in &Close,&OK
{
	Gui, DProgress:Cancel
	Gui, CoreOptions:-Disabled
	GuiControl, CoreOptions:Focus, &Ok
	if(!WinExist("ahk_id " CoreOptionsHwnd))
	{
		Gui, % scrollGUI.HWND ":-Disabled"
		GuiControlGet, isEnabled, %HGUI%:Enabled, DownloadCoresButton
		GuiControl, %HGUI%:Focus, % isEnabled ? "DownloadCoresButton" : "emptyAddFolder"
	}
}
else
{
	return
}
gosub, CleanTempFiles
return
AbortDownload:
shouldAbortDownload := false
cores_to_download_override=
GuiControl, DProgress:, DownloadTitleText, Download Aborted
GuiControl, DProgress:, DownloadSizeText
GuiControl, DProgress:, DownloadSpeedText
GuiControl, DProgress:, DownloadButton, Aborting...
GuiControl, DProgress:Disable, DownloadButton
SetProgress(0, "N", false)
gosub, UpdateCoreNamesList
gosub, ReloadDatabase
setDirty(false)
GuiControl, DProgress:, DownloadButton, &Close
GuiControl, DProgress:Enable, DownloadButton
FileAppend, Download Aborted`n, %core_dl_log_path%
return
ResetDownload:
currentDownloadFinalSize := 0
currentDownloadSize      := 0
downloadLastSize         := 0
GuiControl, DProgress:, DownloadTitleText, % "Extracting Cores"
GuiControl, DProgress:, DownloadCoreText, Core:
GuiControl, DProgress:, DownloadCoreNameText, Name:
GuiControl, DProgress:, DownloadSizeText, Size:
GuiControl, DProgress:, DownloadSpeedText, Speed:
GuiControl, DProgress:, DownloadPercentageText, 0`%
GuiControl, DProgress:, DownloadProgressBar, 0
GuiControl, DProgress:, DownloadButton, &Abort
SendMessage, 0x0410, 1,,, ahk_id %progressHwnd%
SetProgress(0, "N", false)
return
DProgressGuiEscape:
DProgressGuiClose:
gosub, DownloadButton
return
DownloadFile(url, dest, progress := false)
{
	global currentDownloadSize, currentDownloadFinalSize, shouldAbortDownload, currentDownloadDest, downloadError, temp_folder, downloading_core, isHeadless, downloaderPID, hConnect, hInternet
	currentDownloadSize      := 0
	currentDownloadFinalSize := 0
	downloadError            := 0
	currentDownloadDest      := dest
	Try
	{
		if(progress)
		{
			webRequest := ComObjCreate("WinHttp.WinHttpRequest.5.1")
			webRequest.Open("HEAD", url, true)
			webRequest.SetTimeouts(5000, 5000, 10000, 10000)
			webRequest.Send()
			webRequest.WaitForResponse()
			if(webRequest.Status < 200 || webRequest.Status >= 300)
				Throw { What: "Download Error", Message: webRequest.Status . "`n" webRequest.ResponseText }
			currentDownloadFinalSize := webRequest.GetResponseHeader("Content-Length")
		}
		if(isHeadless && FileExist("wget.exe"))
		{
			RunWait, wget.exe --tries=1 -q -O "%dest%" "%url%",, Hide, downloaderPID
			downloaderPID=
			FileGetSize, currentDownloadSize, %dest%
			if(progress && currentDownloadSize != currentDownloadFinalSize)
			{
				FileDelete, %dest%
				FileAppend, % PadText("Incomplete:    " . downloading_core, 38) . ReadableNumber(currentDownloadFinalSize) . " B  -->  " . ReadableNumber(currentDownloadSize) . " B`n", %core_dl_log_path%
				Throw { What: shouldAbortDownload ? "Download Aborted" : "Download Incomplete" }
			}
			return
		}
		DllCall("wininet\InternetCloseHandle", "ptr", hConnect)
		DllCall("wininet\InternetCloseHandle", "ptr", hInternet)
		hConnect=
		hInternet=
		hInternet := DllCall("wininet\InternetOpenW", "wstr", "AHK", "uint", 1, "ptr", 0, "ptr", 0, "uint", 0, "ptr")
		hConnect  := DllCall("wininet\InternetOpenUrlW", "ptr", hInternet, "wstr", url, "ptr", 0, "uint", 0, "uint", 0x80000000, "ptr", 0, "ptr")
		if(!hConnect)
			Throw { What: "Download Error", Message: DllCall("GetLastError") }
		IfExist, %dest%
			FileDelete, %dest%
		file := FileOpen(dest, "w", "UTF-8-RAW")
		VarSetCapacity(buffer, 131072, 0)
		loop {
			if(shouldAbortDownload)
				Throw { What: "Download Aborted" }
			bytesRead := 0
			success := DllCall("wininet\InternetReadFile", "ptr", hConnect, "ptr", &buffer, "uint", 131072, "uint*", bytesRead)
			currentDownloadSize += bytesRead
			if (!success || bytesRead = 0)
			{
				if(progress && currentDownloadSize != currentDownloadFinalSize)
				{
					FileAppend, % PadText("Incomplete:    " . downloading_core, 38) . ReadableNumber(currentDownloadFinalSize) . " B  -->  " . ReadableNumber(currentDownloadSize) . " B`n", %core_dl_log_path%
					Throw { What: "Download Incomplete" }
				}
				break
			}
			file.RawWrite(buffer, bytesRead)
		}
	}
	Catch e
	{
		file.close()
		IfExist, %dest%
			FileDelete, %dest%
		downloadError := e.What
		if(!downloadError)
			downloadError := "Download Error"
	}
	file.Close()
	DllCall("wininet\InternetCloseHandle", "ptr", hConnect)
	DllCall("wininet\InternetCloseHandle", "ptr", hInternet)
	downloaderPID=
}
DownloadProgressUpdate:
if(shouldAbortDownload)
{
	if(downloaderPID)
		RunWait, %comspec% /D /c taskkill /f /t /pid %downloaderPID%,, Hide
	SetTimer, DownloadProgressUpdate, Off
	return
}
if(downloaderPID)
	currentDownloadSize := FileOpen(currentDownloadDest, "r").Length
downloadTick := A_TickCount
if(downloadTick - downloadLastTick > 500)
{
	downloadSpeed := Round((currentDownloadSize / 1024 - downloadLastSize / 1024) / ((downloadTick - downloadLastTick) / 1000))
	downloadSpeed    := (downloadSpeed > 0 ? downloadSpeed : 0) . " Kb/s"
	downloadLastTick := downloadTick
	downloadLastSize := currentDownloadSize
}
currentDownloadPercentage := Round(currentDownloadSize / currentDownloadFinalSize * 100)
sizeText := ReadableNumber(Round(currentDownloadSize / 1024)) . " KB"
sizeFinalText := ReadableNumber(Round(currentDownloadFinalSize / 1024)) . " KB"
GuiControl, DProgress:, DownloadSizeText, Size:`t`t%sizeText% / %sizeFinalText%   ( %currentDownloadPercentage%`% )
GuiControl, DProgress:, DownloadSpeedText, Speed:`t`t%downloadSpeed%
GuiControl, DProgress:, DownloadPercentageText, %currentDownloadPercentage%`%
GuiControl, DProgress:, DownloadProgressBar, %currentDownloadPercentage%
SetProgress(currentDownloadPercentage, "N", false)
return
GetCoresToDownload(ByRef cores_to_download := "", ByRef cores_to_download_count := "")
{
	global HGUI, folder_count, cores_dir, download_icon, cores_to_download_override
	cores_to_download=
	cores_to_download_count := 0
	if(cores_to_download_override)
	{
		cores_to_download := cores_to_download_override
		cores_to_download_count := StrSplit(Trim(cores_to_download, "`r`n"), "`n").Length()
	}
	else
	{
		Loop, %folder_count%
		{
			GuiControlGet, entryCore, %HGUI%:, CoreDropDown_%A_Index%
			if(InStr(entryCore, download_icon))
			{
				core := NameToCore(entryCore)
				if(!InStr(cores_to_download, core "`n"))
				{
					cores_to_download .= core "`n"
					cores_to_download_count++
				}
			}
		}
	}
	cores_to_download := Trim(cores_to_download, "`n")
	Sort, cores_to_download, U
	if(InStr(cores_to_download, "mupen64plus_next_libretro")
		&& !InStr(cores_to_download, "parallel_n64_libretro")
		&& !FileExist(cores_dir "\parallel_n64_libretro.dll"))
	{
		cores_to_download := StrReplace(cores_to_download, "mupen64plus_next_libretro", "mupen64plus_next_libretro`nparallel_n64_libretro")
		cores_to_download_count++
	}
	return cores_to_download_count
}
AutoPatch:
if(!A_IsCompiled || FileExist("disable_autopatch") || GetKeyState("Ctrl"))
	return
check_folders = filters|info|shaders|retroarch_debug.exe
Loop, Parse, check_folders, |
{
	if(!FileExist(retroarch_dir "\" A_LoopField))
	{
		SoundPlay, *48
		MsgBox(0x11, "EmuVR Game Scanner - Error", "Could not find RetroArch installation.`n`nPlease download RetroArch 1.7.5 x64, and extract it into your ""EmuVR\RetroArch\"" folder.`n`nYou can find the correct download link on the Installation Guide.", "&Open Installation Guide", "Close", "", "160")
		IfMsgBox, Ok
			Run, http://www.emuvr.net/wiki/Installation_Guide
		ExitApp
	}
}
if(!FileExist(auto_patch_file))
{
	SoundPlay, *48
	MsgBox, 0x10, EmuVR Game Scanner - Error, "%auto_patch_file%" is missing. Please try reinstalling EmuVR again.
	ExitApp
}
if(FileMD5(retroarch_dir "\retroarch_debug.exe") != "F6346DC5A7A8E18C79AE5FB63AFCFEC1")
{
	SoundPlay, *48
	MsgBox(0x11, "EmuVR Game Scanner - Error", "Wrong RetroArch version detected. You'll need version 1.7.5.`n`nPlease delete everything inside your ""EmuVR\RetroArch\"" folder, download version 1.7.5 and extract again.`n`nYou can find the correct download link on the Installation Guide.", "&Open Guide", "Close")
	IfMsgBox, Ok
		Run, http://www.emuvr.net/wiki/Installation_Guide
	ExitApp
}
if(!ComSpec)
{
	SoundPlay, *48
	MsgBox, 0x10, EmuVR Game Scanner - Error, ComSpec environment variable is missing. Cannot continue.
	ExitApp
}
if(!FileExist("clip.exe"))
{
	noSystem32 := true
	EnvGet, envPath, Path
	Loop, parse, envPath, `;
	{
		if(A_LoopField = (A_WinDir "\System32"))
		{
			noSystem32 := false
			break
		}
	}
	if(noSystem32 || !FileExist(A_WinDir "\System32\clip.exe"))
	{
		FileInstall, clip.exe, clip.exe, 1
		FileCopy, %A_WinDir%\System32\clip.exe, %A_ScriptDir%
	}
}
if(shouldRestartSteamVR)
	gosub, ApplySteamVRBindings
prevEmuvrVersion := ReadKey(settings_path, "pv")
if(!RegExMatch(prevEmuvrVersion, "\d\.") || RegExMatch(prevEmuvrVersion, "[^0-9a.]"))
	prevEmuvrVersion=
FileGetTime, retroarchDate, %retroarch_dir%\retroarch.exe, M
cmd = "%sevenzip_path%" l %auto_patch_file% retroarch.exe
retroarchDate7z := RunCmd(cmd)
Loop, Parse, retroarchDate7z, `n, `r
{
	if(InStr(A_LoopField, "retroarch.exe"))
	{
		StringLeft, retroarchDate7z, A_LoopField, 19
		retroarchDate7z := RegExReplace(retroarchDate7z, " |:|-", "")
		break
	}
}
EnvSub, retroarchDate, retroarchDate7z, M
if(retroarchDate != "0" || !FileExist(retroarch_dir "\retroarch.exe") || !FileExist(retroarch_dir "\EmuVR.dll") || !FileExist(retroarch_dir "\emuvr_override.cfg") || !FileExist(retroarch_dir "\emuvr_core_override.cfg") || GetKeyState("Shift"))
{
	FileMove, %retroarch_dir%\retroarch.exe,           %retroarch_dir%\retroarch.exe.bak, 1
	FileMove, %retroarch_dir%\emuvr_override.cfg,      %retroarch_dir%\emuvr_override.cfg.bak, 1
	FileMove, %retroarch_dir%\emuvr_core_override.cfg, %retroarch_dir%\emuvr_core_override.cfg.bak, 1
	FileMove, %retroarch_dir%\EmuVR.dll,               %retroarch_dir%\EmuVR.dll.bak, 1
	RunWait, %comspec% /D /c " "%sevenzip_path%" x %auto_patch_file% -o"%retroarch_dir%" -aoa",, Hide
	Sleep, 500
	FileGetTime, retroarchDate, %retroarch_dir%\retroarch.exe, M
	EnvSub, retroarchDate, retroarchDate7z, M
	if(retroarchDate != "0" || !FileExist(retroarch_dir "\retroarch.exe"))
	{
		SoundPlay, *48
		MsgBox, 0x10, EmuVR Game Scanner - Error, Error: The patch could not be applied!
		ExitApp
	}
	auto_patch_applied := true
}
if(auto_patch_applied)
{
	postersFolder := AbsolutePath("\Custom\Posters")
	posters = 11|15
	Loop, parse, posters, |
	{
		poster=
		IfExist,      %postersFolder%\%A_LoopField%.png
			poster =    %postersFolder%\%A_LoopField%.png
		else IfExist, %postersFolder%\%A_LoopField%.jpg
			poster =    %postersFolder%\%A_LoopField%.jpg
		if(poster)
			FileGetSize, posterSize, %poster%
		samplePoster  = %postersFolder%\Examples\sample_%A_LoopField%.png
		_samplePoster = %postersFolder%\Examples\_sample_%A_LoopField%.png
		FileGetSize, samplePosterSize,  %samplePoster%
		FileGetSize, _samplePosterSize, %_samplePoster%
		if(!FileExist(samplePoster))
			continue
		if(samplePosterSize == _samplePosterSize)
			continue
		if(FileExist(poster) && !FileExist(_samplePoster))
			continue
		if(FileExist(_samplePoster) && posterSize != _samplePosterSize)
			continue
		FileCopy, %samplePoster%, %postersFolder%\%A_LoopField%.png, 1
		FileMove, %samplePoster%, %_samplePoster%, 1
	}
	labelsFolder := AbsolutePath("\Custom\Labels") "\"
	Loop, %labelsFolder%*, 1
	{
		sourceName := A_LoopFileName
		destName=
		index = 1
		while (index < update_media0)
		{
			index_new := index + 1
			if(sourceName = RegExReplace(update_media%index%, "[\/:*?\""<>|]", "_"))
				destName := RegExReplace(update_media%index_new%, "[\/:*?\""<>|]", "_")
			index += 2
		}
		if(destName)
		{
			FileRemoveDir, %labelsFolder%%destName%
			FileMoveDir,   %labelsFolder%%sourceName%, %labelsFolder%%destName%, R
			FileRemoveDir, %labelsFolder%%sourceName%
		}
	}
	if(FileExist(A_MyDocuments "\steamvr"))
	{
		FileCreateDir, %A_MyDocuments%\steamvr\input\imports
		FileInstall, _emuvr_holographic.json,        %A_MyDocuments%\steamvr\input\imports\_emuvr_holographic.json
		FileInstall, _emuvr_hpmotioncontroller.json, %A_MyDocuments%\steamvr\input\imports\_emuvr_hpmotioncontroller.json
		FileInstall, _emuvr_knuckles.json,           %A_MyDocuments%\steamvr\input\imports\_emuvr_knuckles.json
	}
	gosub, ApplySteamVRBindings
	if(FileExist(version_dll_path))
		FileMove, %version_dll_path%, %emuvr_path%\version_disabled.dll
	if(!prevEmuvrVersion)
	{
		FileDelete, %retroarch_dir%\Extract this here after installing Retroarch.zip
		FileDelete, %emuvr_path%\Force Virtual Desktop Streaming.exe
		FileDelete, % AbsolutePath("\Custom\USE SAME RELATIVE PATH AND FILENAME IN YOUR 'GAME' FOLDER")
		FileRead, _settings, %emuvr_settings_path%
		if(InStr(_settings, "# Read ""settings.default.ini"" for information on how to use this."))
		{
			StringReplace, _settings, _settings, # Read "settings.default.ini" for information on how to use this.,,1
			FileDelete, %emuvr_settings_path%
			FileAppend, %_settings%, %emuvr_settings_path%
		}
		Loop Files, %roms_dir%\emuvr_overrider_*.cfg, R
			FileMove, %A_LoopFileFullPath%, % StrReplace(A_LoopFileFullPath, "overrider", "override"), 1
	}
	FileMove, user_custom_playlist.txt, manual_playlist.txt
	gosub, CleanExampleFiles
}
if(auto_patch_applied || !prevEmuvrVersion)
	WriteKey(settings_path, "pv", GetEmuVRVersion())
return
Setup:
FileRead, mediafile,          %media_file_path%
FileRead, mediatypefile,      %mediatype_file_path%
FileRead, coresfile,          %cores_file_path%
FileRead, coresoptionsfile,   %cores_options_path%
FileRead, coresdevicesfile,   %cores_devices_path%
FileRead, coresOverridesfile, %cores_overrides_path%
FileRead, biosfile,           %bios_file_path%
FileRead, predictionfile,     %autofill_file_path%
FileDelete, %media_file_path%
FileDelete, %mediatype_file_path%
FileDelete, %cores_file_path%
FileDelete, %cores_options_path%
FileDelete, %cores_devices_path%
FileDelete, %cores_overrides_path%
FileDelete, %bios_file_path%
FileDelete, %autofill_file_path%
if(!FileExist("custom_media.txt"))
{
	Loop, %emuvr_path%\Custom\UGC\*.ugc, 0, 1
	{
		FileAppend,, custom_media.txt
		break
	}
}
mediaDropDownList=
media_cores_list=
Loop, parse, mediafile, `n, `r
{
	if(A_Index == 1)
	{
		mediaDropDownList := "===  Popular Systems  ===|" . A_LoopField . "| |===  All Systems  ===|"
		continue
	}
	mediaDropDownList .= SubStr(A_LoopField, 1, InStr(A_LoopField, " = ") - 1) "|"
	Split(media, systems, " = ", A_LoopField)
	systems := Trim(systems, """")
	cores=
	Loop, parse, systems, |
	{
		system := A_LoopField
		Loop, parse, coresfile, `n, `r
		{
			Split(core, coresystems, " = ", A_LoopField)
			if(InList(system, Trim(coresystems, """"), "|"))
				AddUnique(core, cores)
		}
	}
	media_cores_list .= media . A_Tab . cores . "`n"
}
mediaDropDownList .= ">>>>>>>>>>|"
parent_media := {}
custom_media_cores_list=
FileRead, custom_media, custom_media.txt
if(InStr(custom_media, Chr(0xfffd)))
	FileRead, custom_media, *P1252 custom_media.txt
custom_media := StrReplace(custom_media, "fake08_libretro", "fake08_libretro|imageviewer_libretro")
custom_media := RegExReplace(custom_media, "((fbneo|fbalpha|mame).*?_libretro)", "Arcade")
custom_media := RegExReplace(custom_media, "[“”]", """")
Loop, Parse, custom_media, `n, `r
{
	if(!A_LoopField || StartsWith(A_LoopField, "#"))
		continue
	Split(media, values, "=", A_LoopField)
	media   := Trim(media,  """ 	")
	values  := Trim(values, """ 	")
	cores=
	Loop, Parse, values, |
	{
		value := A_LoopField
		if(InStr(value, "_libretro"))
		{
			cores .= value "|"
		}
		else
		{
			Loop, Parse, media_cores_list, `n
			{
				if(StartsWith(A_LoopField, value . A_Tab))
				{
					cores .= StrReplace(A_LoopField, value . A_Tab, "") "|"
					if(!parent_media[media])
						parent_media[media] := value
				}
			}
		}
	}
	cores := Trim(cores, "|")
	if(!cores)
		cores := "wgc_libretro"
	custom_media_cores_list .= media . A_Tab . cores . "`n"
}
Loop, Files, %roms_dir%\emuvr_core.txt, R
{
	media  := ReadKey(A_LoopFileFullPath, "media")
	core   := ReadKey(A_LoopFileFullPath, "core")
	aspect := ReadKey(A_LoopFileFullPath, "aspect_ratio")
	if(core = "fake08_libretro" && aspect = "")
	{
		core := "imageviewer_libretro"
		WriteKey(A_LoopFileFullPath, "core", core)
		WriteKey(A_LoopFileFullPath, "noscanlines", "true")
		if(FileExist(A_LoopFileDir "\emuvr_override_auto.cfg"))
			WriteKey(A_LoopFileDir "\emuvr_override_auto.cfg", "builtin_imageviewer_enable", "")
	}
	custom_media_cores_list .= media . A_Tab . core . "`n"
}
mediaHasUpdated := false
Loop, Parse, custom_media_cores_list, `n
{
	Split(media, cores, A_Tab, A_LoopField)
	if(auto_patch_applied)
	{
		updatedMedia := GetUpdatedMedia(media)
		if(updatedMedia)
		{
			media := updatedMedia
			mediaHasUpdated := true
		}
	}
	if(media && !InList(media, mediaDropDownList, "|"))
		mediaDropDownList .= media "|"
	lineStart := InStr(media_cores_list, media . A_Tab)
	if(lineStart)
	{
		lineEnd := InStr(media_cores_list, "`n", 0, lineStart)
		line := SubStr(media_cores_list, lineStart, lineEnd - lineStart)
		Loop, Parse, cores, |
		{
			if(!InStr(line, A_LoopField))
			{
				media_cores_list := SubStr(media_cores_list, 1, lineStart - 1)
				. line . "|" . A_LoopField . SubStr(media_cores_list, lineEnd)
			}
		}
	}
	else
	{
		media_cores_list .= media . A_Tab . cores . "`n"
	}
}
media_cores_list := Trim(media_cores_list, "`n")
Sort, media_cores_list
Split(top, bottom, ">>>>>>>>>>|", mediaDropDownList)
mediaDropDownList := Trim(top, "|")
if(bottom)
{
	Sort, bottom, D|
	mediaDropDownList .= "| |===  Custom  ===|" . Trim(bottom, "|")
}
mediaDropDownArray := StrSplit(mediaDropDownList, "|")
media_mediatype_list=
Loop, parse, mediatypefile, `n, `r
{
	Split(media, mediatype, " = ", A_LoopField)
	media_mediatype_list .= media A_Tab Trim(mediatype, """") "`n"
}
media_mediatype_list := Trim(media_mediatype_list, "`n")
core_options_list=
Loop, parse, coresoptionsfile, `n, `r
{
	if(A_LoopField == "" || StartsWith(A_LoopField, "#"))
		continue
	Split(core, coreoptions, " = ", A_LoopField)
	core_options_list .= core . A_Tab . Trim(coreoptions, """") "`n"
}
core_options_list := Trim(core_options_list, "`n")
core_devices_list=
Loop, parse, coresdevicesfile, `n, `r
{
	Split(core, coredevices, " = ", A_LoopField)
	core_devices_list .= core . A_Tab . Trim(coredevices, """") . "`n"
}
core_devices_list := Trim(core_devices_list, "`n")
core_overrides_list := coresOverridesfile
bios_list := biosfile
prediction_list=
Loop, parse, predictionfile, `n, `r
{
	Split(media, names, " = ", A_LoopField)
	names := StrReplace(names, """", "")
	IfInString, names, :
	{
		Loop, Parse, names, |
		{
			Split(variantMedia, variantNames, ":", A_LoopField)
			variantNames := ReadVarKey(predictionfile, variantNames)
			oldNames := StrReplace(names, A_LoopField, "")
			break
		}
		names := ReadVarKey(predictionfile, variantMedia) . oldNames
		newNames=
		Loop, Parse, names, |
		{
			newName := A_LoopField
			Loop, Parse, variantNames, |
			{
				newNames .= newName " " A_LoopField "|"
				newNames .= newName " (" A_LoopField ")|"
			}
		}
		names := Trim(newNames, "|") . oldNames
	}
	names := StrReplace(names, "|", ",")
	matchList := names
	matchList .= "," StrReplace(names, " ", "")
	matchList .= "," StrReplace(names, " - ", " ")
	matchList .= "," StrReplace(names, " - ", "")
	matchList .= "," StrReplace(names, "-", "")
	matchList .= "," StrReplace(names, "-", " ")
	matchList .= "," StrReplace(names, "-", "_")
	matchList .= "," StrReplace(names, "-", " - ")
	matchList .= "," StrReplace(names, " ", "_")
	matchList .= "," StrReplace(names, " ", "-")
	matchList .= "," StrReplace(names, " ", " - ")
	matchList := RemoveDuplicates(matchList, ",")
	Loop, 5
	{
		matchList := StrReplace(matchList, "  ", " ")
		matchList := StrReplace(matchList, "--", "-")
		matchList := StrReplace(matchList, "- - ", "- ")
	}
	if(prediction_list != "")
		prediction_list .= "`n"
	prediction_list .= media "|" matchList
}
prediction_list_lg=
Loop, Parse, % ReadVarKey(predictionfile, "LG"), |
	prediction_list_lg .= A_LoopField "|" A_LoopField "s|"
prediction_list_lg := Trim(prediction_list_lg, "|")
if(auto_patch_applied && (prevEmuvrVersion == "1.0.12" || StartsWith(prevEmuvrVersion, "1.0.12.1a")))
{
	refreshMediaList=
	for key, value in parent_media
	{
		if(InList(value, "Arcade,DOS (CD),DOS (Floppy Disk),Neo Geo (Cartridge),Sega Dreamcast"))
			refreshMediaList .= key "|"
	}
	FileRead, oldCache, %temp_folder%\cache
	newCache := RegExReplace(oldCache, ".*,\d{14},(" . Trim(refreshMediaList, "|") . "),.*?_libretro,.*`r`n", "")
	if(oldCache != newCache)
	{
		FileDelete, %temp_folder%\cache
		FileAppend, %newCache%, %temp_folder%\cache
	}
}
gosub, UpdateCoreNamesList
return
UpdateCoreNamesList:
coreinfoList = `n
Loop, parse, coresfile, `n, `r
	coreinfoList .= SubStr(A_LoopField, 1, InStr(A_LoopField, " = ") - 1) "`n"
coreinfoList := Trim(coreinfoList, "`n")
Loop, %cores_info_dir%\*.info
{
	core := StrReplace(A_LoopFileName, ".info")
	if(!InStr(coreInfoList, "`n" core))
		coreinfoList .= core "`n"
}
Loop, parse, custom_media_cores_list, `n, `r
{
	Split(_, cores, A_Tab, A_LoopField)
	Loop, parse, cores, |
	{
		if(!InStr(coreInfoList, "`n" A_LoopField))
			coreinfoList .= A_LoopField "`n"
	}
}
coreinfoList := Trim(coreinfoList, "`n")
corename_list = |
core_corename_list=
Loop, parse, coreinfoList, `n, `r
{
	core := A_LoopField
	coreInfoFile := cores_info_dir "\" core ".info"
	corename := ReadKey(coreInfoFile, "display_name")
	if(corename == "")
		corename := "(?) " core
	if(InStr(corename_list, "|" corename "|"))
		continue
	else
		corename_list .= corename "|"
	if(!FileExist(cores_dir "\" core ".dll") && !InList(core, "ffmpeg_libretro,imageviewer_libretro"))
		corename :=  download_icon corename
	if(core_corename_list != "")
		core_corename_list .= "`n"
	core_corename_list .= core "|" corename
}
return
ApplySteamVRBindings:
if(shouldAddEntries == -1)
	return
steamvrSettingsPath = %steamPath%\config\steamvr.vrsettings
FileRead, steamvrSettings, %steamvrSettingsPath%
if(!steamvrSettings)
	return
newSteamvrSettings=
group=
hasEmuVRGroup=
hasEmuVRScale=
shouldAddEntries = 0
bindingList = knuckles|holographic|hpmotioncontroller
Loop, Parse, steamvrSettings, `n, `r
{
	split := StrSplit(A_LoopField, ":", ", """)
	if(split[2] = "{")
		group := split[1]
	if(group = "system.generated.emuvr.exe")
	{
		hasEmuVRGroup := true
		Loop, parse, bindingList, |
		{
			if(split[1] = A_LoopField "_250820_CurrentURL_legacy")
				%A_LoopField%Entry := true
			if(!%A_LoopField%Entry && split[1] = "}")
				shouldAddEntries = 1
		}
		if(split[1] = "resolutionScale")
			hasEmuVRScale := true
		if(!hasEmuVRScale && split[1] = "}")
			shouldAddEntries = 1
	}
	if(!hasEmuVRGroup && A_LoopField = "   }")
		shouldAddEntries = 2
	if(shouldAddEntries > 0)
	{
		if(shouldAddEntries == 2)
			newSteamvrSettings .= "`r`n   },`r`n   ""system.generated.emuvr.exe"" : {"
		if(SubStr(newSteamvrSettings, 0, 1) != "," && SubStr(newSteamvrSettings, 0, 1) != "{")
			newSteamvrSettings .= ","
		Loop, parse, bindingList, |
		{
			if(!%A_LoopField%Entry)
				newSteamvrSettings .= "`r`n      """ A_LoopField "_250820_CurrentURL_legacy"" : """ SteamUrlEscape(A_MyDocuments "\steamvr\input\imports\_emuvr_" A_LoopField ".json") ""","
		}
		if(!hasEmuVRScale)
			newSteamvrSettings .= "`r`n      ""resolutionScale"" : 100,"
		if(SubStr(newSteamvrSettings, 0, 1) == ",")
			StringTrimRight, newSteamvrSettings, newSteamvrSettings, 1
		shouldAddEntries = -1
	}
	newSteamvrSettings .= "`r`n" A_LoopField
}
newSteamvrSettings := Trim(newSteamvrSettings, "`r`n") "`r`n"
if(shouldAddEntries == -1)
{
	encode := A_FileEncoding
	FileEncoding
	FormatTime, backupTime,, yyyy-MM-dd_HH-mm-ss
	FileCopy, %steamvrSettingsPath%, %temp_folder%\%backupTime% steamvr.vrsettings.bak
	FileDelete, %steamvrSettingsPath%
	FileAppend, %newSteamvrSettings%, %steamvrSettingsPath%
	FileEncoding, %encode%
}
return
RestartSteamVR:
WriteKey(settings_path, "should_restart_steamvr", "true")
Gui +OwnDialogs
MsgBox(0x21, "Restart SteamVR", "SteamVR controller bindings for EmuVR have been applied automatically, but you'll need to restart SteamVR for it to take effect.", "&Restart SteamVR", "&Not Now", "", "140|100")
IfMsgBox, Cancel
	return
Gui -OwnDialogs
Process, Close, vrmonitor.exe
steamVrProcesses = vrmonitor.exe|vrcompositor.exe|vrdashboard.exe|vrserver.exe
Loop, 5
{
	exist := false
	Loop, parse, steamVrProcesses, |
	{
		Process, Exist, %A_LoopField%
		if(ErrorLevel)
			exist := true
	}
	if(exist)
		Sleep, 1000
	else
		break
}
Loop, parse, steamVrProcesses, |
	Process, Close, %A_LoopField%
WriteKey(settings_path, "should_restart_steamvr", "")
openvrpath := A_AppData "/../local/openvr/openvrpaths.vrpath"
if(FileExist(openvrpath))
	FileRead, openvrpath, %openvrpath%
runtimeGroup=
vrmonitorPath=
Loop, parse, openvrpath, `n, `r
{
	if(runtimeGroup)
	{
		vrmonitorPath_temp := StrReplace(Trim(A_LoopField, """ `t,\"), "\\", "\") "\bin\win64\vrmonitor.exe"
		if(FileExist(vrmonitorPath_temp))
		{
			vrmonitorPath := vrmonitorPath_temp
			break
		}
	}
	if(InStr(A_LoopField, """runtime"""))
		runtimeGroup := true
}
if(!vrmonitorPath && FileExist(steamPath "\steamapps\common\SteamVR\bin\win64\vrmonitor.exe"))
	vrmonitorPath := steamPath "\steamapps\common\SteamVR\bin\win64\vrmonitor.exe"
if(!vrmonitorPath && FileExist("C:\Program Files (x86)\Steam\steamapps\common\SteamVR\bin\win64\vrmonitor.exe"))
	vrmonitorPath := "C:\Program Files (x86)\Steam\steamapps\common\SteamVR\bin\win64\vrmonitor.exe"
if(!vrmonitorPath)
	return
Sleep, 1000
Run, % StrReplace(vrmonitorPath, "vrserver.exe", "vrstartup.exe")
return
HeadlessBlockCheck:
Critical
if(WinExist("ahk_class #32770 ahk_pid " A_Pid))
	headlessBlockedTime += 0.1
else
	headlessBlockedTime := 0
if(headlessBlockedTime >= 3)
{
	ConsoleLog("`nGame Scanner has exited with errors.`nPress [Enter] to continue . . .")
	DllCall("FreeConsole")
	ExitApp
}
return
OnExitSub:
gosub, CleanTempFiles
ExitApp
GetLanguage()
{
	language_list = 0436|Afrikaans (South Africa),041c|Albanian (Albania),045e|Amharic (Ethiopia),0401|Arabic (Saudi Arabia),1401|Arabic (Algeria),3c01|Arabic (Bahrain),0c01|Arabic (Egypt),0801|Arabic (Iraq),2c01|Arabic (Jordan),3401|Arabic (Kuwait),3001|Arabic (Lebanon),1001|Arabic (Libya),1801|Arabic (Morocco),2001|Arabic (Oman),4001|Arabic (Qatar),2801|Arabic (Syria),1c01|Arabic (Tunisia),3801|Arabic (U.A.E.),2401|Arabic (Yemen),042b|Armenian (Armenia),044d|Assamese,082c|Azeri (Cyrillic),042c|Azeri (Latin),042d|Basque,0423|Belarusian,0445|Bengali,0845|Bengali (Bangladesh),141A|Bosnian (Bosnia/Herzegovina),0402|Bulgarian,0455|Burmese,0403|Catalan,045c|Cherokee (United States),0804|Chinese (People's Republic of China),1004|Chinese (Singapore),0404|Chinese (Taiwan),0c04|Chinese (Hong Kong SAR),1404|Chinese (Macao SAR),041a|Croatian,101a|Croatian (Bosnia/Herzegovina),0405|Czech,0406|Danish,0465|Divehi,0413|Dutch (Netherlands),0813|Dutch (Belgium),0466|Edo,0409|English (United States),0809|English (United Kingdom),0c09|English (Australia),2809|English (Belize),1009|English (Canada),2409|English (Caribbean),3c09|English (Hong Kong SAR),4009|English (India),3809|English (Indonesia),1809|English (Ireland),2009|English (Jamaica),4409|English (Malaysia),1409|English (New Zealand),3409|English (Philippines),4809|English (Singapore),1c09|English (South Africa),2c09|English (Trinidad),3009|English (Zimbabwe),0425|Estonian,0438|Faroese,0429|Farsi,0464|Filipino,040b|Finnish,040c|French (France),080c|French (Belgium),2c0c|French (Cameroon),0c0c|French (Canada),240c|French (Democratic Rep. of Congo),300c|French (Cote d'Ivoire),3c0c|French (Haiti),140c|French (Luxembourg),340c|French (Mali),180c|French (Monaco),380c|French (Morocco),e40c|French (North Africa),200c|French (Reunion),280c|French (Senegal),100c|French (Switzerland),1c0c|French (West Indies),0462|Frisian (Netherlands),0467|Fulfulde (Nigeria),042f|FYRO Macedonian,083c|Gaelic (Ireland),043c|Gaelic (Scotland),0456|Galician,0437|Georgian,0407|German (Germany),0c07|German (Austria),1407|German (Liechtenstein),1007|German (Luxembourg),0807|German (Switzerland),0408|Greek,0474|Guarani (Paraguay),0447|Gujarati,0468|Hausa (Nigeria),0475|Hawaiian (United States),040d|Hebrew,0439|Hindi,040e|Hungarian,0469|Ibibio (Nigeria),040f|Icelandic,0470|Igbo (Nigeria),0421|Indonesian,045d|Inuktitut,0410|Italian (Italy),0810|Italian (Switzerland),0411|Japanese,044b|Kannada,0471|Kanuri (Nigeria),0860|Kashmiri,0460|Kashmiri (Arabic),043f|Kazakh,0453|Khmer,0457|Konkani,0412|Korean,0440|Kyrgyz (Cyrillic),0454|Lao,0476|Latin,0426|Latvian,0427|Lithuanian,043e|Malay (Malaysia),083e|Malay (Brunei Darussalam),044c|Malayalam,043a|Maltese,0458|Manipuri,0481|Maori (New Zealand),044e|Marathi,0450|Mongolian (Cyrillic),0850|Mongolian (Mongolian),0461|Nepali,0861|Nepali (India),0414|Norwegian (Bokmål),0814|Norwegian (Nynorsk),0448|Oriya,0472|Oromo,0479|Papiamentu,0463|Pashto,0415|Polish,0416|Portuguese (Brazil),0816|Portuguese (Portugal),0446|Punjabi,0846|Punjabi (Pakistan),046B|Quecha (Bolivia),086B|Quecha (Ecuador),0C6B|Quecha (Peru),0417|Rhaeto-Romanic,0418|Romanian,0818|Romanian (Moldava),0419|Russian,0819|Russian (Moldava),043b|Sami (Lappish),044f|Sanskrit,046c|Sepedi,0c1a|Serbian (Cyrillic),081a|Serbian (Latin),0459|Sindhi (India),0859|Sindhi (Pakistan),045b|Sinhalese (Sri Lanka),041b|Slovak,0424|Slovenian,0477|Somali,042e|Sorbian,0c0a|Spanish (Spain (Modern Sort)),040a|Spanish (Spain (Traditional Sort)),2c0a|Spanish (Argentina),400a|Spanish (Bolivia),340a|Spanish (Chile),240a|Spanish (Colombia),140a|Spanish (Costa Rica),1c0a|Spanish (Dominican Republic),300a|Spanish (Ecuador),440a|Spanish (El Salvador),100a|Spanish (Guatemala),480a|Spanish (Honduras),e40a|Spanish (Latin America),080a|Spanish (Mexico),4c0a|Spanish (Nicaragua),180a|Spanish (Panama),3c0a|Spanish (Paraguay),280a|Spanish (Peru),500a|Spanish (Puerto Rico),540a|Spanish (United States),380a|Spanish (Uruguay),200a|Spanish (Venezuela),0430|Sutu,0441|Swahili,041d|Swedish,081d|Swedish (Finland),045a|Syriac,0428|Tajik,045f|Tamazight (Arabic),085f|Tamazight (Latin),0449|Tamil,0444|Tatar,044a|Telugu,041e|Thai,0851|Tibetan (Bhutan),0451|Tibetan (People's Republic of China),0873|Tigrigna (Eritrea),0473|Tigrigna (Ethiopia),0431|Tsonga,0432|Tswana,041f|Turkish,0442|Turkmen,0480|Uighur (China),0422|Ukrainian,0420|Urdu,0820|Urdu (India),0843|Uzbek (Cyrillic),0443|Uzbek (Latin),0433|Venda,042a|Vietnamese,0452|Welsh,0434|Xhosa,0478|Yi,043d|Yiddish,046a|Yoruba,0435|Zulu
	result=
	Loop, Parse, language_list, `,
	{
		if(InStr(A_LoopField, A_Language))
		{
			StringReplace, result, A_LoopField, %A_Language%|
			break
		}
	}
	return result
}
ReadKey(path, key)
{
	static error_char := Chr(0xfffd)
	FileRead, file, %path%
	if(InStr(file, error_char))
		FileRead, file, *P1252 %path%
	return ReadVarKey(file, key)
}
ReadVarKey(var, key)
{
	reg = im)(*ANYCRLF)^\Q%key%\E *= *["“”](.*)["“”] *$
	RegExMatch(var, reg, out)
	return Trim(out1)
}
ReadBool(path, key)
{
	value := ReadKey(path, key)
	if(value = "" || value = "false")
		return false
	else
		return true
}
AbsolutePath(path, dir := "")
{
	global emuvr_path
	if(dir = "")
		dir := emuvr_path
	if(SubStr(path, 1, 1) = "\")
		StringTrimLeft, path, path, 1
	if(SubStr(path, 0, 1) = "\")
		StringTrimRight, path, path, 1
	IfNotInString, path, :\
	path := dir "\" path
	return path
}
RelativePath(path, dir := "")
{
	global emuvr_path
	if(dir = "")
		dir := emuvr_path
	if(SubStr(path, 0, 1) != "\")
		dir .= "\"
	reg := "i)^" StrReplace(dir, "\", "\\")
	return RegExReplace(path, reg, "")
}
GetCoreRecursive(path)
{
	global roms_dir
	loop, 50
	{
		if(path = roms_dir || SubStr(path, 0, 1) = ":")
			return false
		if(FileExist(path "\emuvr_core.txt"))
			return path "\emuvr_core.txt"
		path := GetParentDir(path)
	}
	return false
}
PadIfFolder(path)
{
	if(FileExist(path) == "D")
		return path . "\"
	else
		return path
}
Split(ByRef left, ByRef right, delimiter, text)
{
	separatorPos := InStr(text, delimiter)
	if(separatorPos)
	{
		left := SubStr(text, 1, separatorPos - 1)
		right := SubStr(text, separatorPos + StrLen(delimiter))
	}
	else
	{
		left := text
		right=
	}
}
InList(var, list, delimiter = ",")
{
	if(delimiter != ",")
		list := StrReplace(StrReplace(list, ",", ",,"), delimiter, ",")
	if var in %list%
		return true
	else
		return false
}
ListInList(var, list, delimiter = ",")
{
	Loop, Parse, var, %delimiter%
	{
		if(A_LoopField && InList(A_LoopField, list, delimiter))
			return true
	}
	return false
}
GetParentDir(path)
{
	return SubStr(path, 1, InStr(SubStr(path, 1, -1), "\", 0, 0) - 1)
}
GetOverrideKeys(core, media)
{
	global core_overrides_list, parent_media
	keys=
	key=
	Loop, parse, core_overrides_list, `n, `r
	{
		if(InStr(A_LoopField, "key = "))
			key := StrReplace(A_LoopField, "key = ", "")
		if(core != "" && InStr(A_LoopField, "cores = ") && InStr(A_LoopField, "|" core "|"))
			keys .= key "|"
		if(media != "" && InStr(A_LoopField, "media = "))
		{
			mediaList := Trim(StrReplace(A_LoopField, "media = "), "|")
			Loop, Parse, mediaList, |
			{
				if(StartsWith(media, A_LoopField) || StartsWith(parent_media[media], A_LoopField))
				{
					keys .= key "|"
					break
				}
			}
		}
	}
	return Trim(keys, "|")
}
ReadOverride(key, core = "", media = "")
{
	global core_overrides_list
	key := StrReplace(key, "!", "")
	if(core != "" || media != "")
	{
		overrideKeys := "|" StrReplace(GetOverrideKeys(core, media), "!", "") "|"
		if(!InStr(overrideKeys, "|" key "|"))
			return ""
	}
	result=
	found = 0
	Loop, parse, core_overrides_list, `n, `r
	{
		if(found == 0 && StrReplace(A_LoopField, "!", "") = ("key = " key))
		{
			found = 1
			continue
		}
		if(found == 1 && A_LoopField = "values = ")
		{
			found = 2
			continue
		}
		else if(found == 2 && A_LoopField = "##########")
		{
			found = -1
			break
		}
		if(found == 2)
			result .= A_LoopField "`r`n"
	}
	return Trim(result, "`r`n")
}
CRC32(path)
{
	global sevenzip_path
	cmd = "%sevenzip_path%" -ba h "%path%"
	crc := RunCmd(cmd)
	if(RegExMatch(crc, "^[0-9A-F]{8} +\d"))
		return SubStr(crc, 1, 8)
	else
		return "Error"
	return crc
}
FileMD5(sFile = "", cSz = 4)
{
	cSz := (cSz < 0 || cSz > 8) ? 2 ** 22 : 2 ** (18 + cSz)
	VarSetCapacity(Buffer, cSz, 0)
	hFil := DllCall("CreateFile", Str, sFile, UInt, 0x80000000, Int, 3, Int, 0, Int, 3, Int, 0, Int, 0)
	IfLess, hFil, 1
	Return, hFil
	hMod := DllCall("LoadLibrary", Str, "advapi32.dll")
	DllCall("GetFileSizeEx", UInt, hFil, UInt, &Buffer)
	fSz := NumGet(Buffer, 0, "Int64")
	VarSetCapacity(MD5_CTX, 104, 0)
	DllCall("advapi32\MD5Init", UInt, &MD5_CTX)
	Loop % (fSz // cSz + !!Mod(fSz, cSz))
	{
		DllCall("ReadFile", UInt, hFil, UInt, &Buffer, UInt, cSz, UIntP, bytesRead, UInt, 0)
		DllCall("advapi32\MD5Update", UInt, &MD5_CTX, UInt, &Buffer, UInt, bytesRead)
	}
	DllCall("advapi32\MD5Final", UInt, &MD5_CTX)
	DllCall("CloseHandle", UInt, hFil)
	Loop % StrLen(Hex := "123456789ABCDEF0")
	{
		N := NumGet(MD5_CTX, 87 + A_Index, "Char")
		MD5 .= SubStr(Hex, N >> 4, 1) . SubStr(Hex, N & 15, 1)
	}
	DllCall("FreeLibrary", UInt, hMod)
	return MD5
}
FileGetTail(path, lines := 1, reverse := false)
{
	static blockSize := 4 * 1024
	file := FileOpen(path, "r `r`n")
	tailBlockSeek := Mod(file.Length - 1, blockSize) + 1
	file.Seek(-tailBlockSeek, 2)
	Loop
	{
		result := file.Read()
		if(InStr(result, "`n"))
		{
			StrReplace(result, "`n",, lineCount)
			lineCount += SubStr(result, 0) = "`n" ? 0 : 1
			if(lineCount > lines)
			{
				result := SubStr(result, InStr(result, "`n",,, lineCount - lines) + 1)
				break
			}
		}
		if(A_Index > Floor((file.Length - 1) / blockSize))
			break
		file.Seek(-tailBlockSeek - A_Index * blockSize, 2)
	}
	file.Close()
	result := Trim(result, "`n")
	if(reverse)
	{
		temp=
		Loop, parse, result, `n, `r
			temp := A_LoopField "`n" temp
		result := Trim(temp, "`n")
	}
	Return result
}
DecodePico8Title(path)
{
	static pico_font := { "0": "111101101101111", "1": "110010010010111", "2": "111001111100111", "3": "111001011001111", "4": "101101111001001", "5": "111100111001111", "6": "100100111101111", "7": "111001001001001", "8": "111101111101111", "9": "111101111001001", "A": "111101111101101", "B": "111101110101111", "C": "011100100100011", "D": "110101101101111", "E": "111100110100111", "F": "111100110100100", "G": "011100100101111", "H": "101101111101101", "I": "111010010010111", "J": "111010010010110", "K": "101101110101101", "L": "100100100100111", "M": "111111101101101", "N": "110101101101101", "O": "011101101101110", "P": "111101111100100", "Q": "010101101110011", "R": "111101110101101", "S": "011100111001110", "T": "111010010010010", "U": "101101101101011", "V": "101101101111010", "W": "101101101111111", "X": "101101010101101", "Y": "101101111001111", "Z": "111001010100111", "!": "010010010000010", "?": "111001011000010", ":": "000010000010000", ";": "000010000010100", "<": "001010100010001", "=": "000111000111000", ">": "100010001010100", "(": "010100100100010", ")": "010001001001010", "+": "000010111010000", ",": "000000000010100", "-": "000000111000000", ".": "000000000000010", "_": "000000000000111", "'": "010100000000000" }
	if(!DllCall("GetModuleHandle", "str", "gdiplus", "ptr"))
	{
		VarSetCapacity(si, 16, 0)
		NumPut(1, si, 0, "UInt")
		DllCall("gdiplus\GdiplusStartup", "UPtrP", pToken, "UPtr", &si, "UPtr", 0)
	}
	hBitmap := LoadPicture(path, "GDI+")
	if(!hBitmap)
		Goto, DecodeCleanup
	DllCall("gdiplus\GdipCreateBitmapFromHBITMAP", "ptr", hBitmap, "ptr", 0, "ptr*", pBitmap)
	if(!pBitmap)
		Goto, DecodeCleanup
	title=
	Loop, % Floor(125 / 4)
	{
		colX := 18 + (A_Index - 1) * 4
		Loop, 5
		{
			py := 167 + A_Index - 1
			Loop, 3
			{
				px := colX + A_Index - 1
				DllCall("gdiplus\GdipBitmapGetPixel", "ptr", pBitmap, "int", px, "int", py, "uint*", color)
				pixels .= ((color >> 16) & 0xFF) > 128 ? 1 : 0
			}
		}
		foundChar := " "
		for, char, pattern in pico_font
		{
			if(pixels = pattern)
			{
				foundChar := char
				break
			}
		}
		title .= foundChar
		pixels=
	}
	StringUpper, title, title, T
	title := trim(title)
DecodeCleanup:
	if(pBitmap)
		DllCall("gdiplus\GdipDisposeImage", "ptr", pBitmap)
	if(hBitmap)
		DllCall("DeleteObject", "ptr", hBitmap)
	if(StrLen(title) >= 3)
		return RegExReplace(title, " +", " ")
	SplitPath, path,,,, fileName
	return StrReplace(fileName, ".p8", "")
}
UppercaseSort(a1, a2)
{
	StringCaseSense, On
	StringUpper, a1, a1
	StringUpper, a2, a2
	return a1 > a2 ? 1 : a1 < a2 ? -1 : 0
}
SetProgress(pct = 0, state = "", progressBar = true)
{
	global win_title, isHeadless, diagProgressHwnd
	hwnd := isHeadless ? diagProgressHwnd : scrollGUI.hwnd
	title := isHeadless ? "EmuVR Diagnostics" : win_title
	text := (pct > 0) ? (Floor(pct) "% - " title) : title
	WinSetTitle, % "ahk_id " hwnd,, %text%
	SetTaskbarProgress(pct, state, hwnd)
	if(progressBar)
		Progress, % (pct > 0) ? pct : "Off"
	if(isHeadless && pct > 0)
	{
		static prevPct
		if(prevPct != pct)
			ConsoleLog("Progress: " pct "%")
		prevPct := pct
	}
}
SetTaskbarProgress(pct, state = "", hwnd = "")
{
	static tbl, s0 := 0, sI := 1, sN := 2, sE := 4, sP := 8
	if(!tbl)
	{
		Try
			tbl := ComObjCreate("{56FDF344-FD6D-11d0-958A-006097C9A090}" , "{ea1afb91-9e28-4b86-90e9-9e9f8a5eefaf}")
		Catch
			Return 0
	}
	if hwnd =
		hwnd := WinExist()
	if pct is not number
		state := pct, pct := ""
	else if(pct = 0 && state="")
		state := 0, pct := ""
	if state in 0,I,N,E,P
		DllCall(NumGet(NumGet(tbl + 0) + 10 * A_PtrSize), "uint", tbl, "uint", hwnd, "uint", s%state%)
	if pct !=
		DllCall(NumGet(NumGet(tbl + 0) + 9 * A_PtrSize), "uint", tbl, "uint", hwnd, "int64", pct * 10, "int64", 1000)
	Return 1
}
FileGetSize(path, units = "")
{
	FileGetSize, size, %path%, %units%
	return size
}
FileGetTime(path, utc := true, type:= "M", format := "yyyy-MM-dd HH-mm-ss")
{
	global UTC_Delta
	FileGetTime, time, %path%, %type%
	if(utc)
		time += UTC_Delta, Minutes
	FormatTime, time, %time%, %format%
	return time
}
FileCopyTime(source, dest, type := "M")
{
	FileGetTime, time, %source%, %type%
	FileSetTime, %time%, %dest%, %type%
}
PadText(txt, width = 30, min := 4, char := " ", right := true)
{
	pad := width - StrLen(txt)
	if(pad < min)
		pad := 8 - Mod(StrLen(txt), 8) + 4
	if(right)
	{
		Loop, % pad
			txt := txt char
	}
	else
	{
		Loop, % pad
			txt := char txt
	}
	return txt
}
ReadableNumber(number)
{
	return RegExReplace(number ? number : 0, "\G\d+?(?=(\d{3})+(?:\D|$))", "$0,")
}
StartsWith(haystack, needle)
{
	return InStr(haystack, needle) == 1
}
SteamUrlEscape(url)
{
	return "file:///" UrlEscape(StrReplace(StrReplace(StrReplace(StrReplace(url, "\", "/"), "%", "%25"), "#", "%23"), "!", "%21"))
}
UrlEscape(url)
{
	flags := 0x00040000
	pcche := 500
	VarSetCapacity(newUrl, 500, 0)
	DllCall("shlwapi\UrlEscape", Str, url, Str, newUrl, UIntP, pcche, UInt, flags)
	return newUrl
}
GetUpdatedMedia(media)
{
	global
	index = 1
	while (index < update_media0)
	{
		index_new := index + 1
		if(media = update_media%index%)
			return update_media%index_new%
		index += 2
	}
}
GetEmuVRVersion()
{
	global emuvr_path, emuvr_date, settings_path
	path = %emuvr_path%\EmuVR_Data\Managed\Assembly-CSharp.dll
	if(!FileExist(path))
		path = %emuvr_path%\Build\EmuVR\EmuVR_Data\Managed\Assembly-CSharp.dll
	FileGetTime, time, %path%
	FileGetSize, size, %path%
	emuvr_date := FileGetTime(path)
	timesize := time . size . ""
	Split(cache, cache_version, "|", ReadKey(settings_path, "evrvc"))
	if(cache . "" = timesize && cache_version != "")
		return cache_version
	VarSetCapacity(dllContent, 0)
	FileRead, dllContent, %path%
	size := VarSetCapacity(dllContent)
	currentFormat := A_FormatInteger
	SetFormat, Integer, H
	Loop, %size%
	{
		if(Mod(A_Index, 2) != 0)
		{
			byte := SubStr(NumGet(dllContent, A_Index - 1, "UChar"), 3) . " "
			if(byte = 0x0)
				byte := "40"
			content .= Chr("0x" . byte)
		}
	}
	SetFormat, Integer, %currentFormat%
	if(RegExMatch(content, "(1@\.@0@(\.@([1-9]@)+([0-9]@)*)+(a@(\d@)+)?)", version))
	{
		StringReplace, version, version, @,, 1
		WriteKey(settings_path, "evrvc", timesize "|" version)
		return version
	}
}
CompareVersion(v1, v2)
{
	StringSplit, splitA, v1, a
	StringSplit, splitB, v2, a
	result := 0
	StringSplit, a, splitA1, .
	StringSplit, b, splitB1, .
	count := a0 > b0 ? a0 : b0
	Loop, %count%
	{
		a := a%A_Index%
		b := b%A_Index%
		if(a > b || (a != "" && b = ""))
		{
			result = 1
			break
		}
		else if(a < b || (a = "" && b != ""))
		{
			result = -1
			break
		}
	}
	if(result == 0)
	{
		a := splitA2 == "" ? 999 : splitA2
		b := splitB2 == "" ? 999 : splitB2
		if(a > b)
			result = 1
		else if (a < b)
			result = -1
	}
	return result
}
WmiGet(path, value, getArray := false)
{
	try
	{
		static service := ComObjGet("winmgmts:\\.\root\cimv2")
		items := service.ExecQuery("SELECT " . value . " FROM " . path)
		if(getArray)
			return items
		for item in items
			return item[value]
	}
}
GetStack()
{
	maxDepth := 10
	stack := "Call Stack:`n"
	Loop, % maxDepth
	{
		e := Exception("", -A_Index)
		if(e.What == -A_Index || !e.What)
			break
		stack .= A_Index ": " e.What " (Line " e.Line ")`n"
	}
	return stack
}
ConsoleLog(text)
{
	global consoleHandle
	if(!consoleHandle)
	{
		if(!DllCall("AttachConsole", int, -1))
			DllCall("AllocConsole")
		consoleHandle := DllCall("GetStdHandle", "UInt", -11, "UPtr")
		if(consoleHandle)
			ConsoleLog("`n")
	}
	text := text . "`n"
	DllCall("WriteConsole", "UPtr", consoleHandle, "Str", text, "UInt", StrLen(text), "UInt*", written, "UInt", 0)
}
RunCmd(cmd, trimChars := "`r`n`t ")
{
	clip := ClipboardAll
	Clipboard=
	RunWait, %comspec% /D /c "%cmd%" | clip,, Hide
	result := Trim(Clipboard, trimChars)
	Clipboard := clip
	return result
}