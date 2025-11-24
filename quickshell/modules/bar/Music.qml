import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland


Rectangle {
    property int width_size: 32

//    property real playerProgress: {
      //  const active = Players.active;
    //    return active?.length ? active.position / active.length : 0;
  //  }
//
    implicitWidth: text.implicitWidth + 56

    anchors {
        top: parent.top
        bottom: parent.bottom
    }

    color: "transparent"

    Text {
        id: text

        text: "idno"//(Players.active?.trackTitle ?? qsTr("No media")) || qsTr("Unknown title")
        color: "#fafafa"

        font.family: "JetBrainsMono"
        font.pointSize: 9

        anchors.centerIn: parent
    }

    AnimatedImage {
        id: icon

        source: "root:modules/bar/images/music.gif"
        width: width_size
        height: 28

        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
    }
}