import QtQuick 2.13
import QtQuick.Window 2.13
import GBOS.Ui 1.0

Window {
    id: bottompanel
    width: Screen.width
    height: Screen.width > Screen.height ? 64 : 216
    flags: Qt.FramelessWindowHint
    visible: true
    color: Theme.background

    MediaArea {
    }

    Timer {
        id:informationTimer
        interval: 3000
        running: false
        repeat: true
        onTriggered: {
            bottomInformation.visible = false
        }
    }

    Item {
        id: bottomInformation
        width: parent.width
        height: parent.height
        anchors.bottom: parent.bottom
        visible: false
        Text {
            id: bottomText
            anchors.centerIn: parent
            font.family: 'Space Mono'
            font.pixelSize: 18
            font.letterSpacing: 5
            horizontalAlignment: Text.AlignHCenter
            color: "white"
            text: ""
            z:1
        }
    }

    Connections {
        target: homescreenHandler
        onShowInformation: {
            bottomText.text = info
            bottomInformation.visible = true
            informationTimer.restart()
        }
    }
}
