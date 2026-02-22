import QtQuick
import QtQuick.Effects
import RangerUI

Item {
    id: root
    property alias source: img.source
    property real size: 24
    property color color: Theme.foreground

    width: size
    height: size

    Image {
        id: img
        anchors.fill: parent
        sourceSize.width: root.size
        sourceSize.height: root.size
        visible: false
        layer.enabled: true
    }

    MultiEffect {
        anchors.fill: img
        source: img
        colorization: 1.0
        colorizationColor: root.color

        Behavior on colorizationColor {
            ColorAnimation { duration: Theme.toggleTimer }
        }
    }
}