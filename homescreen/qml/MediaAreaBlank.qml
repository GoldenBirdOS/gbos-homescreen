/*
 * Copyright (C) 2016 The Qt Company Ltd.
 * Copyright (C) 2016, 2017 Mentor Graphics Development (Deutschland) GmbH
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import QtQuick 2.2
import QtQuick.Layouts 1.1
import QtQuick.Controls 2.0
import AGL.Demo.Controls 1.0
import MasterVolume 1.0
import GBOS.Ui 1.0

Rectangle {
    anchors.fill: parent
    color: Theme.background
    property bool displayVolume: false;

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.line
    }

    MouseArea {
        anchors.fill: parent
        function enableVolumeDisplay() {
            if (!displayVolume) {
                displayVolume = true
                master_volume.visible = true
                volume_timer.restart()
            }
        }
        onClicked: enableVolumeDisplay()
    }

    Item {
        id: logo_image
        anchors.fill: parent

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 32
            anchors.rightMargin: 32
            spacing: 18

            Text {
                text: "AGL / MARLIN 13.0.3"
                color: Theme.muted
                font.family: Theme.bodyFont
                font.pixelSize: 12
                font.letterSpacing: 1
            }
            Item { Layout.fillWidth: true }
            Text {
                text: Driver.enabled ? (Driver.error || (Driver.connected ? "DRIVER SIMULATION / VIRTUAL HARDWARE" : "DRIVER SIMULATOR OFFLINE")) : "DEVELOPMENT COCKPIT"
                color: Driver.enabled && (!Driver.connected || Driver.error) ? Theme.warning : Theme.muted
                font.family: Theme.bodyFont
                font.pixelSize: 11
                font.letterSpacing: 2
                elide: Text.ElideRight
                Layout.maximumWidth: 1100
            }
            Text {
                text: "VOLUME"
                color: Theme.accent
                font.family: Theme.bodyFont
                font.pixelSize: 11
                font.letterSpacing: 2
            }
        }
    }

    Timer {
        id: volume_timer
        interval: 3000; running: false; repeat: false
        onTriggered: displayVolume = false
    }

    states: [
    State { when: displayVolume;
    PropertyChanges { target: master_volume; opacity: 1.0 }
    PropertyChanges { target: slider; enabled: true }
    PropertyChanges { target: logo_image; opacity: 0.0 }
    },
    State { when: !displayVolume;
    PropertyChanges { target: master_volume; opacity: 0.0 }
    PropertyChanges { target: slider; enabled: false }
    PropertyChanges { target: logo_image; opacity: 1.0 }
    }
    ]

    transitions: Transition {
    NumberAnimation { property: "opacity"; duration: 500}
    }

    MasterVolume {
        id: mv
        objectName: "mv"
        onVolumeChanged: slider.value = volume
    }

    Item {
        id: master_volume
        anchors.fill: parent
        anchors.centerIn: parent
        visible: false

        RowLayout {
            anchors.fill: parent
            anchors.centerIn: parent
            anchors.margins: 20
            spacing: 20
            Label {
                font.family: 'Audiowide'
                font.pixelSize: 16
                color: "white"
                text: qsTr("Master Volume")
            }
            Slider {
                id: slider
                Layout.fillWidth: true
                from: 0
                to: 100
                stepSize: 1
                snapMode: Slider.SnapOnRelease
                onValueChanged: mv.volume = value
                Component.onCompleted: value = mv.volume

                onPressedChanged: {
                    if (pressed) {volume_timer.stop()}
                    else {volume_timer.restart()}
                }
            }
            Label {
                font.family: 'Space Mono'
                font.pixelSize: 16
                color: "white"
                text: Math.round(slider.value) + " %"
            }
        }
    }
}
