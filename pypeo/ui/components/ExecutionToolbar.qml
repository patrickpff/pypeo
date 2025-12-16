import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

Rectangle {
    Layout.fillWidth: true
    Layout.preferredHeight: 56
    color: Theme.panel
    border.color: Theme.border
    radius: Theme.radiusMD

    RowLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingSM
        spacing: Theme.spacingSM

        Text {
            text: "Execution"
            font.bold: true
            color: Theme.textPrimary
        }

        Item { Layout.fillWidth: true }

        Text {
            text: "Executions per algorithm:"
            color: Theme.textPrimary
        }

        SpinBox {
            id: executionsSpin
            from: 1
            to: 10000
            value: 30
            editable: true
            Layout.preferredWidth: 90
        }

        Button {
            text: "Run Queue"
            enabled: true
            // onClicked: bridge.runExecutionQueue(...)
        }

        Button {
            text: "Clear"
            // onClicked: executionsModel.clear()
        }
    }
}
