import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "Theme"

ColumnLayout {
    id: queue
    Layout.fillWidth: true
    Layout.fillHeight: true
    spacing: 8

    // =========================
    // DATA
    // =========================
    ListModel {
        id: executionsModel
    }

    function addExecution(algorithm) {
        console.log("[ExecutionQueue] Adding execution:", algorithm.name)
        executionsModel.append({
            algorithm: algorithm,
            params: JSON.parse(JSON.stringify(algorithm.default_params)),
            problems: []
        })
    }

    function runQueue() {
        if (!bridge) return

        let queue = []
        for (let i = 0; i < executionsModel.count; i++) {
            queue.push(executionsModel.get(i))
        }

        bridge.runExecutionQueue(queue)
    }

    function clearQueue() {
        executionsModel.clear()
    }

    function removeFromQueue(index) {
        executionsModel.remove(index)
    }

    // =========================
    // HEADER
    // =========================
    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 48
        radius: Theme.radiusMD
        color: Theme.panel
        border.color: Theme.border

        RowLayout {
            anchors.fill: parent
            anchors.margins: 8

            Text {
                text: "Execution Queue"
                color: Theme.textPrimary
                font.bold: true
                Layout.fillWidth: true
            }

            Text { text: "Executions per algorithm:" }

            SpinBox {
                id: numExecutions
                from: 1
                to: 10000
                value: 30
                editable: true

                validator: IntValidator {
                    bottom: 1
                    top: 10000
                }
            }

            Button {
                text: "Run Queue"
                enabled: executionsModel.count > 0
                onClicked: queue.runQueue()

                contentItem: Text {
                    text: parent.text
                    color: parent.enabled ? "#fff" : "#777"
                    font.bold: true
                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                }

                background: Rectangle {
                    radius: 6
                    color: !parent.enabled? "#444" : parent.pressed ? "#1e7e34" : parent.hovered ? "#28a745" : "#23923d"
                }
            }

            Button {
                text: "Clear"
                enabled: executionsModel.count > 0
                onClicked: queue.clearQueue()

                contentItem: Text {
                    text: parent.text
                    color: parent.enabled ? "#fff" : "#777"
                    verticalAlignment: Text.AlignVCenter
                    horizontalAlignment: Text.AlignHCenter
                }

                background: Rectangle {
                    radius: 6
                    color: !parent.enabled? "#444" : parent.pressed ? "#a71d2a" : parent.hovered ? "#dc3545" : "#c82333"
                }
            }
        }
    }

    // =========================
    // SCROLL ONLY IN CARD AREA
    // =========================
    ListView {
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true

        model: executionsModel
        spacing: Theme.spacingMD

        // ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
        ScrollBar.vertical: ScrollBar {
            id: vbar
            policy: ScrollBar.Auto
            implicitWidth: 6

            contentItem: Rectangle {
                radius: 6
                color: vbar.hovered || vbar.pressed ? "#555" : "#999"
                opacity: 0.6
            }

            background: Rectangle {
                color: "transparent"
            }
        }

        delegate: Item {
            width: ListView.view.width
            height: card.implicitHeight + Theme.spacingMD

            ExecutionCard {
                id: card
                width: parent.width - 6
                // anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter

                algorithm: model.algorithm
                params: model.params
                problems: model.problems

                onRemoveRequested: executionsModel.remove(index)
                onRunRequested: {
                    bridge.runSingleAlgorithm(model)
                }
            }
        }
    }
}
