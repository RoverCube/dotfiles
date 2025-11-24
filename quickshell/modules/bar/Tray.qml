import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Services.SystemTray
import qs.config

Rectangle {
    implicitWidth: 100

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"
    
    Repeater {
        id: repeat

        model: SystemTray.items

        
        Text {
            function getTrayIcon(id: string, icon: string): string {
                for (const sub of Config.bar.tray.iconSubs)
                    if (sub.id === id)
                        return sub.image ? Qt.resolvedUrl(sub.image) : Quickshell.iconPath(sub.icon);
            }


            height: 28
            anchors.fill: parent
            text: getTrayIcon(modelData.id, modelData.icon)
            color: "#fafafa"
        }
        
    }
}