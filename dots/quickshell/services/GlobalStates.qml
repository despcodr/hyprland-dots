pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

/**
 * Global state singletons untuk bar
 */
Singleton {
    id: root

    // Apakah session screen terbuka
    property bool sessionOpen: false

    // Apakah notification center terbuka
    property bool notifCenterOpen: false

    // Apakah volume popup terbuka
    property bool volumePopupOpen: false
}
