import QtQuick
import Quickshell

BorderImage {
    anchors.fill: parent

    border { left: 2; top: 2; right: 2; bottom: 2 }

    horizontalTileMode: BorderImage.Repeat
    verticalTileMode: BorderImage.Repeat

    source: "root:nineslice.png"
}
