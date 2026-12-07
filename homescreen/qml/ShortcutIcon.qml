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
import QtQuick.Controls 2.0
import GBOS.Ui 1.0

MouseArea {
    id: root
    property string name: 'Home'
    property string iconName: name.toLowerCase()
    property bool active: false
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    AppGlyph {
        id: icon
        appId: root.iconName === "launcher" ? "dashboard" : root.iconName
        ink: root.active || root.containsMouse ? Theme.accent : Theme.muted
        width: 36
        height: 36
        anchors.left: parent.left
        anchors.leftMargin: 14
        anchors.verticalCenter: parent.verticalCenter
    }
    Label {
        id: name
        width: root.width - icon.width - 38
        font.family: Theme.bodyFont
        font.pixelSize: 14
        font.letterSpacing: 1
        anchors.left: icon.right
        anchors.leftMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        horizontalAlignment: Text.AlignLeft
        elide: Text.ElideRight
        color: root.active || root.containsMouse ? Theme.accent : Theme.text
        text: root.name.toUpperCase()
    }
    enabled: !launcher.launching
    Rectangle {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        width: parent.width - 28
        height: 2
        color: root.active ? Theme.accent : "transparent"
    }
}
