pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts

/**
 * Item menu satu baris di power popup
 */
Rectangle {
    id: root

    property string icon: ""
    property string label: ""
    property bool isDestructive: false

    signal activated()

    height: 32
    width: parent?.width ?? 144
    radius: 6
    color: itemMouse.containsMouse
        ? (isDestructive ? Qt.rgba(0.87, 0.26, 0.26, 0.25) : Qt.rgba(1, 1, 1, 0.09))
        : "transparent"
    Behavior on color { ColorAnimation { duration: 80 } }

    RowLayout {
        anchors {
            fill: parent
            leftMargin: 10
            rightMargin: 10
        }
        spacing: 8

        Text {
            text: root.icon
            font.pixelSize: 13
            color: root.isDestructive ? Qt.rgba(1, 0.5, 0.5, 0.95) : Qt.rgba(1, 1, 1, 0.80)
        }

        Text {
            Layout.fillWidth: true
            text: root.label
            font.pixelSize: 12
            font.weight: Font.Medium
            color: root.isDestructive ? Qt.rgba(1, 0.5, 0.5, 0.95) : Qt.rgba(1, 1, 1, 0.85)
        }
    }

    MouseArea {
        id: itemMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.activated()
    }
}
