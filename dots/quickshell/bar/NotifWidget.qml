pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

import "../services"

/**
 * Ikon notifikasi + badge unread count
 */
Item {
    id: root
    implicitWidth: 30
    implicitHeight: 30

    // Bell icon + badge
    Rectangle {
        anchors.centerIn: parent
        width: 28
        height: 28
        radius: 6
        color: mouseArea.containsMouse
            ? Qt.rgba(1, 1, 1, 0.10)
            : "transparent"
        Behavior on color { ColorAnimation { duration: 100 } }

        Text {
            anchors.centerIn: parent
            text: "🔔"
            font.pixelSize: 14
            color: Notifications.unreadCount > 0
                ? Qt.rgba(1, 0.85, 0.3, 0.95)
                : Qt.rgba(1, 1, 1, 0.65)
        }

        // Badge merah unread
        Rectangle {
            visible: Notifications.unreadCount > 0
            anchors {
                right: parent.right
                top: parent.top
                rightMargin: 1
                topMargin: 1
            }
            width: badgeText.implicitWidth + 4
            height: 14
            radius: 7
            color: "#E53935"

            Text {
                id: badgeText
                anchors.centerIn: parent
                text: Notifications.unreadCount > 9 ? "9+" : String(Notifications.unreadCount)
                color: "white"
                font.pixelSize: 8
                font.weight: Font.Bold
            }
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: {
            GlobalStates.notifCenterOpen = !GlobalStates.notifCenterOpen
            if (GlobalStates.notifCenterOpen) Notifications.markAllRead()
        }
    }
}
