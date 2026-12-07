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
import GBOS.Ui 1.0

Rectangle {
    Connections {
        target: VirtualPhone
        onCallStateChanged: {
            if (Driver.enabled && VirtualPhone.online && VirtualPhone.callState === "incoming")
                homescreenHandler.tapShortcut("phone")
        }
    }
    anchors.fill: parent
    color: Theme.background

    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: Theme.line
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 32
        anchors.rightMargin: 32
        anchors.topMargin: 12
        anchors.bottomMargin: 12
        spacing: 36
        RowLayout {
            Layout.preferredWidth: 250
            visible: parent.width > 1200
            spacing: 14
            Image {
                Layout.preferredWidth: 70
                Layout.preferredHeight: 48
                source: Theme.logo
                fillMode: Image.PreserveAspectFit
            }
            ColumnLayout {
                spacing: 6
                Text {
                    text: "GBOS"
                    color: Theme.text
                    font.family: Theme.displayFont
                    font.pixelSize: 22
                    font.letterSpacing: 3
                }
                Text {
                    text: "GOLDENBIRD OS"
                    color: Theme.muted
                    font.family: Theme.bodyFont
                    font.pixelSize: 10
                    font.letterSpacing: 2
                }
            }
        }
        ShortcutArea {
            id: shortcutArea
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredWidth: 775
        }
        StatusArea {
            id: statusArea
            Layout.preferredWidth: 390
            Layout.fillHeight: true
        }
    }
/*
    Timer {
        id: launching
        interval: 500
        running: launcher.launching
    }

    ProgressBar {
        id: progressBar
        anchors.verticalCenter: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        indeterminate: visible
        visible: launcher.launching && !launching.running
    }
*/
}
