import QtQuick
import RangerUI

Item {
    width: 60
    height: 40

    Text {
        id: timeText
        anchors.centerIn: parent
        width: 40
        text: "18" + "\u00b0" + "C"
        color: Theme.foreground
    }
}