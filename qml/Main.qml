import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal
import QtQuick.Layouts

ApplicationWindow {
    id: window
    width: 480
    height: 640
    visible: true
    title: qsTr("Эмулятор датчика температуры и LED")

    Universal.theme: Universal.Light
    Universal.accent: Universal.Cobalt

    property string currentPage: "main"

    header: ToolBar {
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            spacing: 8

            ToolButton {
                text: qsTr("Главная")
                highlighted: window.currentPage === "main"
                onClicked: {
                    window.currentPage = "main"
                    stackView.replace(mainPage)
                }
            }
            ToolButton {
                text: qsTr("Настройки")
                highlighted: window.currentPage === "settings"
                onClicked: {
                    window.currentPage = "settings"
                    stackView.replace(settingsPage)
                }
            }
            Item { Layout.fillWidth: true }
        }
    }

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: mainPage
    }

    Component {
        id: mainPage
        MainPage {}
    }

    Component {
        id: settingsPage
        SettingsPage {}
    }
}
