pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

/**
 * Waktu dan tanggal dari sistem
 */
Singleton {
    id: root

    property var clock: SystemClock {
        precision: SystemClock.Minutes
    }

    // Format jam 24h: "14:35"
    property string time: Qt.locale().toString(clock.date, "HH:mm")

    // Format tanggal pendek: "06/03"
    property string shortDate: Qt.locale().toString(clock.date, "dd/MM")

    // Format tanggal lengkap dengan hari: "Kamis, 06 Mar 2026"
    property string longDate: Qt.locale().toString(clock.date, "ddd, dd MMM yyyy")
}
