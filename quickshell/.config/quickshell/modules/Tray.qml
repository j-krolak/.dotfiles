import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Services.Pipewire

// StatusNotifier tray (OpenSnitch UI etc.). Icons are drawn as-is, not tinted,
// since tray apps ship colored icons.
Row {
    id: root
    spacing: 8
    visible: SystemTray.items.values.length > 0

    // In a voice call Discord swaps its tray icon for a big green dot. While
    // it holds the mic, draw a small red dot instead, sized like the
    // screen-share dot (ScreenShareIndicator.qml).
    readonly property bool discordMic: Pipewire.nodes.values.some(n => n.properties
        && n.properties["media.class"] === "Stream/Input/Audio"
        && /discord/i.test(n.properties["application.process.binary"] || ""))

    // Node properties are only populated for tracked nodes.
    PwObjectTracker {
        objects: Pipewire.nodes.values
    }

    Repeater {
        model: SystemTray.items

        delegate: Item {
            id: entry
            required property SystemTrayItem modelData
            readonly property bool micDot: root.discordMic && modelData.id.startsWith("discord")

            // wayscriber ships an icon that doesn't exist in the theme -> placeholder checkerboard
            visible: modelData.id !== "wayscriber"
            // Same slot as StatusItem (icon + modulePadding each side), so tray
            // icons sit at the same pitch as volume/network/etc.
            width: visible ? Theme.fontSize + Theme.modulePadding * 2 : 0
            height: Theme.fontSize + 7

            Image {
                visible: !entry.micDot
                anchors.centerIn: parent
                width: Theme.fontSize + 2
                height: width
                source: entry.modelData.icon
                sourceSize: Qt.size(width * 2, height * 2)
                fillMode: Image.PreserveAspectFit
            }

            Rectangle {
                visible: entry.micDot
                anchors.centerIn: parent
                width: 7
                height: 7
                radius: 3.5
                color: "#ff453a"
                opacity: 0.85
            }

            QsMenuAnchor {
                id: menu
                menu: entry.modelData.menu
                anchor.item: entry
                anchor.edges: Edges.Bottom | Edges.Left
                anchor.gravity: Edges.Bottom | Edges.Right
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                onClicked: e => {
                    if (e.button === Qt.RightButton || entry.modelData.onlyMenu) {
                        if (entry.modelData.hasMenu)
                            menu.open()
                    } else if (e.button === Qt.MiddleButton) {
                        entry.modelData.secondaryActivate()
                    } else {
                        entry.modelData.activate()
                    }
                }
            }
        }
    }
}
