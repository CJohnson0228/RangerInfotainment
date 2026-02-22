import QtQuick
import RangerUI

Item {
    anchors.fill: parent

    Text {
        anchors.centerIn: parent
        text: "Day / Thunderstorms"
        font.family: Theme.fontRoboto
        font.pixelSize: 14
        color: Theme.foreground

        Behavior on color {
            ColorAnimation { duration: Theme.toggleTimer }
        }
    }
}
