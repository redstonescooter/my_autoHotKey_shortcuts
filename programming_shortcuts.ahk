#Requires AutoHotkey v2.0
#SingleInstance Force

; -------------------------
; PART 1: Make RAlt send Ctrl
; -------------------------
RAlt::LControl

; Basic character shortcuts (CapsLock + key)
CapsLock & q::Send "_"
CapsLock & w::Send "#"
CapsLock & e::Send "&"
CapsLock & r::Send "*"

; Arrow navigation (CapsLock + key)
CapsLock & l::Send "{Right}"
CapsLock & j::Send "{Left}"
CapsLock & i::Send "{Up}"
CapsLock & k::Send "{Down}"

; Shift + arrow navigation (CapsLock + Shift + key)
#HotIf GetKeyState("CapsLock","P") && GetKeyState("LShift","P")
l::Send "+{Right}"
j::Send "+{Left}"
i::Send "+{Up}"
k::Send "+{Down}"
#HotIf

; Ctrl + arrow navigation (CapsLock + Ctrl + key)
#HotIf GetKeyState("CapsLock", "P") && GetKeyState("LControl", "P")
l::Send "^{Right}"
j::Send "^{Left}"
i::Send "^{Up}"
k::Send "^{Down}"
#HotIf

; Ctrl + Shift + arrow navigation (CapsLock + Ctrl + Shift + key)
#HotIf GetKeyState("CapsLock", "P") && GetKeyState("LControl", "P") && GetKeyState("LShift", "P")
l::Send "^+{Right}"
j::Send "^+{Left}"
i::Send "^+{Up}"
k::Send "^+{Down}"
#HotIf