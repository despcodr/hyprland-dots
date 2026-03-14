pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire

import "../services"

/**
 * Widget Volume — scroll untuk naik/turun, klik untuk mute
 */
Item {
    id: root
    implicitWidth: volRow.implicitWidth + 12
    implicitHeight: volRow.implicitHeight

    // Popup volume (slider) state
    property bool popupVisible: false

    RowLayout {
        id: volRow
        anchors.verticalCenter: parent.verticalCenter
        spacing: 4

        // Icon volume
        Text {
            id: volIcon
            text: {
                if (Audio.muted || Audio.volume < 0.01) return "🔇"
                if (Audio.volume < 0.33) return "🔈"
                if (Audio.volume < 0.66) return "🔉"
                return "🔊"
            }
            color: Audio.muted ? Qt.rgba(1, 0.4, 0.4, 0.9) : Qt.rgba(1, 1, 1, 0.85)
            font.pixelSize: 14
        }

        // Persentase volume
        Text {
            id: volPct
            text: Math.round(Audio.volume * 100) + "%"
            color: Audio.muted ? Qt.rgba(1, 0.4, 0.4, 0.9) : Qt.rgba(1, 1, 1, 0.80)
            font.pixelSize: 11
            font.weight: Font.Medium
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor

        onClicked: (event) => {
            if (event.button === Qt.LeftButton) {
                root.popupVisible = !root.popupVisible
            } else if (event.button === Qt.RightButton) {
                Audio.toggleMute()
            }
        }

        onWheel: (event) => {
            if (event.angleDelta.y > 0) {
                Audio.incrementVolume()
            } else {
                Audio.decrementVolume()
            }
        }

        // Highlight saat hover
        Rectangle {
            anchors.fill: parent
            anchors.margins: -4
            radius: 6
            color: parent.containsMouse ? Qt.rgba(1, 1, 1, 0.07) : "transparent"
            Behavior on color { ColorAnimation { duration: 100 } }
        }
    }

    // ── POPUP SLIDER VOLUME ──────────────────────────────────────────
    Rectangle {
        id: volumePopup
        visible: root.popupVisible
        anchors {
            right: parent.right
            top: parent.bottom
            topMargin: 6
        }
        width: 180
        height: 52
        radius: 10
        color: Qt.rgba(0.08, 0.08, 0.12, 0.96)
        border.color: Qt.rgba(1, 1, 1, 0.10)
        border.width: 1
        z: 200

        // Tutup saat klik di luar
        MouseArea {
            id: popupCloseArea
            parent: root.QsWindow?.window?.contentItem ?? root
            anchors.fill: parent
            enabled: root.popupVisible
            z: 199
            onClicked: root.popupVisible = false
        }

        Row {
            anchors {
                fill: parent
                margins: 12
            }
            spacing: 8

            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: "🔊"
                font.pixelSize: 14
                color: Qt.rgba(1, 1, 1, 0.7)
            }

            // Slider volume sederhana
            Rectangle {
                id: sliderTrack
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width - 32
                height: 4
                radius: 2
                color: Qt.rgba(1, 1, 1, 0.18)

                Rectangle {
                    id: sliderFill
                    width: parent.width * Audio.volume
                    height: parent.height
                    radius: parent.radius
                    color: Qt.rgba(0.54, 0.38, 0.84, 0.90)

                    Behavior on width { NumberAnimation { duration: 80 } }
                }

                // Handle
                Rectangle {
                    x: sliderFill.width - width / 2
                    anchors.verticalCenter: parent.verticalCenter
                    width: 12
                    height: 12
                    radius: 6
                    color: "white"
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: (event) => {
                        Audio.setVolume(event.x / sliderTrack.width)
                    }
                    onPositionChanged: (event) => {
                        if (pressed) Audio.setVolume(event.x / sliderTrack.width)
                    }
                }
            }
        }
    }
}
