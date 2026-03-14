pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import "../services"

/**
 * Widget jam dan tanggal
 */
Item {
    id: root
    implicitWidth: clockCol.implicitWidth + 16
    implicitHeight: clockCol.implicitHeight

    Column {
        id: clockCol
        anchors.verticalCenter: parent.verticalCenter
        spacing: -1

        Text {
            id: timeText
            text: DateTime.time
            color: "white"
            font.pixelSize: 15
            font.weight: 600
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            id: dateText
            text: DateTime.shortDate
            color: Qt.rgba(1, 1, 1, 0.55)
            font.pixelSize: 10
            font.weight: 500
            horizontalAlignment: Text.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

    // Tooltip tanggal lengkap
    MouseArea {
        id: clockMouse
        anchors.fill: parent
        hoverEnabled: true

        Rectangle {
            visible: clockMouse.containsMouse
            anchors {
                horizontalCenter: parent.horizontalCenter
                top: parent.bottom
                topMargin: 4
            }
            color: Qt.rgba(0.08, 0.08, 0.10, 0.95)
            border.color: Qt.rgba(1, 1, 1, 0.10)
            border.width: 1
            radius: 6
            width: tooltipText.implicitWidth + 16
            height: tooltipText.implicitHeight + 10
            z: 100

            Text {
                id: tooltipText
                anchors.centerIn: parent
                text: DateTime.longDate
                color: Qt.rgba(1, 1, 1, 0.90)
                font.pixelSize: 11
            }
        }
    }
}
