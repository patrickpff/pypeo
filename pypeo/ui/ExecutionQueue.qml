import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: queue
    Layout.fillWidth: true
    Layout.fillHeight: true
    // width: parent.width
    // anchors.fill: parent // make sure total ocupation for scroll

    // List of executions (selected algorithms)
    property var executions: []

    function addExecution(algorithm) {
        console.log("[ExecutionQueue] Adding execution for algorithm:", algorithm.name)
        executions.push({
            algorithm: algorithm,
            params: JSON.parse(JSON.stringify(algorithm.default_params)),  // deep copy
            problems: []  // initially no problems selected
        })
        executionsChanged()
    }

    Component.onCompleted: {
        // Connect to bridge signal for new executions
        bridge.execution_added.connect(onExecutionAdded)
    }

    function onExecutionAdded(executionObj) {
        console.log("[ExecutionQueue] New execution added:", JSON.stringify(executionObj))

        executions.push(executionObj)
    }

    ScrollView {
        anchors.fill: parent
        clip: true

        ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
        // ScrollBar.vertical.policy: ScrollBar.AlwaysOn

        // ScrollBar.vertical: ScrollBar {
        //     policy: ScrollBar.AlwaysOn
        // }
        ScrollBar.vertical: ScrollBar {
            id: vbar
            policy: ScrollBar.Auto
            implicitWidth: 6
            // anchors.right: parent.right
            // anchors.top: parent.top
            // anchors.bottom: parent.bottom
            // anchors.margins: 2

            // Visible thumb part
            contentItem: Rectangle {
                anchors.fill: parent
                radius: 4
                color: vbar.pressed || vbar.hovered ? '#222' : "#999"
                opacity: vbar.pressed ? 0.95 : (vbar.hovered ? 0.9 : 0.7)
            }

            // background transparent
            background: Rectangle {
                anchors.fill: parent
                color: "transparent"
            }

            Behavior on opacity { NumberAnimation { duration: 180 } }
        }

        Column {
            id: executionsColumn
            // width: scrollView.viewport.width
            anchors.left: parent.left
            anchors.right: parent.right
            spacing: 12
            // height: childrenRect.height

            // Show cards for each selected problem
            Repeater {
                model: executions

                ExecutionCard {
                    width: queue.width
                    algorithm: modelData.algorithm
                    params: modelData.params
                    problems: modelData.problems
                }
            }
        }
    }
    // ColumnLayout {
    //     width: parent.width
    //     spacing: 12

    //     // Show cards for each selected problem
    //     Repeater {
    //         model: executions

    //         ExecutionCard {
    //             width: queue.width
    //             algorithm: modelData.algorithm
    //             params: modelData.params
    //             problems: modelData.problems
    //         }
    //     }
    // }
}
