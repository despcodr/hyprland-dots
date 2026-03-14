pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.Notifications

import "../services"

/**
 * Popup notifikasi — muncul di pojok kanan atas layar terfokus.
 * Setiap notifikasi baru muncul sebagai kartu dengan animasi masuk/keluar.
 */
Scope {
    id: notifScope

    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            id: notifWindow
            required property ShellScreen modelData

            screen: modelData
            color: "transparent"
            visible: notifListView.count > 0

            WlrLayershell.namespace: "despcodr:notifications"
            WlrLayershell.layer: WlrLayer.Overlay
            exclusiveZone: 0

            anchors {
                top: true
                right: true
                bottom: true
            }

            // Ukuran popup
            implicitWidth: 360

            mask: Region {
                item: notifListView.contentItem
            }

            ListView {
                id: notifListView
                anchors {
                    top: parent.top
                    bottom: parent.bottom
                    right: parent.right
                }
                width: 360

                // Ambil popup list dari service Notifications
                model: Notifications.popupList
                spacing: 6

                topMargin: 52   // di bawah bar
                rightMargin: 8

                // Animasi add/remove
                add: Transition {
                    NumberAnimation { property: "opacity"; from: 0; to: 1; duration: 200 }
                    NumberAnimation { property: "x"; from: 30; to: 0; duration: 200 }
                }
                remove: Transition {
                    NumberAnimation { property: "opacity"; from: 1; to: 0; duration: 160 }
                    NumberAnimation { property: "x"; from: 0; to: 30; duration: 160 }
                }
                displaced: Transition {
                    NumberAnimation { properties: "y"; duration: 160; easing.type: Easing.OutCubic }
                }

                delegate: NotifCard {
                    required property var modelData
                    notif: modelData
                    width: 352
                }
            }
        }
    }
}
