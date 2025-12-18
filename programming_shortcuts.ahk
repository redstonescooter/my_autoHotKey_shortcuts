#Requires AutoHotkey v2.0
#SingleInstance Force

; -------------------------
; PART 1: Make RAlt send Ctrl
; -------------------------
RAlt::LAlt
RShift::LShift

; Basic character shortcuts (LAlt + key)
LAlt & q::Send "_"
LAlt & w::Send "{#}{#}{#}{#}"
LAlt & e::Send "&"
LAlt & r::Send "*"

; Arrow navigation with all modifier combinations using GetKeyState
LAlt & l:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
    
    if (ctrl && shift)
        Send "^+{Right}"
    else if ctrl
        Send "^{Right}"
    else if shift
        Send "+{Right}"
    else if alt
        Send "!{Right}"
    else
        Send "{Right}"
}

LAlt & j:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
    
    if (ctrl && shift)
        Send "^+{Left}"
    else if ctrl
        Send "^{Left}"
    else if shift
        Send "+{Left}"
    else if alt
        Send "!{Left}"
    else
        Send "{Left}"
}

LAlt & i:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
    
    if (ctrl && shift && alt)
        Send "!^+{Up}"
    else if(ctrl && shift)
        Send "^+{Up}"
    else if ctrl
        Send "^{Up}"
    else if shift
        Send "+{Up}"
    else if alt
        Send "!{Up}"
    else
        Send "{Up}"
}

LAlt & k:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
    
    if (ctrl && shift && alt)
        Send "!^+{Down}"
    else if (ctrl && shift)
        Send "^+{Down}"
    else if ctrl
        Send "^{Down}"
    else if shift
        Send "+{Down}"
    else if alt
        Send "!{Down}"
    else
        Send "{Down}"
}

LAlt & h:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{Home}"
      else if ctrl
          Send "^{Home}"
      else if shift
          Send "+{Home}"
      else if alt
          Send "!{Home}"
      else
          Send "{Home}"
}

LAlt & n:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{End}"
      else if ctrl
          Send "^{End}"
      else if shift
          Send "+{End}"
      else if alt
          Send "!{End}"
      else
          Send "{End}"
}

LAlt & f:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{PgUp}"
      else if ctrl
          Send "^{PgUp}"
      else if shift
          Send "+{PgUp}"
      else if alt
          Send "!{PgUp}"
      else
          Send "{PgUp}"
}

LAlt & v:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{PgDn}"
      else if ctrl
          Send "^{PgDn}"
      else if shift
          Send "+{PgDn}"
      else if alt
          Send "!{PgDn}"
      else
          Send "{PgDn}"
}

LAlt & m:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{=}"
      else if ctrl
          Send "^{=}"
      else if shift
          Send "+{=}"
      else if alt
          Send "!{=}"
      else
          Send "{=}"
}


LAlt & ,:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{+}"
      else if ctrl
          Send "^{+}"
      else if shift
          Send "+{+}"
      else if alt
          Send "!{+}"
      else
          Send "{+}"
}


LAlt & .:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send "^+{-}"
      else if ctrl
          Send "^{-}"
      else if shift
          Send "+{-}"
      else if alt
          Send "!{-}"
      else
          Send "{-}"
}


LAlt & o:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send ""
      else if ctrl
          Send ""
      else if shift
          Send "{{}"
      else if alt
          Send ""
      else
          Send "{[}"
}

LAlt & p:: {
    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
    alt:= GetKeyState("RAlt", "p")
      if (ctrl && shift)
          Send ""
      else if ctrl
          Send ""
      else if shift
          Send "{}}"
      else if alt
          Send ""
      else
          Send "{]}"
}

;LAlt & r:: {
;    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
;    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
;    alt:= GetKeyState("RAlt", "p")
;      if (ctrl && shift)
;          Send ""
;      else if ctrl
;          Send ""
;      else if shift
;          Send ""
;      else if alt
;          Send ""
;      else
;          Send "{}}"
;}
;
;
;LAlt & e:: {
;    ctrl := GetKeyState("LControl", "P") || GetKeyState("RControl", "P")
;    shift := GetKeyState("LShift", "P") || GetKeyState("RShift", "P")
;    alt:= GetKeyState("RAlt", "p")
;      if (ctrl && shift)
;          Send ""
;      else if ctrl
;          Send ""
;      else if shift
;          Send ""
;      else if alt
;          Send ""
;      else
;          Send "{{}"
;}