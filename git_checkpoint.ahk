#Requires AutoHotkey v2.0

LAlt & Media_Prev::
{
    SendText('git add . && git commit -a -m "checkpoint"')
}
return