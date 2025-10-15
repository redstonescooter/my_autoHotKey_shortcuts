#Requires AutoHotkey v2

ih := InputHook()
ih.KeyOpt("{All}", "E")   ; treat every key as an end-key
ih.Start()

ToolTip "Press any key..."
ih.Wait()
ToolTip

keyName := ih.EndKey      ; <-- already the AutoHotkey name
MsgBox "You pressed: " keyName