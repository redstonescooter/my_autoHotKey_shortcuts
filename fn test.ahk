#Requires AutoHotkey v2.0
#SingleInstance Force

global fnMode := false

; Toggle "Fn mode" with Ctrl+Shift+F
^+f::fnMode := !fnMode

; Remap Esc key behavior
Esc::
{
    if fnMode
        Send "{Esc}"  ; Normal Esc function
    else
        Send "^t"     ; Ctrl+T opens a new tab in most browsers
}