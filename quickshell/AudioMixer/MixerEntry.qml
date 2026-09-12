import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Services.Pipewire

ColumnLayout {
	anchors.right: parent.right
	anchors.left: parent.left

	required property PwNode node;

	// bind the node so we can read its properties
	PwObjectTracker { objects: [ node ] }

	spacing: 0

	RowLayout {
		anchors.right: parent.right
		anchors.left: parent.left

		Image {
			visible: source != ""
			source: "root:dot.png"
		}

		Label {
			text: {
				// application.name -> description -> name
				const app = node.properties["application.name"] ?? (node.description != "" ? node.description : node.name);
				const media = node.properties["media.name"];
				return media != undefined ? `${app} - ${media}` : app;
			}

			font.family: "Cyberform Demo"
			font.pointSize: 12
			color: "#365aff"
		}
	}

	RowLayout {
		anchors.right: parent.right
		anchors.left: parent.left

		Image {
			source: node.audio.muted ? "root:muted_audio.png" : "root:unmuted_audio.png"

			MouseArea {
				id: ma

				anchors.fill: parent
				onClicked: node.audio.muted = !node.audio.muted
				cursorShape: Qt.PointingHandCursor
			}

		}

		Slider {
			id: slider

			Layout.fillWidth: true
			value: node.audio.volume
			onValueChanged: node.audio.volume = value

			background: BorderImage {
				Layout.fillWidth: true

				border { left: 2; top: 2; right: 2; bottom: 2 }

				horizontalTileMode: BorderImage.Repeat
				verticalTileMode: BorderImage.Repeat

				source: "root:sliderbg.png"

				BorderImage {
					width: slider_handle.x + 16
					height: parent.height

					border { left: 2; top: 2; right: 2; bottom: 2 }
					horizontalTileMode: BorderImage.Repeat
					verticalTileMode: BorderImage.Repeat

					source: "root:sliderbgfilled.png"
				}
			}

			handle: Image {
				id: slider_handle

				x: parent.leftPadding + parent.visualPosition * (parent.availableWidth - width)
				y: parent.topPadding + parent.availableHeight / 2 - height / 2
				source: "root:sliderhandle.png"
			}

			focus: true
			Keys.onEscapePressed: Qt.quit()
		}

		Label {
			Layout.preferredWidth: 50
			text: `${Math.floor(node.audio.volume * 100)}%`
			font.family: "Propaganda"
			font.pointSize: 12
			color: "#365aff"
		}
	}
}
