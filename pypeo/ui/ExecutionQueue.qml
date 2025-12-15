import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ColumnLayout {
    id: queue
    Layout.fillWidth: true
    Layout.fillHeight: true
    spacing: 8

    // =========================
    // DATA
    // =========================
    // property var executions: []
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
        // executionsChanged()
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
        radius: 6
        color: "#2a2a2a"

        RowLayout {
            anchors.fill: parent
            anchors.margins: 8

            Text {
                text: "Execution Queue"
                color: "white"
                font.bold: true
                Layout.fillWidth: true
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

        delegate: ExecutionCard {
            width: ListView.view.width - 6
            algorithm: model.algorithm
            params: model.params
            problems: model.problems

            onRemoveRequested: executionsModel.remove(index)
            onRunRequested: {
                bridge.runSingleAlgorithm(model)
            }
        }

        // Column {
        //     width: parent.width
        //     spacing: 12

        //     Repeater {
        //         model: executionsModel

        //         ExecutionCard {
        //             width: parent.width
        //             algorithm: model.algorithm
        //             params: model.params
        //             problems: model.problems
        //         }
        //     }
        // }
    }
}
