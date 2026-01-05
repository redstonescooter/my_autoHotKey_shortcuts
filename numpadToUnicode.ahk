#Requires AutoHotkey v2.0
#SingleInstance Force

; -------------------------
; INITIALIZATION
; -------------------------
; Ensure CapsLock starts in the OFF state
SetCapsLockState "AlwaysOff"

; -------------------------
; 1) Make Media_Next toggle CapsLock
; -------------------------
LAlt & Media_Next::
{
    ; Toggle the CapsLock state
    currentState := GetKeyState("CapsLock", "T")
    if (currentState)
        SetCapsLockState "Off"
    else
        SetCapsLockState "On"
}

; -------------------------
; 2) Make CapsLock a pure modifier (never toggle)
; -------------------------
; This sends a virtual key that doesn't do anything visible
; but allows CapsLock to be detected as "physically pressed"
*CapsLock::Send "{Blind}{vk07}"

; -------------------------
; 3) CapsLock-based hotkeys
; -------------------------
; Use #HotIf to define hotkeys that only work when CapsLock is physically held
#HotIf GetKeyState("CapsLock", "P")

; Example: Numpad tracking (your original code)
Numpad0::
Numpad1::
Numpad2::
Numpad3::
Numpad4::
Numpad5::
Numpad6::
Numpad7::
Numpad8::
Numpad9::
{
    global numpadUsed := true
    SetTimer ClearFlag, -10
}

; Add your other CapsLock + key combinations here
; For example:
; h::Send "{Left}"
; j::Send "{Down}"
; k::Send "{Up}"
; l::Send "{Right}"

#HotIf

; -------------------------
; 4) Helper function for numpad tracking
; -------------------------
ClearFlag()
{
    global numpadUsed := false
}

; Global variable for tracking
global numpadUsed := false


; =========================
; CapsLock layer (no LAlt)
; =========================

#HotIf !GetKeyState("LAlt", "P")   ; Only active when LAlt is NOT held

CapsLock & Numpad6::SendText "→"
CapsLock & Numpad4::SendText "←"
CapsLock & Numpad2::SendText "↓"
CapsLock & Numpad8::SendText "↑"

CapsLock & Numpad9::SendText "✅"
CapsLock & Numpad7::SendText "❌"

CapsLock & Numpad1::SendText "⁄"
CapsLock & Numpad3::SendText "‖"

CapsLock & NumpadSub::SendText "—"
CapsLock & -::SendText "—"

#HotIf   ; End of CapsLock-only layer


; ====================================
; LAlt + CapsLock layer (LAlt held)
; ====================================

#HotIf GetKeyState("LAlt", "P")    ; Only active when LAlt IS held

CapsLock & Numpad9::SendText "➕"
CapsLock & Numpad7::SendText "➖"
CapsLock & Numpad8::SendText "☯️"

CapsLock & Numpad4::SendText "🟢"
CapsLock & Numpad5::SendText "🟡"
CapsLock & Numpad6::SendText "🔴"

CapsLock & Numpad1::SendText "📌"
CapsLock & Numpad2::SendText "⁉️"
CapsLock & Numpad3::SendText "💡"

#HotIf   ; End of LAlt+CapsLock layer