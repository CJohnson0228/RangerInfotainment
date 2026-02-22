import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

Glass {
    Layout.fillWidth: true
    Layout.preferredHeight: 300
    Layout.leftMargin: 20
    Layout.rightMargin: 20

    // TopBar Background
    RowLayout {
        anchors.fill: parent
        anchors.margins: 15

        // Fan Speed
        Dial {
            Layout.preferredWidth: 200
            Layout.preferredHeight: 200
            Layout.alignment: Qt.AlignCenter
            Layout.topMargin: 45
            minValue: 0
            maxValue: 4
            value: 2
            decimals: 0
            unit: ""
            label: "FAN"
            arcStartColor: Theme.muted
            arcEndColor: Theme.primary
        }

        // Temperature
        Dial {
            Layout.preferredWidth: 240
            Layout.preferredHeight: 240
            Layout.alignment: Qt.AlignCenter
            Layout.topMargin: 20
            minValue: 60
            maxValue: 90
            value: 72
            unit: "°F"
            label: "TEMP"
            arcEndColor: value >= 75 ? "#ff4444" : "#4488ff"
        }

        // Placeholder for airflow direction
        Dial {
            Layout.preferredWidth: 200
            Layout.preferredHeight: 200
            Layout.alignment: Qt.AlignCenter
            Layout.topMargin: 45
            minValue: 0
            maxValue: 4
            value: 2
            decimals: 0
            unit: ""
            label: "AIRFLOW"
            arcStartColor: Theme.muted
            arcEndColor: Theme.primary
        }
    }
}