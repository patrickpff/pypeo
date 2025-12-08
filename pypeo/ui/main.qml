import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    id: window
    width: 800
    height: 500
    visible: true
    title: "Pypeo Framework"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            text: "Select an Algorithm"
            font.pixelSize: 24
            horizontalAlignment: Text.AlignHCenter
        }

        ComboBox {
            id: algorithmSelector
            width: 300
        }

        Button {
            text: "Load Algorithms"
            width: 300

            onClicked: {
                Bridge.loadAlgorithms()
            }
        }
    }

    Connections {
        target: Bridge

        function onAlgorithmsLoaded(list) {
            algorithmSelector.model = list
        }
    }
}
