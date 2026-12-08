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

    width: height * 10

    Keys.onPressed: {
        if (api.keys.isRight(event) && !event.isAutoRepeat) {
            event.accepted = true;
            value = value + 1;
        }
        if (api.keys.isLeft(event) && !event.isAutoRepeat) {
            event.accepted = true;
            value = value - 1;
        }
    }


    MouseArea {
        id: mouseArea

        anchors.fill: parent
        onClicked: toggle();
    }

    Rectangle {
        id: thumb

        width: parent.height
        height: parent.height
        radius: height * 0.5

        color: "#bbb"

        anchors.left: parent.left
    }

    Rectangle {
        id: track

        width: parent.width
        height: parent.height * 0.1
        radius: height * 0.5

        color: "#bbb"
        opacity: 0.3

        anchors.centerIn: parent
    }
}
