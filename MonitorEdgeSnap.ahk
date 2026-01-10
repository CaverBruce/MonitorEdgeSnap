#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

;-------------------------------------------------------------------;
; MonitorEdgeSnap.ahk
; UpDownSnap script originally by Jason Clement and modified like this (TienLeok Ngo)...
; https://www.pixelchef.net/how-snap-windows-horizontally-windows-7
; Change functionality to monitor edge snapping as it suits larger monitors better than 
;  window filling top half of monitor.                       Bruce Mutton from 18Jan2020
; Change focus from centre of active window, to relevant edge of active window 19Jan2020

;-------------------------------------------------------------------;
;USAGE:
; Ctrl+shift+Win+up arrow    = snap active window edge to top of monitor
; Ctrl+shift+Win+down arrow  = snap active window edge to bottom of monitor
; Ctrl+shift+Win+left arrow  = snap active window edge to left of monitor
; Ctrl+shift+Win+right arrow = snap active window edge to right of monitor
;-------------------------------------------------------------------;

; Compile this ahk scrip and copy resultant exe file to C:\Program Files\AutoHotKey
; Load at startup by coping a shortcut to startup [locate using Run shell:startup]

;-------------------------------------------------------------------;
; snap active window edge to top of monitor
;-------------------------------------------------------------------;
^+#Up::
WinGet MinMax, MinMax, A
if (MinMax != 0) WinRestore, A ; if 'A'ctive window is not 'restored', restore it
WinMaximize,A                 ; maximise it
WinGetPos,X,Y,W,H,A,,,

SysGet, MonitorCount, MonitorCount
Loop, % MonitorCount
{
SysGet, MonitorWorkArea, MonitorWorkArea, % A_Index
L := MonitorWorkAreaLeft
R := MonitorWorkAreaRight
T := MonitorWorkAreaTop
B := MonitorWorkAreaBottom
                       ; MidX and MidY define the focus point for this operation
MidX := Round(X+(W/2)) ; find middle top/btm edge of active window
MidY := Y              ; find top edge of active window            := Round(Y+(H/2)) ; find middle of sides of active window
; MsgBox % "L:`t" . L . "`n" . "MidX:`t" . MidX . "`n" . "R:`t" . R . "`n" . "T:`t" . T . "`n" . "MidY:`t" . MidY . "`n" . "B:`t" . B . "`n"

; If both MidX and MidY are on this monitor, then...
if (L <= MidX and MidX < R and T <= MidY and MidY < B) {
H := H + Y - T            ; adjust window height ; H := Round((B - T)/2)
Y := T                    ; snap to top

; X := L - 5                ; snap to left
; W := R - L + 10           ; fit monitor width

WinMove,A,,X,Y,W,H 
return
}
}
return

;-------------------------------------------------------------------;
; snap active window edge to bottom of monitor
;-------------------------------------------------------------------;
^+#Down::
WinGet MinMax, MinMax, A
if (MinMax != 0) WinRestore, A
WinMaximize,A
WinGetPos,X,Y,W,H,A,,,

SysGet, MonitorCount, MonitorCount
Loop, % MonitorCount
{
SysGet, MonitorWorkArea, MonitorWorkArea, % A_Index
L := MonitorWorkAreaLeft
R := MonitorWorkAreaRight
T := MonitorWorkAreaTop
B := MonitorWorkAreaBottom
                       ; MidX and MidY define the focus point for this operation
MidX := Round(X+(W/2)) ; find middle top/btm edge of active window
MidY := Y + H          ; find bottom edge of active window            := Round(Y+(H/2)) ; find middle of sides of active window
; MsgBox % "L:`t" . L . "`n" . "MidX:`t" . MidX . "`n" . "R:`t" . R . "`n" . "T:`t" . T . "`n" . "MidY:`t" . MidY . "`n" . "B:`t" . B . "`n"

; This will be the place to change from shifting to bottom and stretching, to just stretching
; If Window is on this monitor, then...
if (L <= MidX and MidX < R and T <= MidY and MidY < B) {
H := B - Y                       ; adjust window height ; H := Round((B - T)/2)

; X := L - 5                     ; snap to left
; Y := T + Round((B - T)/2) + 1  ; snap to mid height
; W := R - L + 10                ; fit monitor width

WinMove,A,,X,Y,W,H
return
}
}
return

;-------------------------------------------------------------------;
; snap active window edge to left of monitor
;-------------------------------------------------------------------;
^+#Left::
WinGet MinMax, MinMax, A
if (MinMax != 0) WinRestore, A ; if 'A'ctive window is not 'restored', restore it
WinMaximize,A                 ; maximise it
WinGetPos,X,Y,W,H,A,,,

SysGet, MonitorCount, MonitorCount
Loop, % MonitorCount
{
SysGet, MonitorWorkArea, MonitorWorkArea, % A_Index
L := MonitorWorkAreaLeft
R := MonitorWorkAreaRight
T := MonitorWorkAreaTop
B := MonitorWorkAreaBottom
                       ; MidX and MidY define the focus point for this operation
MidX := X              ; find left side active window := Round(X+(W/2)) ; find middle top/btm edge of active window
MidY := Round(Y+(H/2)) ; find middle of sides of active window
; MsgBox % "L:`t" . L . "`n" . "MidX:`t" . MidX . "`n" . "R:`t" . R . "`n" . "T:`t" . T . "`n" . "MidY:`t" . MidY . "`n" . "B:`t" . B . "`n"

; This will be the place to change from shifting to top and stretching, to just stretching
; If Window is on this monitor, then...
if (L <= MidX and MidX < R and T <= MidY and MidY < B) {
W := W + X - L
X := L

WinMove,A,,X,Y,W,H 
return
}
}
return

;-------------------------------------------------------------------;
; snap active window edge to right of monitor
;-------------------------------------------------------------------;
^+#Right::
WinGet MinMax, MinMax, A
if (MinMax != 0) WinRestore, A
WinMaximize,A
WinGetPos,X,Y,W,H,A,,,

SysGet, MonitorCount, MonitorCount
Loop, % MonitorCount
{
SysGet, MonitorWorkArea, MonitorWorkArea, % A_Index
L := MonitorWorkAreaLeft
R := MonitorWorkAreaRight
T := MonitorWorkAreaTop
B := MonitorWorkAreaBottom
                       ; MidX and MidY define the focus point for this operation
MidX := X + W          ; find right side of active window := Round(X+(W/2)) ; find middle top/btm edge of active window
MidY := Round(Y+(H/2)) ; find middle of sides of active window
; MsgBox % "L:`t" . L . "`n" . "MidX:`t" . MidX . "`n" . "R:`t" . R . "`n" . "T:`t" . T . "`n" . "MidY:`t" . MidY . "`n" . "B:`t" . B . "`n"

; This will be the place to change from shifting to bottom and stretching, to just stretching
; If Window is on this monitor, then...
if (L <= MidX and MidX < R and T <= MidY and MidY < B) {
W := R - X

WinMove,A,,X,Y,W,H
return
}
}
return

; END
