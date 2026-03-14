pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications

import "../services"

/**
 * Kartu satu notifikasi
 */
Item {
    id: root
    required property var notif

    implicitHeight: card.implicitHeight + 4
    implicitWidth: card.implicitWidth

    Rectangle {
        id: card
        anchors {
            left: parent.left
            right: parent.right
            top: parent.top
        }

        radius: 12
        color: Qt.rgba(0.08, 0.08, 0.12, 0.95)
        border.color: {
            if (!root.notif) return Qt.rgba(1, 1, 1, 0.10)
            const urgency = root.notif.urgency
            if (urgency === NotificationUrgency.Critical) return Qt.rgba(0.87, 0.26, 0.26, 0.60)
            if (urgency === NotificationUrgency.Normal) return Qt.rgba(1, 1, 1, 0.12)
            return Qt.rgba(1, 1, 1, 0.08)
        }
        border.width: 1

        implicitHeight: cardContent.implicitHeight + 20
        implicitWidth: 352

        // Strip warna kiri berdasarkan urgency
        Rectangle {
            anchors {
                left: parent.left
                top: parent.top
                bottom: parent.bottom
                topMargin: 8
                bottomMargin: 8
                leftMargin: 0
            }
            width: 3
            radius: 2
            color: {
                if (!root.notif) return "transparent"
                const urgency = root.notif.urgency
                if (urgency === NotificationUrgency.Critical) return "#E53935"
                if (urgency === NotificationUrgency.Normal) return Qt.rgba(0.54, 0.38, 0.84, 0.90)
                return Qt.rgba(1, 1, 1, 0.25)
            }
        }

        RowLayout {
            id: cardContent
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                margins: 14
                leftMargin: 18
            }
            spacing: 10

            // App icon
            Rectangle {
                visible: root.notif?.appIcon?.length > 0
                width: 36
                height: 36
                radius: 8
                color: Qt.rgba(1, 1, 1, 0.08)
                Layout.alignment: Qt.AlignTop

                // Fallback emoji atau letter
                Text {
                    anchors.centerIn: parent
                    text: root.notif?.appName?.charAt(0)?.toUpperCase() ?? "?"
                    font.pixelSize: 16
                    font.weight: Font.Bold
                    color: Qt.rgba(0.54, 0.38, 0.84, 0.90)
                }
            }

            Column {
                Layout.fillWidth: true
                spacing: 3

                RowLayout {
                    width: parent.width
                    spacing: 6

                    Text {
                        Layout.fillWidth: true
                        text: root.notif?.summary ?? ""
                        color: "white"
                        font.pixelSize: 13
                        font.weight: Font.SemiBold
                        elide: Text.ElideRight
                    }

                    Text {
                        text: root.notif?.appName ?? ""
                        color: Qt.rgba(1, 1, 1, 0.45)
                        font.pixelSize: 10
                    }
                }

                Text {
                    visible: root.notif?.body?.length > 0
                    width: parent.width
                    text: root.notif?.body ?? ""
                    color: Qt.rgba(1, 1, 1, 0.70)
                    font.pixelSize: 11
                    wrapMode: Text.WordWrap
                    maximumLineCount: 3
                    elide: Text.ElideRight
                }
            }

            // Tombol X (dismiss)
            Rectangle {
                width: 18
                height: 18
                radius: 9
                color: dismissMouse.containsMouse ? Qt.rgba(1, 1, 1, 0.15) : "transparent"
                Layout.alignment: Qt.AlignTop
                Behavior on color { ColorAnimation { duration: 80 } }

                Text {
                    anchors.centerIn: parent
                    text: "×"
                    font.pixelSize: 14
                    color: Qt.rgba(1, 1, 1, 0.50)
                }

                MouseArea {
                    id: dismissMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        // Hapus dari popup list
                        Notifications.popupList = Notifications.popupList.filter(n => n !== root.notif)
                    }
                }
            }
        }
    }
}
