import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: queue
    width: parent.width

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

    ColumnLayout {
        width: parent.width
        spacing: 12

        // Show cards for each selected problem
        Repeater {
            model: executions

            ExecutionCard {
                width: queue.width
                algorithm: modelData
            }
        }
    }
}
