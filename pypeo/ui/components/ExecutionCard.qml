import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

Rectangle {
    id: card
    width: parent.width
    implicitHeight: column.implicitHeight + 28   // manual padding
    radius: Theme.radiusLG
    color: Theme.surface
    border.color: Theme.border

    property var algorithm: ({})  // <-- data for this execution
    property var params: []     // <-- parameters for this execution
    property var problems: []   // <-- list of problems in this execution

    signal removeRequested()
    signal runRequested()

    ColumnLayout {
        id: column
        anchors.margins: 14
        width: parent.width - 28
        x: 14
        y: 14
        spacing: Theme.spacingSM

        // ========================
        // HEADER
        // ========================
        RowLayout {
            Layout.fillWidth: true

            Text {
                text: algorithm && algorithm.name ? algorithm.name : ""
                font.pointSize: 17
                font.bold: true
                color: Theme.textPrimary
                Layout.fillWidth: true
                elide: Text.ElideRight
            }

            ToolButton {
                text: "✖"
                onClicked: removeRequested()

                contentItem: Text {
                    text: parent.text
                    color: parent.hovered ? Theme.danger : Theme.disabledText
                    font.bold: true
                }

                background: Rectangle {
                    color: "transparent"
                }

                ToolTip.visible: hovered
                ToolTip.text: "Remove from queue"
            }
        }

        Rectangle {
            Layout.fillWidth: true
            height: 1
            color: Theme.divider
        }

        // ========================
        // PARAMETERS
        // ========================
        Repeater {
            model: Object.keys(params)

            delegate: RowLayout {
                spacing: Theme.spacingMD
                Layout.fillWidth: true
                
                AlgorithmSettings {
                    Layout.fillWidth: true
                    algorithm: root.algorithm
                    params: root.params
                }
                // Text {
                //     text: modelData + ": "
                //     Layout.preferredWidth: 140
                //     font.pointSize: 14
                //     color: Theme.textSecondary
                // }

                // TextField {
                //     text: params[modelData]
                //     onTextChanged: {
                //         params[modelData] = Number(text)
                //     }
                //     Layout.fillWidth: true
                //     font.pointSize: 14
                // }
            }
        }

        // ========================
        // ACTIONS
        // ========================
        RowLayout {
            Layout.fillWidth: true
            
            Item { Layout.fillWidth: true }

            Button {
                text: "▶ Run"
                onClicked: runRequested()

                contentItem: Text {
                    text: parent.text
                    color: parent.enabled ? "#fff": "#777"
                    font.bold: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }

                background: Rectangle {
                    radius: 6
                    color: parent.pressed ? "#1e7e34" : parent.hovered ? "#28a745" : "#23923d"
                }
            }
        }
    }
}
