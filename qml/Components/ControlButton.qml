import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

Rectangle {
    id: button
    property string label: ""
    Layout.preferredWidth: 120
    Layout.preferredHeight: 60
    color: "transparent"

    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}

    Text {
        anchors.centerIn: parent
        text: button.label
        color: Theme.foreground

        Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
    }
}