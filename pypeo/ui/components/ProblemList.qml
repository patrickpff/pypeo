import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

ColumnLayout {
    id: root
    spacing: Theme.spacingMD
    Layout.fillWidth: true
    Layout.fillHeight: true

    property var problems: []
    signal problemSelected(var problem)

    Text {
        text: "Problems"
        font.bold: true
        font.pointSize: Theme.fontLG
        color: Theme.textPrimary
    }

    Flickable {
        Layout.fillWidth: true
        Layout.fillHeight: true
        clip: true

        contentWidth: width
        contentHeight: contentColumn.implicitHeight

        ColumnLayout {
            id: contentColumn
            width: parent.width
            spacing: Theme.spacingMD

            Repeater {
                model: problems

                delegate: ColumnLayout {
                    Layout.fillWidth: true
                    spacing: Theme.spacingSM

                    // Suite title
                    Text {
                        text: modelData.suite
                        font.bold: true
                        color: Theme.textSecondary
                        font.pointSize: Theme.fontSM
                    }

                    Repeater {
                        model: modelData.items

                        delegate: Button {
                            Layout.fillWidth: true
                            text: modelData.name

                            onClicked: root.problemSelected(modelData)
                        }
                    }
                }
            }
        }
    }
}
