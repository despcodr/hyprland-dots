pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray

import "../services"

/**
 * System Tray — menampilkan ikon dari aplikasi yang berjalan di background.
 * Klik kiri: activate, klik kanan: menu konteks.
 */
Item {
    id: root
    implicitWidth: trayRow.implicitWidth
    implicitHeight: trayRow.implicitHeight

    ColumnLayout {
        id: trayRow
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 6

        Repeater {
            model: SystemTray.items

            delegate: TrayItem {
                required property SystemTrayItem modelData
                trayItem: modelData
            }
        }
    }
}
