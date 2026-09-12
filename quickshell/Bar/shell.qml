//@ pragma UseQApplication
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import "root:/modules" as Modules

// Panel
PanelWindow {
  id: panel

  property string border_color: "transparent"
   anchors {
    top: true
    right: true
    left: true
  }
  color: "transparent"
  implicitHeight: 32
  WlrLayershell.layer:  WlrLayer.Bottom

  // Left Panel
  Modules.BarSegment {
    anchors.left: parent.left
    rowRow: rowRowLeft

    Row {
      id: rowRowLeft

      anchors.fill: parent
      spacing: 0

      Modules.Icon {}
      Modules.Workspaces {}
      Modules.Text {}

    }
  }
  // Center panel
  Modules.BarSegment {
    anchors.horizontalCenter: parent.horizontalCenter
    rowRow: rowRowCenter

    Row {
      id: rowRowCenter

      anchors.fill: parent
      spacing: 0

      Modules.Time {}

    }
  }

  // Right panel
  Modules.BarSegment {
    anchors.right: parent.right
    rowRow: rowRowRight

    Row {
      id: rowRowRight

      anchors.fill: parent
      spacing: 0

      //Modules.Audio {}
      //Modules.Internet {}
      Modules.Divider {}
      Modules.SystemTray {}
      Modules.Divider {}
      Modules.Power {}

    }
  }
}
