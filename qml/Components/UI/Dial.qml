import QtQuick
import QtQuick.Shapes
import RangerUI

Item {
    id: dial
    width: 200
    height: 200

    // Configurations
    property real minValue: 60
    property real maxValue: 90
    property real value: 70
    property real startAngle: 135
    property real endAngle: 405
    property real sweepAngle: endAngle - startAngle

    property string unit: "F"
    property string label: ""
    property int decimals: 0

    // Appearance
    property real arcWidth: 12
    property color arcBackgroundColor: Theme.darkMuted
    property color dialBackgroundColor: Theme.darkBackground
    property color arcStartColor: "#4488ff"
    property color arcEndColor: Theme.error
    property color needleColor: Theme.foreground
    property color textColor: Theme.darkForeground
    property color labelColor: Theme.darkPrimary

    // Internal
    readonly property real centerX: width / 2
    readonly property real centerY: height / 2
    readonly property real radius: Math.min(width, height) / 2 - arcWidth
    readonly property real valueAngle: startAngle + (value - minValue) / (maxValue - minValue) * sweepAngle

    // Anti-Aliasing
    layer.enabled: true
    layer.samples: 4

    // Background Arc Track
    Shape {
        anchors.fill: parent

        ShapePath {
            fillGradient: RadialGradient {
                centerX: dial.centerX
                centerY: dial.centerY
                focalX: centerX
                focalY: centerY
                centerRadius: dial.radius
                GradientStop {
                    position: 0.0
                    color: dialBackgroundColor
                    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
                }
                GradientStop {
                    position: 0.7
                    color: dialBackgroundColor
                    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
                }
                GradientStop {
                    position: 1.0
                    color: Theme.darkPrimary
                    Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
                }
            }
            strokeColor: dial.arcBackgroundColor
            strokeWidth: dial.arcWidth
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: dial.centerX
                centerY: dial.centerY
                radiusX: dial.radius
                radiusY: dial.radius
                startAngle: dial.startAngle
                sweepAngle: dial.sweepAngle
            }

            Behavior on strokeColor {
                ColorAnimation { duration: Theme.toggleTimer }
            }
        }
    }

    // Active Value Arc
    Shape {
        anchors.fill: parent

        ShapePath {
            fillColor: "transparent"
            strokeColor: dial.arcEndColor
            strokeWidth: dial.arcWidth
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: dial.centerX
                centerY: dial.centerY
                radiusX: dial.radius
                radiusY: dial.radius
                startAngle: dial.startAngle
                sweepAngle: (dial.value - dial.minValue) / (dial.maxValue - dial.minValue) * dial.sweepAngle
            }

            Behavior on strokeColor { ColorAnimation { duration: 300 }}
        }
    }

    // Ticks marks
    Repeater {
        model: 13

        Rectangle {
            property real tickAngle: dial.startAngle + index * (dial.sweepAngle /12 )
            property real tickRad: tickAngle * Math.PI / 180
            property real isMajor: index % 3 === 0

            x: dial.centerX + Math.cos(tickRad) * (dial.radius - dial.arcWidth / 2 - 6) - width / 2
            y: dial.centerY + Math.sin(tickRad) * (dial.radius - dial.arcWidth / 2 - 6) - height / 2
            width: 2
            height: isMajor ? 10 : 6
            radius: 1
            color: isMajor ? dial.textColor : Theme.textMuted
            rotation: tickAngle + 90
            antialiasing: true

            Behavior on color {
                ColorAnimation { duration: Theme.toggleTimer }
            }
        }
    }

    // Needle Indicator Dot
    // replace this section with something better
    // Rectangle {
    //     id: needle
    //     width: dial.arcWidth + 8
    //     height: dial.arcWidth + 8
    //     radius: width / 2
    //     color: dial.needleColor
    //     x: dial.centerX + Math.cos(dial.valueAngle + Math.PI / 180) * dial.radius - width / 2
    //     y: dial.centerY + Math.sin(dial.valueAngle + Math.PI / 180) * dial.radius - height / 2
    //
    //     Behavior on x { NumberAnimation { duration: 200; easing.type: Easing.OutCubic }}
    //     Behavior on y { NumberAnimation { duration: 200; easing.type: Easing.OutCubic }}
    // }

    // Center Value Display
    Text {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -10
        text: dial.value.toFixed(dial.decimals) + dial.unit
        font.family: Theme.fontOrbitron
        font.pixelSize: dial.width * 0.18
        color: dial.textColor

        Behavior on color { ColorAnimation { duration: Theme.toggleTimer }}
    }

    // Label below value
    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: dial.width * 0.1
        width: dial.width * 0.54
        height: 30
        radius: 10
        color: dial.dialBackgroundColor

        Text {
            anchors.centerIn: parent
            text: dial.label
            font.family: Theme.fontRoboto
            font.pixelSize: dial.width * 0.08
            color: dial.labelColor
            visible: dial.label !== ""

            Behavior on color {ColorAnimation { duration: Theme.toggleTimer }}
        }

        Behavior on color {ColorAnimation { duration: Theme.toggleTimer }}
    }

    // Touch Interaction
    MouseArea {
        id: dragArea
        anchors.fill: parent

        function angleFromPoint(px, py) {
            var dx = px - dial.centerX
            var dy = py - dial.centerY
            var angle = Math.atan2(dy, dx) * 180 / Math.PI
            if (angle < 0) angle += 360
            return angle
        }

        function angleToValue(angle) {
            // Normalize angle relative to startAngle
            var relative = angle - dial.startAngle
            if (relative < 0) relative += 360
            if (relative > dial.sweepAngle) {
                var distToStart = relative
                var distToEnd = 360 - relative + dial.sweepAngle
                return distToStart < distToEnd ? dial.minValue : dial.maxValue
            }
            return dial.minValue + (relative / dial.sweepAngle) * (dial.maxValue - dial. minValue)
        }

        onPressed: function(mouse) {
            dial.value = angleToValue(angleFromPoint(mouse.x, mouse.y))
        }

        onPositionChanged: function(mouse) {
            if (pressed) {
                dial.value = angleToValue(angleFromPoint(mouse.x, mouse.y))
            }
        }
    }
}
