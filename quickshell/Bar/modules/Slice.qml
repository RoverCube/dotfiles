import QtQuick

BorderImage {
    anchors.fill: parent

    property int horizontal_padding: 1


    border { left: 2; top: 2; right: 2; bottom: 2 }

    horizontalTileMode: BorderImage.Repeat
    verticalTileMode: BorderImage.Repeat

    source: "root:images/quickshell-slice.png"
}
