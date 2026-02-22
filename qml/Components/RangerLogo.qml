import QtQuick
import QtQuick.Effects
import QtQuick.Shapes
import RangerUI

Item {
    id: root
    width: 300
    height: 70

    property real inset: 30
    property color fillColor: Theme.card

    // Shadow Source
    Shape {
        id: shadowSource
        anchors.fill: parent
        visible: false
        layer.enabled: true

        ShapePath {
            fillColor: "#000000"
            strokeColor: "transparent"
            startX: 0
            startY: 0
            PathLine { x: root.width; y: 0 }
            PathLine { x: root.width - root.inset; y: root.height }
            PathLine { x: root.inset; y: root.height }
            PathLine { x: 0; y: 0 }
        }
    }

    // Shadow Effect
    MultiEffect {
        z: -1
        anchors.fill: parent
        source: shadowSource
        shadowEnabled: true
        shadowColor: "#60000000"
        shadowVerticalOffset: 6
        shadowBlur: 0.8
        autoPaddingEnabled: true
    }

    // Visible Background
    Shape {
        id: trapezoid
        anchors.fill: parent

        ShapePath {
            fillColor: root.fillColor
            strokeColor: Qt.rgba(1, 1, 1, 0.2)
            strokeWidth: 1
            startX: 0; startY: 0
            PathLine { x: root.width; y: 0 }
            PathLine { x: root.width - root.inset; y: root.height }
            PathLine { x: root.inset; y: root.height }
            PathLine { x: 0; y: 0 }
        }
    }

    // Logo Text
    Text {
        id: rangerLogo
        anchors.centerIn: parent
        width: 100
        horizontalAlignment: Text.AlignHCenter
        font.family: Theme.fontOrbitron
        font.pointSize: 20
        text: "Ranger"
        color: Theme.foreground

        Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
    }

    Behavior on fillColor {
        ColorAnimation { duration: Theme.toggleTimer }
    }
}