pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland

import "../services"

/**
 * Workspace widget — tampilkan workspace sebagai huruf.
 * Huruf workspace bisa dikustomisasi via 'workspaceLabels'.
 * Workspace aktif di-highlight.
 */
Item {
    id: root

    // Huruf-huruf untuk workspace 1-10
    property var workspaceLabels: ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J"]
    property int totalWorkspaces: 10

    // Monitor yg menampilkan widget ini
    readonly property HyprlandMonitor monitor: Hyprland.monitorFor(root.QsWindow.window?.screen)
    readonly property int activeWsId: monitor?.activeWorkspace?.id ?? 1

    // Daftar workspace yang ada (occupied)
    property var occupiedIds: []

    function updateOccupied() {
        occupiedIds = Hyprland.workspaces.values.map(ws => ws.id)
    }

    Component.onCompleted: updateOccupied()

    Connections {
        target: Hyprland.workspaces
        function onValuesChanged() { root.updateOccupied() }
    }
    Connections {
        target: Hyprland
        function onFocusedWorkspaceChanged() { root.updateOccupied() }
    }

    implicitWidth: wsCol.implicitWidth
    implicitHeight: wsCol.implicitHeight

    ColumnLayout {
        id: wsCol
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 2

        Repeater {
            model: root.totalWorkspaces

            delegate: Item {
                id: wsBtnWrapper
                required property int index
                readonly property int wsId: index + 1
                readonly property bool isActive: root.activeWsId === wsId
                readonly property bool isOccupied: root.occupiedIds.includes(wsId)
                readonly property string label: root.workspaceLabels[index] ?? String(wsId)

                implicitWidth: wsBtnBg.implicitWidth
                implicitHeight: wsBtnBg.implicitHeight

                // Background bulat untuk ws aktif
                Rectangle {
                    id: wsBtnBg
                    implicitWidth: 26
                    implicitHeight: 26
                    radius: 13

                    // Aktif: warna aksen; occupied: outline; lainnya: transparan
                    color: wsBtnWrapper.isActive
                        ? Qt.rgba(0.54, 0.38, 0.84, 0.90)   // ungu aksen
                        : wsBtnWrapper.isOccupied
                            ? Qt.rgba(1, 1, 1, 0.10)
                            : "transparent"

                    border.color: wsBtnWrapper.isOccupied && !wsBtnWrapper.isActive
                        ? Qt.rgba(1, 1, 1, 0.22)
                        : "transparent"
                    border.width: 1

                    Behavior on color {
                        ColorAnimation { duration: 120 }
                    }

                    Text {
                        anchors.centerIn: parent
                        text: wsBtnWrapper.label
                        color: wsBtnWrapper.isActive ? "white" : Qt.rgba(1, 1, 1, 0.65)
                        font.pixelSize: 11
                        font.weight: wsBtnWrapper.isActive ? Font.Bold : Font.Medium
                        font.family: "monospace"

                        Behavior on color {
                            ColorAnimation { duration: 120 }
                        }
                    }
                }

                // Klik → pindah workspace
                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Hyprland.dispatch(`workspace ${wsBtnWrapper.wsId}`)
                }
            }
        }
    }
}
