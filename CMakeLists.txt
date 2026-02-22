cmake_minimum_required(VERSION 4.1)
project(Ranger VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 COMPONENTS
        Quick
        Quick3D
        QuickControls2
        Network
        Sql
        Svg
        REQUIRED
)

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(Ranger
        src/main.cpp
)

set_source_files_properties(qml/theme/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(Ranger
        URI RangerUI
        VERSION 1.0
        SOURCES
        src/WeatherService.h
        src/WeatherService.cpp
        QML_FILES
        qml/Main.qml
        qml/Components/TopBar.qml
        qml/Components/Controls.qml
        qml/Components/ControlButton.qml
        qml/Components/Clock.qml
        qml/Components/OutsideTemp.qml
        qml/Components/RangerLogo.qml
        qml/Components/Status.qml
        qml/Components/Climate.qml
        qml/Components/Weather.qml
        qml/Components/AmbientBackground.qml
        qml/Components/UI/Glass.qml
        qml/Components/UI/Dial.qml
        qml/Components/UI/ThemedIcon.qml
        qml/Components/WeatherScenes/day/Clear.qml
        qml/Components/WeatherScenes/day/Cloudy.qml
        qml/Components/WeatherScenes/day/Drizzle.qml
        qml/Components/WeatherScenes/day/Fog.qml
        qml/Components/WeatherScenes/day/Rain.qml
        qml/Components/WeatherScenes/day/Showers.qml
        qml/Components/WeatherScenes/day/Snow.qml
        qml/Components/WeatherScenes/day/SnowShowers.qml
        qml/Components/WeatherScenes/day/Thunderstorm.qml
        qml/Components/WeatherScenes/night/Clear.qml
        qml/Components/WeatherScenes/night/Cloudy.qml
        qml/Components/WeatherScenes/night/Drizzle.qml
        qml/Components/WeatherScenes/night/Fog.qml
        qml/Components/WeatherScenes/night/Rain.qml
        qml/Components/WeatherScenes/night/Showers.qml
        qml/Components/WeatherScenes/night/Snow.qml
        qml/Components/WeatherScenes/night/SnowShowers.qml
        qml/Components/WeatherScenes/night/Thunderstorm.qml
        qml/theme/Theme.qml
        RESOURCES
        resources/fonts/Orbitron.ttf
        resources/fonts/RobotoCondensed.ttf
        resources/images/bg_dark.jpg
        resources/images/bg_light.jpg
        resources/icons/system/sun.svg
)

set_target_properties(Ranger PROPERTIES
        MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
        MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
        MACOSX_BUNDLE TRUE
        WIN32_EXECUTABLE TRUE
)

target_link_libraries(Ranger
        PRIVATE
        Qt6::Quick
        Qt6::Quick3D
        Qt6::QuickControls2
        Qt6::Network
        Qt6::Sql
        Qt6::Svg
)

target_include_directories(Ranger PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src)

include(GNUInstallDirs)
install(TARGETS Ranger
        BUNDLE DESTINATION .
        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)