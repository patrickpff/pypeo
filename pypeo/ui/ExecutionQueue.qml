import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: queue
    width: parent.width

    // List of selected problems for execution
    property var problems: []

    ColumnLayout {
        width: parent.width
        spacing: 12

        // Show cards for each selected problem
        Repeater {
            // model: selectedProblems.length

            ExecutionCard {
                width: queue.width

                // Each card gets its data from the selectedProblems array
                // algorithmName: selectedProblems[index].name
                // problems: selectedProblems[index].problems
            }
        }
    }
}
