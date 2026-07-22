cmake_minimum_required(VERSION 3.21)
project(sensor_led_emulator LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Qml Quick QuickControls2)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(sensor_led_emulator
    src/main.cpp
    src/SensorController.h
    src/SensorController.cpp
)

qt_add_qml_module(sensor_led_emulator
    URI SensorLedEmulator
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/MainPage.qml
        qml/SettingsPage.qml
        qml/LedIndicator.qml
)

target_include_directories(sensor_led_emulator PRIVATE src)

target_link_libraries(sensor_led_emulator PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
    Qt6::Quick
    Qt6::QuickControls2
)

set_target_properties(sensor_led_emulator PROPERTIES
    WIN32_EXECUTABLE OFF
)
