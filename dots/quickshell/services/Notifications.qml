pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.Notifications

/**
 * Service untuk mengelola notifikasi sistem (D-Bus)
 */
Singleton {
    id: root

    NotificationServer {
        id: server
        keepOnReload: true
    }

    property var list: server.trackedNotifications
    property int unreadCount: 0
    property bool hasPending: list.length > 0

    // Popup list (maks 5 terbaru yang belum timeout)
    property var popupList: []

    Connections {
        target: server

        function onNotification(notif) {
            root.unreadCount++

            // Tambahkan ke popup list
            root.popupList = [notif].concat(root.popupList).slice(0, 5)

            // Auto-dismiss setelah timeout (default 5 detik)
            var t = Qt.createQmlObject('import QtQuick; Timer {}', root)
            t.interval = (notif.expireTimeout > 0 ? notif.expireTimeout : 5000)
            t.repeat = false
            t.triggered.connect(function() {
                root.popupList = root.popupList.filter(n => n !== notif)
                t.destroy()
            })
            t.start()
        }
    }

    function markAllRead() {
        root.unreadCount = 0
    }

    function dismissAll() {
        root.popupList = []
        root.unreadCount = 0
    }
}
