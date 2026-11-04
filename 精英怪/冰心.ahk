#Include "..\lib.ahk"

maxPoints := 5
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
                Sleep(36)
            }
            MouseMove_Click_Sleep(1518, 643, 8)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 2) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(844, 1424, 8)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 3) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(1567, 692, 8)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 4) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(1418, 929, 8)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 5) {
            Sleep(370)
            SendInputDrag(1750, 1163, 1389, 313, 700)
            MouseMove_Click_Sleep(1746, 1498, 20)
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