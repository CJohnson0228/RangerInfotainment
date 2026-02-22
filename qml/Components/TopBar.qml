import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

Glass {
    Layout.fillWidth: true
    Layout.preferredHeight: 50
    cornerRadius: 0
    borderStyle: "bottom"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10

        Clock{}
        Item { Layout.fillWidth: true }
        Status {}
    }
    RangerLogo {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
    }
}