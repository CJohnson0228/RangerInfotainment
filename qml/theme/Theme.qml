pragma Singleton
import QtQuick

Item {
    property bool isDarkMode: sensorDarkMode
    onIsDarkModeChanged: applyTheme()
    Component.onCompleted: applyTheme()

    // UI Background
    property Item backgroundItem: null

    // Resource Paths
    readonly property string resourcePath: "qrc:/qt/qml/RangerUI/resources/"
    readonly property string iconPath: resourcePath + "icons/"
    readonly property string fontPath: resourcePath + "fonts/"
    readonly property string imagePath: resourcePath + "images/"

    // Theme Toggle Function
    function applyTheme() {
        background = isDarkMode ? darkBackground : lightBackground
        foreground = isDarkMode ? darkForeground : lightForeground
        card = isDarkMode ? darkCard : lightCard
        textCard = isDarkMode ? darkTextCard : lightTextCard
        paper = isDarkMode ? darkPaper : lightPaper
        textPaper = isDarkMode ? darkTextPaper : lightTextPaper
        muted = isDarkMode ? darkMuted : lightMuted
        textMuted = isDarkMode ? darkTextMuted : lightTextMuted
        border = isDarkMode ? darkBorder : lightBorder
        input = isDarkMode ? darkInput : lightInput
        ring = isDarkMode ? darkRing : lightRing
        primary = isDarkMode ? darkPrimary : lightPrimary
        accent = isDarkMode ? darkAccent : lightAccent
        error = isDarkMode ? darkError : lightError
        console.log("Theme applied, dark mode: " + isDarkMode + ", bg: " + background)
    }
    readonly property real toggleTimer: 1500

    // Dark Base Colors
    readonly property color darkBackground: "#000000"
    readonly property color darkForeground: "#fdfdfd"
    readonly property color darkCard: "#232323"
    readonly property color darkTextCard: "#999999"
    readonly property color darkPaper: "#030303"
    readonly property color darkTextPaper: "#aaaaaa"
    readonly property color darkMuted: "#343434"
    readonly property color darkTextMuted: "#898989"
    readonly property color darkBorder: "#333333"
    readonly property color darkInput: "#111111"
    readonly property color darkRing: "#555555"

    // Light Base Colors
    readonly property color lightBackground: "#ffffff"
    readonly property color lightForeground: "#030303"
    readonly property color lightCard: "#dcdcdc"
    readonly property color lightTextCard: "#111111"
    readonly property color lightPaper: "#ededed"
    readonly property color lightTextPaper: "#666666"
    readonly property color lightMuted: "#cbcbcb"
    readonly property color lightTextMuted: "#878787"
    readonly property color lightBorder: "#cccccc"
    readonly property color lightInput: "#eeeeee"
    readonly property color lightRing: "#aaaaaa"

    // Primary
    readonly property color darkPrimary: "#ff9d11"
    readonly property color lightPrimary: "#ffbf66"

    // Accent
    readonly property color darkAccent: "#ffd911"
    readonly property color lightAccent: "#ffe975"

    // Error
    readonly property color darkError: "#ff2612"
    readonly property color lightError: "#f54d3d"

    // Dynamic Properties
    property color background: darkBackground
    property color foreground: darkForeground
    property color card: darkCard
    property color textCard: darkTextCard
    property color paper: darkPaper
    property color textPaper: darkTextPaper
    property color muted: darkMuted
    property color textMuted: darkTextMuted
    property color border: darkBorder
    property color input: darkInput
    property color ring: darkRing
    property color primary: darkPrimary
    property color accent: darkAccent
    property color error: darkError

    // Fonts
    FontLoader {
        id: roboto
        source: fontPath + "RobotoCondensed.ttf"
    }
    FontLoader {
        id: orbitron
        source: fontPath + "Orbitron.ttf"
    }

    readonly property string fontRoboto: roboto.name
    readonly property string fontOrbitron: orbitron.name
}
