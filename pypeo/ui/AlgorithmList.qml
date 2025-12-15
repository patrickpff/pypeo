import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "Theme"

ColumnLayout {
    id: algorithmList
    spacing: 12
    anchors.fill: parent
    anchors.margins: 16

    // Recebe a lista carregada via Python/QML Bridge
    property var algorithms: []
    property var problems: []

    signal algorithmSelected(var algorithm)

    Component.onCompleted: {
        if (bridge) {
            console.log("[AlgorithmList] Bridge detected, loading algorithms...")
            algorithms = bridge.getAlgorithms()

            console.log("[AlgorithmList] Loaded algorithms:", JSON.stringify(algorithms))
        } else {
            console.error("[AlgorithmList] Bridge is NULL at startup!")
        }
    }

    // Section title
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
        Layout.preferredHeight: 250
        Layout.fillWidth: true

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

    Rectangle {
        height: 2
        color: Theme.divider
        width: parent.width
    }

    Text {
        text: "Problems"
        font.bold: true
        font.pointSize: Theme.fontLG
        color: Theme.textPrimary
    }

    ListView {
        id: problemsList
        model: problems
        clip: true
        Layout.preferredHeight: 200

        delegate: Label {
            text: modelData.name   // mesma estrutura da lista de algoritmos
        }
    }

    Rectangle {
        height: 2
        color: Theme.divider
        width: parent.width
    }

    Text {
        text: "General Settings"
        font.bold: true
        font.pointSize: Theme.fontLG
        color: Theme.textPrimary
    }

    CheckBox {
        text: "Use GPU"
    }

    SpinBox {
        id: coreCount
        from: 1
        to: 64
        value: 4
        editable: true
    }

    Label {
        text: "cores"
        verticalAlignment: Text.AlignVCenter
    }
}
