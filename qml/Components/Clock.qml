import QtQuick
import RangerUI

Item {
    id: clockRoot
    property string currentTime: "00:00:00"
    width: 100
    height: 40

    Timer {
        interval: 500
        running: true
        repeat: true
        triggeredOnStart: true

        onTriggered: {
            var date = new Date();
            clockRoot.currentTime = date.toLocaleTimeString(Qt.locale(), "h:mm ap")
        }
    }

    Text {
        id: timeText
        anchors.centerIn: parent
        width: 100
        horizontalAlignment: Text.AlignHCenter
        font: Theme.fontRoboto
        text: clockRoot.currentTime
        color: Theme.foreground

        Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
    }
}