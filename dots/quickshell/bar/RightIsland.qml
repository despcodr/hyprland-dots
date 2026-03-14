import QtQuick
import QtQuick.Layouts

// Isi bar KANAN (vertikal): Tray → separator → Volume → separator → Notif → separator → Power
ColumnLayout {
    spacing: 6

    TrayWidget {
        Layout.alignment: Qt.AlignHCenter
    }

    Rectangle {
        Layout.alignment: Qt.AlignHCenter
        width: 28; height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }

    VolumeWidget {
        Layout.alignment: Qt.AlignHCenter
    }

    Rectangle {
        Layout.alignment: Qt.AlignHCenter
        width: 28; height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }

    NotifWidget {
        Layout.alignment: Qt.AlignHCenter
    }

    Rectangle {
        Layout.alignment: Qt.AlignHCenter
        width: 28; height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }

    PowerWidget {
        Layout.alignment: Qt.AlignHCenter
    }
}
