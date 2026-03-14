pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

/**
 * Satu ikon tray — klik kiri activate, klik kanan menu
 */
Item {
    id: root
    required property SystemTrayItem trayItem

    implicitWidth: 20
    implicitHeight: 20

    IconImage {
        id: trayIcon
        anchors.fill: parent
        source: root.trayItem.icon
        asynchronous: true
        mipmap: true
    }

    MouseArea {
        id: trayMouse
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: (event) => {
            if (event.button === Qt.LeftButton) {
                root.trayItem.activate()
            } else if (event.button === Qt.RightButton) {
                trayMenu.active = true
            }
        }
    }

    // Tooltip nama aplikasi (manual)
    Rectangle {
        visible: trayMouse.containsMouse
        anchors {
            horizontalCenter: parent.horizontalCenter
            top: parent.bottom
            topMargin: 4
        }
        width: ttText.implicitWidth + 12
        height: ttText.implicitHeight + 8
        radius: 5
        color: Qt.rgba(0.08, 0.08, 0.12, 0.95)
        border.color: Qt.rgba(1, 1, 1, 0.10)
        border.width: 1
        z: 9999

        Text {
            id: ttText
            anchors.centerIn: parent
            text: root.trayItem.tooltipTitle.length > 0
                ? root.trayItem.tooltipTitle
                : root.trayItem.title.length > 0
                    ? root.trayItem.title
                    : root.trayItem.id
            color: Qt.rgba(1, 1, 1, 0.88)
            font.pixelSize: 11
        }
    }

    // Menu konteks tray via QsMenuOpener
    Loader {
        id: trayMenu
        active: false
        sourceComponent: QsMenuOpener {
            id: menuOpener
            menu: root.trayItem.menu
            Component.onCompleted: menuOpener.open()
        }
        onStatusChanged: {
            if (status === Loader.Ready) {
                // Will auto-open via Component.onCompleted
            }
        }
    }
}
