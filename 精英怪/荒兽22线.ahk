#Include "..\lib.ahk"

maxPoints := 10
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
            Sleep(390)
            MapMinimize()
            MouseMove(60, 927, 0)
            Loop 3 {
                Click()
                Sleep(32)
            }
            MouseMove_Click_Sleep(1388, 305, 20)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 2) {
            Sleep(330)
            MouseMove_Click_Sleep(1433, 908, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1433, 908, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)
        }
        else if (pointIndex == 3) {
            Sleep(330)
            MouseMove_Click_Sleep(1587, 1000, 80)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1587, 1000, 80)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 4) {
            Sleep(330)
            MouseMove_Click_Sleep(1236, 772, 80)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1236, 772, 80)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 5) {
            Sleep(330)
            MouseMove_Click_Sleep(1272, 1081, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1272, 1081, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)
        }
        else if (pointIndex == 6) {
            Sleep(330)
            MouseMove_Click_Sleep(1555, 671, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1555, 671, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)
        }
        else if (pointIndex == 7) {
            Sleep(330)
            MouseMove_Click_Sleep(1524, 583, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)

            MouseMove_Click_Sleep(1524, 583, 20)
            MouseMove_Click_Sleep(2300, 1500, 50)
        }
        else if (pointIndex == 8) {
            Sleep(330)
            loop 2 {
                MouseMove_Click_Sleep(2253, 958, 20)
                MouseMove_Click_Sleep(2300, 1500, 32)

                MouseMove_Click_Sleep(1226, 291, 50)
            }
        }
        else if (pointIndex == 9) {
            Sleep(370)
            ClickRegion(8, 150)
            MouseMove_Click_Sleep(1137, 1176, 80)
            MouseMove_Click_Sleep(2300, 1500, 50)
        }
        else if (pointIndex == 10) {
            Sleep(370)
            SendInputDrag(2345, 169, 496, 1527, 700)
            MouseMove_Click_Sleep(2332, 179, 20)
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