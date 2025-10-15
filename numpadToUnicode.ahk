#Requires AutoHotkey v2.0

numpadUsed := false

;────────────────────────────────────────────────────────────
; 1. Prevent CapsLock from toggling capitalization
;────────────────────────────────────────────────────────────
*CapsLock::Return        ; disable CapsLock toggle completely

;────────────────────────────────────────────────────────────
; 2. Numpad flag for logic tracking
;────────────────────────────────────────────────────────────
#HotIf GetKeyState("CapsLock", "P")          ; only fire while CapsLock is held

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

;────────────────────────────────────────────────────────────
; 3. Custom combos with CapsLock as a modifier
;────────────────────────────────────────────────────────────
CapsLock & Numpad6::Send "{→}"
CapsLock & Numpad4::Send "{←}"
CapsLock & Numpad2::Send "{↓}"
CapsLock & Numpad8::Send "{↑}"
CapsLock & Numpad9::Send "✅"
CapsLock & Numpad7::Send "❌"
CapsLock & Numpad1::Send "⁄"
CapsLock & -::Send "—"
CapsLock & NumpadSub::Send "—"

;────────────────────────────────────────────────────────────
; 4. Remove CapsLock toggle behavior entirely
;────────────────────────────────────────────────────────────
; We no longer allow CapsLock Up to toggle anything.
; Just ignore release events.
;────────────────────────────────────────────────────────────

;────────────────────────────────────────────────────────────
; 5. Your existing NumpadDot combos remain intact
;────────────────────────────────────────────────────────────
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
