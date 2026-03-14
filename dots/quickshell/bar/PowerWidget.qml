pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

import "../services"

/**
 * Tombol power — klik untuk popup menu session
 * (shutdown, reboot, logout, lock, suspend)
 */
Item {
    id: root
    implicitWidth: 30
    implicitHeight: 30

    property bool menuOpen: false

    Rectangle {
        anchors.centerIn: parent
        width: 28
        height: 28
        radius: 6
        color: root.menuOpen
            ? Qt.rgba(0.87, 0.26, 0.26, 0.20)
            : powerMouse.containsMouse
                ? Qt.rgba(1, 1, 1, 0.10)
                : "transparent"
        Behavior on color { ColorAnimation { duration: 100 } }

        Text {
            anchors.centerIn: parent
            text: "⏻"
            font.pixelSize: 15
            color: root.menuOpen
                ? Qt.rgba(1, 0.4, 0.4, 0.95)
                : Qt.rgba(1, 1, 1, 0.80)
        }
    }

    MouseArea {
        id: powerMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.menuOpen = !root.menuOpen
    }

    // ── POPUP SESSION MENU ────────────────────────────────────────────
    Rectangle {
        id: sessionMenu
        visible: root.menuOpen
        anchors {
            right: parent.right
            top: parent.bottom
            topMargin: 6
        }

        width: 160
        height: menuCol.implicitHeight + 16
        radius: 10
        color: Qt.rgba(0.08, 0.08, 0.12, 0.97)
        border.color: Qt.rgba(1, 1, 1, 0.12)
        border.width: 1
        z: 300

        Column {
            id: menuCol
            anchors {
                fill: parent
                margins: 8
            }
            spacing: 2

            SessionMenuItem {
                icon: "🔒"
                label: "Kunci"
                onActivated: {
                    root.menuOpen = false
                    Quickshell.execDetached(["loginctl", "lock-session"])
                }
            }
            SessionMenuItem {
                icon: "😴"
                label: "Sleep"
                onActivated: {
                    root.menuOpen = false
                    Quickshell.execDetached(["bash", "-c", "systemctl suspend || loginctl suspend"])
                }
            }
            SessionMenuItem {
                icon: "🚪"
                label: "Logout"
                onActivated: {
                    root.menuOpen = false
                    Quickshell.execDetached(["bash", "-c", "hyprctl dispatch exit"])
                }
            }

            // Divider
            Rectangle {
                width: parent.width
                height: 1
                color: Qt.rgba(1, 1, 1, 0.10)
            }

            SessionMenuItem {
                icon: "🔄"
                label: "Reboot"
                onActivated: {
                    root.menuOpen = false
                    Quickshell.execDetached(["bash", "-c", "reboot || loginctl reboot"])
                }
            }
            SessionMenuItem {
                icon: "⏻"
                label: "Shutdown"
                isDestructive: true
                onActivated: {
                    root.menuOpen = false
                    Quickshell.execDetached(["bash", "-c", "systemctl poweroff || loginctl poweroff"])
                }
            }
        }
    }
}
