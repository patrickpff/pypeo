import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

Rectangle {
    id: problemConfigPanel
    color: Theme.panelBackground

    property var currentProblem: null
    
    function openProblem (problem) {
        currentProblem = problem
    }

    Text {
        anchors.centerIn: parent
        text: currentProblem ? "Configuring " + currentProblem.name : "Select a problem"
        color: Theme.textSecondary
    }
}