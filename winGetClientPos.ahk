#Requires AutoHotkey v1.1.03+
;==============================================================
; winGetClientPos — Gets a window’s client-area position and size in screen coordinates
;
; GitHub: https://github.com/SevenKeyboard/win-get-client-pos
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_winGetClientPos
{
    static _ := VersionManager_winGetClientPos._init()
    _init()    {
        global
        WINGETCLIENTPOS_VERSION := "1.0.0"
    }
}
winGetClientPos(byRef x:="", byRef y:="", byRef w:="", byRef h:="", winTitle:="", winText:="", excludeTitle:="", excludeText:="")    {
    x:= y:= w:= h:= ""
    if (winTitle!=""
        && winTitle~="D)^-?(?:[[:digit:]]+|(0[Xx][[:xdigit:]]+))$"
        && dllCall("User32.dll\IsWindow", "Ptr",winTitle))    {
        hWnd:=winTitle
    }  else if !(hWnd:=winExist(winTitle, winText, excludeTitle, excludeText))    {
        return
    }
    varSetCapacity(RECT,16,0)
    if (dllCall("User32.dll\GetClientRect", "Ptr",hWnd, "Ptr",&RECT)
    && dllCall("User32.dll\ClientToScreen", "Ptr",hWnd, "Ptr",&RECT))    {
        x:=numGet(&RECT,0,"Int"), y:=numGet(&RECT,4,"Int"), w:=numGet(&RECT,8,"Int"), h:=numGet(&RECT,12,"Int")
    }
}