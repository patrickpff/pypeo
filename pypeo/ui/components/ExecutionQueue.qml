import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

ColumnLayout {
    id: queue
    Layout.fillWidth: true
    Layout.fillHeight: true
    spacing: Theme.spacingSM

    // =========================
    // DATA
    // =========================
    ListModel {
        id: executionsModel
    }

    function addExecution(algorithm) {
        console.log("[ExecutionQueue] Adding execution:", algorithm.name)
        let params = {}

        if (algorithm.configurable) {
            for (let key in algorithm.configurable) {
                params[key] = algorithm.configurable[key].default
            }
        }

        executionsModel.append({
            algorithm: algorithm,
            params: params,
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
            policy: ScrollBar.AsNeeded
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
