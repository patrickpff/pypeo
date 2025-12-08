import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: card
    width: parent.width
    implicitHeight: column.implicitHeight + 28   // manual padding
    radius: 10
    color: "#ffffff"
    border.color: "#ddd"

    property string algorithmName
    property var problems: []   // <-- list of problems in this execution

    ColumnLayout {
        id: column
        anchors.margins: 14
        anchors.fill: parent
        spacing: 8

        Text {
            text: algorithmName
            font.bold: true
            font.pointSize: 18
        }

        // Show list of problems
        Repeater {
            model: problems.length

            Text {
                text: "- " + problems[index]
                font.pointSize: 14
            }
        }

        Button {
            text: "Run"
            width: 100
        }
    }
}
