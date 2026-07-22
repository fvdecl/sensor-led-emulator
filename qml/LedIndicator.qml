import QtQuick

Item {
    id: root
    property bool on: false
    width: 96
    height: 96

    Rectangle {
        id: glow
        anchors.centerIn: parent
        width: parent.width
        height: parent.height
        radius: width / 2
        color: "#ff5252"
        opacity: root.on ? 0.35 : 0
        Behavior on opacity { NumberAnimation { duration: 200 } }
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.width * 0.62
        height: parent.height * 0.62
        radius: width / 2
        color: root.on ? "#ff1744" : "#4a1010"
        border.color: "#7a1f1f"
        border.width: 2

        Behavior on color { ColorAnimation { duration: 200 } }

        Rectangle {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.topMargin: parent.height * 0.18
            anchors.leftMargin: parent.width * 0.22
            width: parent.width * 0.22
            height: parent.height * 0.14
            radius: height / 2
            color: "#ffffff"
            opacity: root.on ? 0.55 : 0.15
        }
    }
}
