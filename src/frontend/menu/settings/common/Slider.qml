// Pegasus Frontend
// Copyright (C) 2017  Mátyás Mustoha
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program. If not, see <http://www.gnu.org/licenses/>.


import QtQuick 2.7


Item {
    id: root

    property int value: 1
    signal valueEdited(int value)

    width: height * 10

    readonly property real thumbTravel: width - thumb.width

    function boundedValue(value) {
        return Math.max(1, Math.min(7, Math.round(value)));
    }

    function valueAt(x) {
        if (thumbTravel <= 0)
            return 1;

        var position = (x - thumb.width * 0.5) / thumbTravel;
        return boundedValue(1 + Math.max(0, Math.min(1, position)) * 6);
    }

    function editValue(value) {
        var nextValue = boundedValue(value);
        if (nextValue !== root.value)
            root.valueEdited(nextValue);
    }

    Keys.onPressed: {
        if (api.keys.isRight(event) && !event.isAutoRepeat) {
            event.accepted = true;
            editValue(value + 1);
        }
        else if (api.keys.isLeft(event) && !event.isAutoRepeat) {
            event.accepted = true;
            editValue(value - 1);
        }
    }


    Rectangle {
        id: track

        width: root.thumbTravel
        height: parent.height * 0.1
        radius: height * 0.5

        color: "#bbb"
        opacity: 0.5

        anchors.centerIn: parent
    }

    Repeater {
        model: 7

        Rectangle {
            readonly property real tickSize: root.height * 0.16

            width: tickSize
            height: tickSize
            radius: tickSize * 0.5
            x: root.height * 0.5 + index * root.thumbTravel / 6 - width * 0.5
            anchors.verticalCenter: parent.verticalCenter
            color: "#bbb"
        }
    }

    Rectangle {
        id: thumb

        width: parent.height
        height: parent.height
        radius: height * 0.5
        x: (root.boundedValue(root.value) - 1) * root.thumbTravel / 6

        color: root.activeFocus ? "#3aa" : "#bbb"
    }

    MouseArea {
        anchors.fill: parent
        onPressed: root.editValue(root.valueAt(mouse.x))
        onPositionChanged: if (pressed) root.editValue(root.valueAt(mouse.x))
        cursorShape: Qt.PointingHandCursor
    }
}
