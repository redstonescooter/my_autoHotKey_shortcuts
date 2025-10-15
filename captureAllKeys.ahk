#Requires AutoHotkey v2

ih := InputHook()
ih.KeyOpt("{All}", "N")   ; Notify on every key-down
ih.Start()

ToolTip "Press any key..."
ih.Wait()                 ; Wait until a key is pressed
ToolTip

keyVK := ih.EndKey.VK     ; Virtual key code
keySC := ih.EndKey.SC     ; Scan code

keyName := GetKeyName(Format("vk{:x}sc{:x}", keyVK, keySC))
MsgBox "You pressed: " keyName