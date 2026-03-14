pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

/**
 * Dua bar VERTIKAL di sisi kiri dan kanan layar:
 *
 *  KIRI  (top+left+bottom)    KANAN (top+right+bottom)
 *  ┌───┐                              ┌───┐
 *  │ A │                              │🔊 │
 *  │ B │                              │🔔 │
 *  │ C │                              │⏻  │
 *  │───│                              └───┘
 *  │14 │
 *  │:35│
 *  └───┘
 *
 * Pill vertikal floating, tidak push window.
 */
Scope {
    id: barScope

    // ──────────────────────────────────────────────────
    // BAR VERTIKAL KIRI
    // ──────────────────────────────────────────────────
    Variants {
        model: Quickshell.screens
        delegate: PanelWindow {
            id: leftBar
            required property ShellScreen modelData
            screen: modelData
            color: "transparent"

            WlrLayershell.namespace: "despcodr:bar-left"
            WlrLayershell.layer: WlrLayer.Top
            exclusiveZone: -1

            anchors {
                top: true
                bottom: true
                left: true
            }

            implicitWidth: 52
            // tinggi mengikuti layar (top+bottom anchor)

            margins.left: 8
            margins.top: 8
            margins.bottom: 8

            // Pill vertikal rounded
            Rectangle {
                id: leftPill
                anchors.fill: parent
                radius: width / 2
                color: Qt.rgba(0.07, 0.07, 0.10, 0.88)
                border.color: Qt.rgba(1, 1, 1, 0.08)
                border.width: 1

                LeftIsland {
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                        top: parent.top
                        topMargin: 14
                    }
                }
            }
        }
    }

    // ──────────────────────────────────────────────────
    // BAR VERTIKAL KANAN
    // ──────────────────────────────────────────────────
    Variants {
        model: Quickshell.screens
        delegate: PanelWindow {
            id: rightBar
            required property ShellScreen modelData
            screen: modelData
            color: "transparent"

            WlrLayershell.namespace: "despcodr:bar-right"
            WlrLayershell.layer: WlrLayer.Top
            exclusiveZone: -1

            anchors {
                top: true
                bottom: true
                right: true
            }

            implicitWidth: 52
            margins.right: 8
            margins.top: 8
            margins.bottom: 8

            // Pill vertikal rounded
            Rectangle {
                id: rightPill
                anchors.fill: parent
                radius: width / 2
                color: Qt.rgba(0.07, 0.07, 0.10, 0.88)
                border.color: Qt.rgba(1, 1, 1, 0.08)
                border.width: 1

                RightIsland {
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                        top: parent.top
                        topMargin: 14
                    }
                }
            }
        }
    }
}
