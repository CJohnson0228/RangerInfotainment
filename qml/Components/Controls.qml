import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

Rectangle {
    Layout.preferredHeight: 60
    Layout.fillWidth: true
    color: "transparent"

    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}

    RowLayout {
        anchors.fill: parent

        Item { Layout.fillWidth: true }

        ControlButton {
            label: "button"
        }
        ControlButton {
            label: "button"
        }
        ControlButton {
            label: "button"
        }

        Item { Layout.fillWidth: true }
    }
}