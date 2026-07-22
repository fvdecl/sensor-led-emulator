import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import SensorLedEmulator

Page {
    id: page

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 20

        Label {
            text: qsTr("Диапазон псевдо-датчика температуры")
            font.bold: true
            font.pixelSize: 16
        }

        GridLayout {
            columns: 2
            columnSpacing: 16
            rowSpacing: 12

            Label { text: qsTr("Минимум, °C:") }
            SpinBox {
                id: minSpin
                from: -50
                to: maxSpin.value - 1
                value: SensorController.minTemp
                editable: true
                onValueChanged: SensorController.minTemp = value
            }

            Label { text: qsTr("Максимум, °C:") }
            SpinBox {
                id: maxSpin
                from: minSpin.value + 1
                to: 200
                value: SensorController.maxTemp
                editable: true
                onValueChanged: SensorController.maxTemp = value
            }

            Label { text: qsTr("Порог включения LED, °C:") }
            SpinBox {
                id: thresholdSpin
                from: -50
                to: 200
                value: SensorController.ledThreshold
                editable: true
                onValueChanged: SensorController.ledThreshold = value
            }
        }

        Label {
            Layout.fillWidth: true
            wrapMode: Text.WordWrap
            color: "#666"
            text: qsTr("Значения применяются к следующему измерению. Датчик генерирует случайную температуру в указанном диапазоне каждые 2 секунды.")
        }

        Item { Layout.fillHeight: true }
    }
}
