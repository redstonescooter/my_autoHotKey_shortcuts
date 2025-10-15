#Requires AutoHotkey v2.0

;────────────────────────────────────────────
; 1. Disable CapsLock toggle, make it pure modifier
;────────────────────────────────────────────
*CapsLock::Return   ; prevent system CapsLock from toggling

;────────────────────────────────────────────
; 2. Make SeekForward toggle CapsLock instead
;────────────────────────────────────────────
Media_Next::Send "{CapsLock}"

;────────────────────────────────────────────
; 3. Numpad flag tracking (your original logic)
;────────────────────────────────────────────
numpadUsed := false

#HotIf GetKeyState("CapsLock", "P")  ; only fire while CapsLock is held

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
    SetTimer(ClearFlag, -10)
}
#HotIf

ClearFlag() {
    global numpadUsed := false
}

;────────────────────────────────────────────
; 4. Your custom CapsLock shortcuts
;────────────────────────────────────────────
CapsLock & Numpad6::Send "{→}"
CapsLock & Numpad4::Send "{←}"
CapsLock & Numpad2::Send "{↓}"
CapsLock & Numpad8::Send "{↑}"
CapsLock & Numpad9::Send "✅"
CapsLock & Numpad7::Send "❌"
CapsLock & Numpad1::Send "⁄"
CapsLock & -::Send "—"
CapsLock & NumpadSub::Send "—"

;────────────────────────────────────────────
; 5. Your existing NumpadDot shortcuts
;────────────────────────────────────────────
NumpadDot & Numpad9::SendText "➕"
NumpadDot & Numpad7::SendText "➖"
NumpadDot & Numpad8::SendText "🌴"

NumpadDot & Numpad4::SendText "🟢"
NumpadDot & Numpad5::SendText "🟡"
NumpadDot & Numpad6::SendText "🔴"

NumpadDot & Numpad1::SendText "📌"
NumpadDot & Numpad2::SendText "🚦"
NumpadDot & Numpad3::SendText "💡"

NumpadDot Up::Send "{NumpadDot}"
