import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import SensorLedEmulator

Page {
    id: page

    function formatClock(ms) {
        var totalSeconds = Math.floor(ms / 1000)
        var minutes = Math.floor(totalSeconds / 60)
        var seconds = totalSeconds % 60
        var millis = ms % 1000
        return (minutes < 10 ? "0" : "") + minutes + ":" +
               (seconds < 10 ? "0" : "") + seconds + "." +
               (millis < 100 ? (millis < 10 ? "00" : "0") : "") + millis
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 20

        Button {
            id: startButton
            Layout.alignment: Qt.AlignHCenter
            text: SensorController.running ? qsTr("Остановить") : qsTr("Старт")
            onClicked: SensorController.running ? SensorController.stop() : SensorController.start()
        }

        Frame {
            Layout.fillWidth: true
            ColumnLayout {
                anchors.fill: parent
                spacing: 6

                Label {
                    text: qsTr("Данные с датчика")
                    font.bold: true
                }
                Label {
                    text: SensorController.running
                          ? qsTr("Температура: %1 °C").arg(SensorController.temperature.toFixed(1))
                          : qsTr("Ожидание запуска…")
                    font.pixelSize: 20
                }
                Label {
                    text: qsTr("Отсчётов: %1").arg(SensorController.sampleCount)
                    color: "#666"
                }
            }
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 24

            LedIndicator {
                on: SensorController.ledOn
            }

            ColumnLayout {
                spacing: 8

                Label {
                    text: SensorController.ledOn ? qsTr("СВЕТОДИОД: ВКЛ") : qsTr("СВЕТОДИОД: ВЫКЛ")
                    font.bold: true
                    color: SensorController.ledOn ? "#c62828" : "#666"
                }
                Label {
                    text: qsTr("Время работы: %1").arg(page.formatClock(SensorController.ledElapsedMs))
                    font.family: "Consolas"
                }
            }
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 16

            Button {
                text: qsTr("LED ON")
                highlighted: SensorController.ledOn
                onClicked: SensorController.setLedOn(true)
            }
            Button {
                text: qsTr("LED OFF")
                highlighted: !SensorController.ledOn
                onClicked: SensorController.setLedOn(false)
            }
        }

        Item { Layout.fillHeight: true }

        Label {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("JSON-пакет отправляется в консоль каждые 5 секунд")
            color: "#888"
            font.pixelSize: 12
        }
    }
}
