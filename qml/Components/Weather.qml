import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import RangerUI

Glass {
    Layout.fillWidth: true
    Layout.preferredHeight: 300
    Layout.leftMargin: 20
    Layout.rightMargin: 20
    Layout.bottomMargin: 10

    RowLayout {
        anchors.fill: parent
        anchors.margins: 15

        // Weather Scene
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: Theme.background
            radius: 6

            Loader {
                id: weatherScene
                anchors.fill: parent
                source: WeatherService.iconName !== "" ? "WeatherScenes/" + WeatherService.iconName : ""
            }

            Behavior on color {
                ColorAnimation { duration: Theme.toggleTimer }
            }
        }

        // Temperature Data
        ColumnLayout {
            Layout.preferredWidth: 200

            Text {
                text: WeatherService.temperature.toFixed(0) + "°F"
            }

            Text {
                text: WeatherService.description
            }

            Text {
                text: WeatherService.humidity
            }
        }
        // Wind Data
        ColumnLayout {
            Layout.preferredWidth: 200

            Text {
                text: WeatherService.windSpeed
            }

            Text {
                text: WeatherService.windDirection
            }

            Text {
                text: WeatherService.weatherCode
            }
        }
    }
}