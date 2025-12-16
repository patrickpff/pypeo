import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

ColumnLayout {
    id: problemList
    spacing: 12
    
    Layout.fillWidth: true
    Layout.fillHeight: true
    anchors.margins: 16
    
    property var problems: []
    signal problemSelected(var problem)

    Text {
        text: "Problems"
        font.bold: true
        font.pointSize: Theme.fontLG
        color: Theme.textPrimary
    }

    Repeater {
        model: problems
        
        delegate: Item {
            width: parent.width

            ColumnLayout {
                width: parent.width

                // Suite title
                Text {
                    text: modelData.Suite
                    font.bold: true
                    color:Theme.textSecondary
                    padding: Theme.paddingSM
                }

                // Problems inside suite
                Repeater {
                    model: modelData.items

                    delegate: Button {
                        text: modelData.name
                        Layout.fillWidth: true

                        onClicked: root.problemSelected(modelData)
                    }
                }
            }
        }
    }
}
