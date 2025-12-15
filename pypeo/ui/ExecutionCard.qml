import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: card
    width: parent.width
    implicitHeight: column.implicitHeight + 28   // manual padding
    radius: 10
    color: "#f7f7f7"
    border.color: "#ccc"

    property var algorithm: ({})  // <-- data for this execution
    property var params: []     // <-- parameters for this execution
    property var problems: []   // <-- list of problems in this execution

    ColumnLayout {
        id: column
        anchors.margins: 14
        anchors.fill: parent
        spacing: 8

        Text {
            text: algorithm && algorithm.name ? algorithm.name : ""
            font.bold: true
            font.pointSize: 18
        }

        // Show list of problems
        Repeater {
            model: Object.keys(params)

            delegate: RowLayout {
                spacing: 10
                Layout.fillWidth: true
                
                Text {
                    text: modelData + ": "
                    Layout.preferredWidth: 140
                    font.pointSize: 14
                }

                TextField {
                    text: params[modelData]
                    onTextChanged: {
                        params[modelData] = Number(text)
                    }
                    Layout.fillWidth: true
                    font.pointSize: 14
                }
            }
        }

        Button {
            text: "Run"
            width: 100
        }
    }
}
