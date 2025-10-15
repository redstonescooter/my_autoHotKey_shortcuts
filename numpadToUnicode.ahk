#Requires AutoHotkey v2.0

numpadUsed := false

; ── 1.  Mark that a Numpad key is currently down ───────────────────────────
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
    global numpadUsed := true                    ; flag: "a numpad key was pressed"
    SetTimer(ClearFlag, -10)                     ; clear flag when key goes up
}

#HotIf

ClearFlag() {
    global numpadUsed := false
}

; ── 2.  Send the wanted symbol (and keep CapsLock state) ──────────────────
CapsLock & Numpad6::Send "{→}"
CapsLock & Numpad4::Send "{←}"
CapsLock & Numpad2::Send "{↓}"
CapsLock & Numpad8::Send "{↑}"
CapsLock & Numpad9::Send "{✅}"
CapsLock & Numpad7::Send "{❌}"
CapsLock & Numpad1::Send "{⁄}"
CapsLock & -::Send "—"
CapsLock & NumpadSub::Send "—"

; ── 3.  Let CapsLock toggle only if no Numpad key was used ────────────────
~CapsLock Up::
{
    if (!numpadUsed)                      ; nothing interfered
        Send "{Blind}{CapsLock}"          ; toggle the LED
}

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