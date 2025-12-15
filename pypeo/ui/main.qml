import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "."
import "Theme"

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

    Component.onCompleted: {
        // Qt.application.style = "Fusion"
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

        AlgorithmList {
            width: parent.width
            algorithms: window.algorithms
            onAlgorithmSelected: queue.addExecution(algorithm)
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

        // Espaço superior (mantém seu botão ≡)
        Item {
            Layout.fillWidth: true
            Layout.preferredHeight: 40
        }

        // =========================
        // MAIN CONTENT
        // =========================
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true

            // Column 1 - placeholder
            Rectangle {
                width: 0
                color: "transparent"
            }

            // Column 2 - Execution queue
            ExecutionQueue {
                id: queue
                Layout.fillHeight: true
                Layout.preferredWidth: window.width * 0.23
            }

            // Column 3 - Charts
            Rectangle {
                Layout.fillHeight: true
                Layout.preferredWidth: window.width * 0.55
                color: "#f4f4f4"

                Text {
                    anchors.centerIn: parent
                    text: "Charts will appear here"
                    color: "#666"
                }
            }
        }

        // =========================
        // STATUS BAR (já existente)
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
