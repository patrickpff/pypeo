import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "."
import "Theme"
import "components"

ApplicationWindow {
    id: window
    width: 1400
    height: 900
    visible: true
    color: Theme.appBackground
    title: "Pypeo - Python Plataform for Evolutionary Optimization"

    // Data loaded from Python
    property var algorithms: []
    property var problems: []

    readonly property int queueWidth: width * 0.23
    readonly property int problemWidth: width * 0.30

    Component.onCompleted: {
        if (bridge) {
            console.log("Bridge detected. Loading data...")
            algorithms = bridge.getAlgorithms()
            problems = bridge.getProblems()
        } else {
            console.error("Bridge is NULL at startup!")
        }
    }

    // Lateral menu drawer
    Drawer {
        id: sidebar
        width: parent.width * 0.22
        height: parent.height

        Pane {
            anchors.fill: parent
            padding: Theme.spacingLG
            background: Rectangle {
                color: Theme.surface
            }

            ColumnLayout {
                anchors.fill: parent
                spacing: Theme.spacingMD

                AlgorithmList {
                    Layout.fillWidth: true
                    algorithms: window.algorithms
                    onAlgorithmSelected: function (algorithm) {
                        queue.addExecution(algorithm)
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 1
                    color: Theme.surfaceAlt
                }

                ProblemList {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    problems: window.problems
                    onProblemSelected: function (problem) {
                        problemConfigPanel.openProblem(problem)
                    }
                }
            }
        }
    }

    // Button to open/close drawer
    ToolButton {
        id: toggleButton
        icon.name: "menu"
        anchors.left: parent.left
        anchors.top: parent.top
        text: "≡"
        onClicked: sidebar.opened ? sidebar.close() : sidebar.open()
        z: 10
    }

    // Main content area
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Superior space (keep the ≡ button)
        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 40
        }

        ExecutionToolbar {
            Layout.fillWidth: true
        }

        // =========================
        // MAIN CONTENT
        // =========================
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true

            // Column 1 - Execution queue
            ExecutionQueue {
                id: queue
                Layout.fillHeight: true
                Layout.minimumWidth: window.queueWidth
                Layout.maximumWidth: window.queueWidth
            }

            // Column 2 - Problem Config
            ProblemConfigPanel {
                id: problemConfigPanel
                Layout.fillHeight: true
                Layout.minimumWidth: window.problemWidth
                Layout.maximumWidth: window.problemWidth
            }


            // Column 3 - Charts
            Rectangle {
                Layout.fillHeight: true
                Layout.fillWidth: true
                color: "#f4f4f4"

                Text {
                    anchors.centerIn: parent
                    text: "Charts will appear here"
                    color: "#666"
                }
            }
        }

        // =========================
        // STATUS BAR
        // =========================
        Rectangle {
            id: statusBar
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            color: "#222"

            Text {
                anchors.centerIn: parent
                text: "Ready"
                color: "white"
            }
        }
    }
}
