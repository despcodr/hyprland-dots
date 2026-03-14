//@ pragma UseQApplication
//@ pragma Env QT_QUICK_CONTROLS_STYLE=Basic
//@ pragma Env QT_QUICK_FLICKABLE_WHEEL_DECELERATION=10000

import QtQuick
import QtQuick.Window
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

import "bar"
import "services"
import "notification"

ShellRoot {
    id: root

    // Notification popup daemon
    NotificationPopup {}

    // Horizontal bar (left + right islands)
    Bar {}

    Component.onCompleted: {
        console.log("Despcodr Quickshell loaded")
    }
}
