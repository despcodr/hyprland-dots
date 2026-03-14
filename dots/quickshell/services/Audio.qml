pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

/**
 * Wrapper audio via Pipewire/PulseAudio
 */
Singleton {
    id: root

    // Default sink (output)
    property PwNode sink: Pipewire.defaultAudioSink
    // Default source (mic)
    property PwNode source: Pipewire.defaultAudioSource

    // Volume output 0.0 - 1.0
    property real volume: sink?.audio?.volume ?? 0.0
    property bool muted: sink?.audio?.muted ?? false

    // Volume mic 0.0 - 1.0
    property real micVolume: source?.audio?.volume ?? 0.0
    property bool micMuted: source?.audio?.muted ?? false

    // Icon volume
    property string volumeIcon: {
        if (muted || volume == 0) return "volume_off"
        if (volume < 0.33) return "volume_mute"
        if (volume < 0.66) return "volume_down"
        return "volume_up"
    }

    function toggleMute() {
        if (sink) sink.audio.muted = !sink.audio.muted
    }

    function setVolume(v) {
        if (sink) sink.audio.volume = Math.max(0, Math.min(1.5, v))
    }

    function incrementVolume() {
        setVolume(volume + 0.05)
    }

    function decrementVolume() {
        setVolume(volume - 0.05)
    }

    PwObjectTracker {
        objects: [root.sink, root.source]
    }
}
