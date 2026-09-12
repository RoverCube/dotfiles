import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets

Scope {
	id: root

	required property PwNode node;


	// Bind the pipewire node so its volume will be tracked
	PwObjectTracker {
		objects: [ Pipewire.defaultAudioSink ]
	}

	Connections {
		target: Pipewire.defaultAudioSink?.audio

		function onVolumeChanged() {
			root.shouldShowOsd = true;
			hideTimer.restart();2
		}
	}

	property bool shouldShowOsd: false

	Timer {
		id: hideTimer
		interval: 1000
		onTriggered: root.shouldShowOsd = false
	}

	// The OSD window will be created and destroyed based on shouldShowOsd.
	// PanelWindow.visible could be set instead of using a loader, but using
	// a loader will reduce the memory overhead when the window isn't open.
	LazyLoader {
		active: root.shouldShowOsd

		PanelWindow {
			// Since the panel's screen is unset, it will be picked by the compositor
			// when the window is created. Most compositors pick the current active monitor.

			anchors.top: true
			margins.top: 8
			exclusiveZone: 0

			implicitWidth: screen.width / 4
			implicitHeight: 35
			color: "transparent"

			// An empty click mask prevents the window from blocking mouse events.
			mask: Region {}

			NineSlice {
				anchors.fill: parent

				RowLayout {
					anchors {
						fill: parent
						leftMargin: 10
						rightMargin: 10
					}

					Image {
						source: Pipewire.defaultAudioSink.audio.muted ? "root:muted_audio.png" : "root:unmuted_audio.png"
					}

					BorderImage {
						// Stretches to fill all left-over space
						Layout.fillWidth: true
						Layout.preferredHeight: 20

						border { left: 2; top: 2; right: 2; bottom: 2 }

						horizontalTileMode: BorderImage.Repeat
						verticalTileMode: BorderImage.Repeat

						source: "root:ninebarhollow.png"

						BorderImage {
							// Stretches to fill all left-over space
							Layout.fillWidth: true
							height: 20

							border { left: 2; top: 2; right: 2; bottom: 2 }

							horizontalTileMode: BorderImage.Repeat
							verticalTileMode: BorderImage.Repeat

							source: "root:ninebarfilled.png"

							anchors {
								left: parent.left
								top: parent.top
								bottom: parent.bottom
							}

							width: parent.width * (Pipewire.defaultAudioSink?.audio.volume ?? 0)
						}
					}
				}
			}
		}
	}
}
