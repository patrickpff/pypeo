import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

ColumnLayout {
    id: algorithmList
    spacing: 12
    
    Layout.fillWidth: true
    Layout.fillHeight: false
    Layout.margins: 16

    // Receive the algorithm list loaded by Python/QML Bridge
    property var algorithms: []

    signal algorithmSelected(var algorithm)

    Component.onCompleted: {
        if (bridge) {
            console.log("[AlgorithmList] Bridge detected, loading algorithms...")
            algorithms = bridge.getAlgorithms()

            // console.log("[AlgorithmList] Loaded algorithms:", JSON.stringify(algorithms))
        } else {
            console.error("[AlgorithmList] Bridge is NULL at startup!")
        }
    }

    Text {
        text: "Algorithms"
        font.bold: true
        font.pointSize: Theme.fontLG
        color: Theme.textPrimary
    }

    ListView {
        id: algoList
        model: algorithms
        clip: true
        
        Layout.fillWidth: true
        Layout.preferredHeight: 220

        delegate: Button {
            id: algoButton
            width: algoList.width
            text: modelData.name
            
            onClicked: {
                console.log("[AlgorithmList] Algorithm clicked:", modelData.name)
                algorithmList.algorithmSelected(modelData)
            }
        }
    }
}
