import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ColumnLayout {
    id: algorithmList
    spacing: 12
    anchors.fill: parent
    anchors.margins: 16

    property var algorithms: []

    signal algorithmSelected(string algorithmName)

    Component.onCompleted: {
        if (bridge) {
            console.log("Bridge detected at AlgorithmList. Loading data...")
            algorithms = bridge.getAlgorithms()
        } else {
            console.error("Bridge is NULL at AlgorithmList startup!")
        }
    }

    // Section title
    Text {
        text: "Algorithms"
        font.bold: true
        font.pointSize: 16
    }

    ListView {
        model: algorithms
        clip: true
        height: 250

        delegate: Button {
            text: model.name
            onClicked: root.algorithmSelected(model.name)
        }
    }

    Rectangle { height: 2; color: "#ccc"; width: parent.width }

    Text {
        text: "Problems"
        font.bold: true
        font.pointSize: 16
    }

    ListView {
        model: problems
        clip: true
        height: 200

        delegate: Label {
            text: model.name
        }
    }

    Rectangle { height: 2; color: "#ccc"; width: parent.width }

    Text {
        text: "General Settings"
        font.bold: true
        font.pointSize: 16
    }

    CheckBox { text: "Use GPU" }
    SpinBox { id: coreCount; from: 1; to: 64; value: 4; editable: true; }

    Label {
        text: "cores"
        verticalAlignment: Text.AlignVCenter
    }
}
