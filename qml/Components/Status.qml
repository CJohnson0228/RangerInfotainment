import QtQuick
import RangerUI

Item {
    id: statusRoot
    width: 110
    height: 40

    Text {
        id: timeText
        anchors.centerIn: parent
        width: 100
        horizontalAlignment: Text.AlignHCenter
        font: Theme.fontRoboto
        text: "status"
        color: Theme.foreground

        Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
    }
}