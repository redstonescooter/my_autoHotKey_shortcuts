#NoEnv  ; Recommended for performance and compatibility
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory
#IfWinActive ahk_class ConsoleWindowClass  ; Bash/Terminal-specific shortcuts
#IfWinActive, ahk_exe Code.exe  ; VS Code-specific shortcuts
#IfWinActive, ahk_exe ubuntu.exe  ; WSL2 Ubuntu-specific shortcuts

; Global shortcut context detection
IsTerminal() {
    return WinActive("ahk_class ConsoleWindowClass") 
        || WinActive("ahk_exe ubuntu.exe") 
        || WinActive("ahk_exe Code.exe")
}

; Custom Shortcuts for Terminals and VS Code

; Ctrl+Shift+C: Copy (Override default behavior)
^+c::
    if (IsTerminal()) {
        Send, ^{Insert}
    } else {
        Send, ^c
    }
return

; Ctrl+Shift+V: Paste (Override default behavior)
^+v::
    if (IsTerminal()) {
        Send, +{Insert}
    } else {
        Send, ^v
    }
return

; Ctrl+Shift+T: New Terminal/Tab
^+t::
    if WinActive("ahk_exe Code.exe") {
        Send, ^+{backtick}  ; VS Code new terminal
    } else if WinActive("ahk_class ConsoleWindowClass") {
        Send, ^{shift down}t{shift up}  ; Windows Terminal new tab
    } else if WinActive("ahk_exe ubuntu.exe") {
        Send, ^{shift down}t{shift up}  ; WSL Terminal new tab
    }
return

; Ctrl+Shift+W: Close Terminal/Tab
^+w::
    if WinActive("ahk_exe Code.exe") {
        Send, ^{F4}  ; Close VS Code terminal
    } else {
        Send, ^{shift down}w{shift up}  ; Close terminal tab
    }
return

; Ctrl+Alt+Left/Right: Switch Terminal Tabs
^!Left::
    if (IsTerminal()) {
        Send, ^{PgUp}
    }
return

^!Right::
    if (IsTerminal()) {
        Send, ^{PgDn}
    }
return

; Advanced: Text Selection and Movement Shortcuts
; Ctrl+Shift+Left/Right: Select Word
^+Left::
    if (IsTerminal()) {
        Send, ^{Left}{shift down}^{Right}{shift up}
    }
return

^+Right::
    if (IsTerminal()) {
        Send, ^{Right}{shift down}^{Left}{shift up}
    }
return

; Optional: Add more custom shortcuts here