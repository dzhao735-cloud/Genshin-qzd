#Include "..\lib.ahk"

maxPoints := 6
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
            MouseMove_Click_Sleep(1518, 643, 20)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 2) {
            Sleep(350)
            ;VV 因活动额外增加的 VV
            MouseMove_Click_Sleep(844, 1424, 30)
            Loop 4 {
                Sleep(30)
                Send "f"
            }
            Sleep(150)
            Send "f"
            Sleep(280)
            MouseMove_Click_Sleep(1821, 1117, 20)
            MouseMove_Click_Sleep(2300, 1500, 60)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 3) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(1567, 692, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 4) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(1418, 929, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        else if (pointIndex == 5) {
            Sleep(370)
            SendInputDrag(1750, 1163, 1389, 313, 700)
            MouseMove_Click_Sleep(1746, 1498, 20)
            MouseMove_Click_Sleep(2300, 1500)
        }
        else if (pointIndex == 6) {
            Sleep(300)
            loop 3 {
                MouseMove_Click_Sleep(1656, 246, 20)
                MouseMove_Click_Sleep(2300, 1500, 50)
            }
        }
        pointIndex++
        if (pointIndex > maxPoints) {
            pointIndex := 1
            ShowToast("✦ 路线结束，已回到点位 1 (起点)")
        } else {
            if (pointIndex == 6) {
                ShowToast("✦ 已执行点位 " (pointIndex - 1) " --> 准备点位 " pointIndex " 下个点位是加餐")
            } else {
                ShowToast("✦ 已执行点位 " (pointIndex - 1) " --> 准备点位 " pointIndex)
            }
        }
    } finally {
        ButtonsUp()
        BlockInput(false)
    }
    KeyWait "Tab"
    busy := false
}

#HotIf