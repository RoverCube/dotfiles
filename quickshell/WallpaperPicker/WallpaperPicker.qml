import QtQuick
import QtQuick.Layouts
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Io

Item {
    id: window

    readonly property string srcDir: Quickshell.env("HOME") + "/Wallpapers"
    readonly property string thumbDir: "file://" + srcDir
    readonly property int itemWidth: 300
    readonly property int itemHeight: 420
    readonly property int borderWidth: 1
    readonly property int spacing: 0

    function pickWallpaper(fileName) {
        let cleanName = fileName.replace(/^file:\/\//, '');
        const fullPath = window.srcDir + "/" + cleanName;
        const output = window.targetOutput;

        const cacheFile = Quickshell.env("HOME") + "/.config/hypr/extra/current-wallpaper";

        Quickshell.execDetached(["awww","img","--transition-type","wipe","--transition-step","180",fullPath]);

        console.log(fullPath)

        Qt.quit();
    }

    Shortcut {
        sequence: "Left"
        onActivated: {
            view.decrementCurrentIndex();
            view.forceActiveFocus();
        }
    }
    Shortcut {
        sequence: "Right"
        onActivated: {
            view.incrementCurrentIndex();
            view.forceActiveFocus();
        }
    }
    Shortcut {
        sequence: "A"
        onActivated: {
            view.decrementCurrentIndex();
            view.forceActiveFocus();
        }
    }
    Shortcut {
        sequence: "D"
        onActivated: {
            view.incrementCurrentIndex();
            view.forceActiveFocus();
        }
    }
    Shortcut {
        sequence: "Return"
        onActivated: {
            if (view.currentIndex >= 0 && view.currentIndex < view.count) {
                const item = view.itemAtIndex(view.currentIndex);
                if (item) {
                    item.pickThisWallpaper();
                }
            }
        }
    }
    Shortcut {
        sequence: "Space"
        onActivated: {
            if (view.currentIndex >= 0 && view.currentIndex < view.count) {
                const item = view.itemAtIndex(view.currentIndex);
                if (item) {
                    item.pickThisWallpaper();
                }
            }
        }
    }
    ListView {
        id: view
        anchors.fill: parent
        orientation: ListView.Horizontal
        spacing: window.spacing
        clip: false
        cacheBuffer: 2000
        focus: true

        currentIndex: 0

        highlightRangeMode: ListView.StrictlyEnforceRange
        preferredHighlightBegin: (width / 2) - (window.itemWidth / 2)
        preferredHighlightEnd: (width / 2) + (window.itemWidth / 2)
        highlightMoveDuration: 300

        model: FolderListModel {
            id: folderModel
            folder: thumbDir
            nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp", "*.gif"]
            showDirs: false
            sortField: FolderListModel.Name
        }

        delegate: Item {
            id: delegateRoot
            width: window.itemWidth
            height: window.itemHeight

            anchors.verticalCenter: parent.verticalCenter

            readonly property bool isCurrent: ListView.isCurrentItem

            function pickThisWallpaper() {
                view.currentIndex = index;
                window.pickWallpaper(fileName);
            }

            z: isCurrent ? 10 : 1

            Item {
                anchors.centerIn: parent
                width: parent.width
                height: parent.height

                scale: delegateRoot.isCurrent ? 1.2 : 1.0

                Behavior on scale { NumberAnimation { duration: 500; easing.type: Easing.OutExpo } }

                Rectangle {
                    anchors.fill: parent
                    color: "#88000000"
                }

                Image {
                    anchors.fill: parent
                    source: fileUrl
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    visible: true
                }
            }
        }

        Keys.onEscapePressed: Qt.quit()

        MouseArea {
            anchors.fill: parent
            onClicked: Qt.quit()
        }
    }
}
