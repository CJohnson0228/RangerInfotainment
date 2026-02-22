import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

ApplicationWindow {
    id: window
    width: 1080
    height: 1920
    visible: true
    title: "Ranger Infotainment"
    color: "#000000"

    AmbientBackground {
        id: ambientBackground
        Component.onCompleted: Theme.backgroundItem = ambientBackground
    }

    MouseArea {
        anchors.fill: parent
        onClicked: Theme.isDarkMode = !Theme.isDarkMode
    }

    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}

    ColumnLayout{
        anchors.fill: parent
        spacing: 0

        TopBar {}

        // Spacer
        Item {
            Layout.fillHeight: true
        }

        Weather {}

        Climate {}

        Controls {}
    }
}