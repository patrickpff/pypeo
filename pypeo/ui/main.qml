import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "."

ApplicationWindow {
    id: window
    width: 1400
    height: 900
    visible: true
    title: "Pypeo - Python Plataform for Evolutionary Optimization"

    // Bridge to Python (injetado após o QML carregar)
    // property var bridge: null

    // Data loaded from Python
    property var algorithms: []
    property var problems: []

    Component.onCompleted: {
        Qt.application.style = "Fusion"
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
    RowLayout {
        anchors.fill: parent
        anchors.topMargin: 40

        // Column 1 - placeholder
        Rectangle {
            width: 0
            height: parent.height
            color: "transparent"
        }

        // Column 2 - Execution queue
        ExecutionQueue {
            id: queue
            Layout.fillWidth: true
            Layout.preferredWidth: parent.width * 0.23
            Layout.fillHeight: true

            // problems: window.problems
        }

        // Column 3 - Charts
        Rectangle {
            Layout.preferredWidth: parent.width * 0.55
            Layout.fillHeight: true
            color: "#f4f4f4"

            Text {
                anchors.centerIn: parent
                text: "Charts will appear here"
                color: "#666"
            }
        }
    }

    // Footer
    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 30
        color: "#222"

        Text {
            anchors.centerIn: parent
            text: "Ready"
            color: "white"
        }
    }
}
