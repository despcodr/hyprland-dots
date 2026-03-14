import QtQuick
import QtQuick.Layouts

// Isi bar KIRI (vertikal): Workspace → separator → Jam
ColumnLayout {
    spacing: 8

    WorkspaceWidget {
        Layout.alignment: Qt.AlignHCenter
    }

    // Separator horizontal tipis
    Rectangle {
        Layout.alignment: Qt.AlignHCenter
        width: 28
        height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }

    ClockWidget {
        Layout.alignment: Qt.AlignHCenter
    }
}
