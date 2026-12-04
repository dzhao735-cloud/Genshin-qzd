#Include "..\lib.ahk"

maxPoints := 11
#HotIf WinActive("ahk_class UnityWndClass")
$Tab:: {
    global pointIndex, maxPoints
    static busy := false
    if busy
        return
    busy := true
    BlockInput(true)
    try {
        OpenMapQuick(pointIndex)
        if (pointIndex == 1) {
            Sleep(360)
            MapMinimize()
            MouseMove(60, 927, 0)
            Loop 3 {
                Click()
                Sleep(32)
            }
            MouseMove_Click_Sleep(1052, 318, 20)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 2) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1199, 1106, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 3) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1047, 952, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 4) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1051, 568, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 5) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1295, 1172, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 6) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1285, 669, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 7) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1499, 876, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 8) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1551, 831, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 9) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(1391, 1101, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 10) {
            Sleep(300)
            loop 2 {
                MouseMove_Click_Sleep(983, 746, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 11) {
            Sleep(330)
            MouseMove_Click_Sleep(1257, 1001, 30)
            Loop 4 {
                Send "f"
                Sleep(30)
            }
            Sleep(430)
            MouseMove_Click_Sleep(1809, 1141, 20)
            MouseMove_Click_Sleep(2300, 1500)
        }
        pointIndex++
        if (pointIndex > maxPoints) {
            pointIndex := 1
            ShowToast("✦ 路线结束，已回到点位 1 (起点)")
        } else {
            ShowToast("✦ 已执行点位 " (pointIndex - 1) " --> 准备点位 " pointIndex)
        }
    } finally {
        ButtonsUp()
        BlockInput(false)
    }
    KeyWait "Tab"
    busy := false
}

#HotIf