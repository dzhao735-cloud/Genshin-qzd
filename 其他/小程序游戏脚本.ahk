#Requires AutoHotkey v2.0
#SingleInstance Force
CoordMode "Mouse", "Window"
CoordMode "Pixel", "Window"      ; 新增：找色/找图也按窗口坐标
SetWinDelay -1
DllCall("winmm.dll\timeBeginPeriod", "UInt", 1)
OnExit((*) => DllCall("winmm.dll\timeEndPeriod", "UInt", 1))
; 小程序是 Chromium 内核，有时会漏掉过快的点击
; 如果发现点击不生效，把 SendMode "Input" 换成 SendMode "Event"，同时加回 SetMouseDelay 10，并在 MouseMove 和 Click 之间加一点 Sleep。
; 更正我之前的说法：AHK v2 默认就是 DPI 感知的，所以单显示器下不需要手动加 SetThreadDpiAwarenessContext。只有多个不同缩放比例的显示器才可能要处理。
#HotIf WinActive("ahk_class Chrome_WidgetWin_0")
$F1:: {
    AutoGrabCar(1)
}

$F2:: {
    AutoGrabCar(2)
}


; 步骤：
; 1. 点击窗口右边的第1/2个+号 (切换界面要时间)
; 2. 点击左上角的白色旗帜 (切换界面可能需要时间)
; 3. 点击右小角的按钮：出征
AutoGrabCar(plusposition) {
    switch plusposition {
        case 1:
            MouseMove_Click_Sleep(1637, 489, 120)
        case 2:
            MouseMove_Click_Sleep(1640, 1002, 120)
        default:
            return
    }
    MouseMove_Click_Sleep(913, 152, 120)
    MouseMove_Click_Sleep(1518, 1532, 120)
}


;======== helper function ==========
MouseMove_Click_Sleep(x, y, sleeptime := 0, clickbutton := true) {
    MouseMove(x, y, 0)
    if (clickbutton)
        Click()
    if (sleeptime != 0)
        Sleep(sleeptime)
}
#HotIf
