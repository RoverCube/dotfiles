import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import Quickshell.Io

ShellRoot {
	PanelWindow {

		exclusionMode: ExclusionMode.Ignore
		WlrLayershell.layer: WlrLayer.Overlay
		WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

		color: "transparent"

		anchors {
			top: true
			left: true
			bottom: true
			right: true
		}


		MouseArea {
			anchors.fill: parent
			onClicked: Qt.quit()
		}

		Item {
			focus: true
			Keys.onEscapePressed: Qt.quit()
		}

		BorderImage {
			anchors.centerIn: parent

			width: 500
			height: 400

			border { left: 2; top: 2; right: 2; bottom: 2 }

			horizontalTileMode: BorderImage.Repeat
			verticalTileMode: BorderImage.Repeat

			source: "root:nineslice.png"

			ScrollView {
				anchors.fill: parent
				contentWidth: availableWidth

				ColumnLayout {
					anchors.fill: parent
					anchors.margins: 5

					// get a list of nodes that output to the default sink
					PwNodeLinkTracker {
						id: linkTracker
						node: Pipewire.defaultAudioSink
					}

					MixerEntry {
						node: Pipewire.defaultAudioSink
					}

					Rectangle {
						Layout.fillWidth: true
						color: "#365aff"
						implicitHeight: 1
					}

					Repeater {
						model: linkTracker.linkGroups

						MixerEntry {
							required property PwLinkGroup modelData
							// Each link group contains a source and a target.
							// Since the target is the default sink, we want the source.
							node: modelData.source
						}
					}
				}
			}
		}
}
}
