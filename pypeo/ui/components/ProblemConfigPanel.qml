import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

Rectangle {
    id: problemConfigPanel
    color: Theme.panel
    radius: Theme.radiusLG
    border.color: Theme.border

    // =========================
    // STATE
    // =========================
    property var currentProblem: null
    property var problemParams: ({})

    function openProblem(problem) {
        currentProblem = problem
        problemParams = {}

        if (problem && problem.configurable) {
            for (let key in problem.configurable) {
                problemParams[key] = problem.configurable[key].default
            }
        }
    }

    // =========================
    // LAYOUT
    // =========================
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingLG
        spacing: Theme.spacingMD

        // =========================
        // EMPTY STATE
        // =========================
        Item {
            visible: problemConfigPanel.currentProblem === null
            Layout.fillWidth: true
            Layout.fillHeight: true

            Text {
                anchors.centerIn: parent
                text: "Select a problem from the sidebar"
                color: Theme.textMuted
                font.pointSize: Theme.fontXS
            }
        }

        // =========================
        // CONTENT
        // =========================
        Item {
            visible: problemConfigPanel.currentProblem !== null
            Layout.fillWidth: true

            ColumnLayout {
                width: parent.width
                spacing: Theme.spacingMD

                // HEADER
                Text {
                    text: problemConfigPanel.currentProblem.name
                    font.bold: true
                    font.pointSize: Theme.fontLG
                    color: Theme.textPrimary
                }

                Text {
                    text: problemConfigPanel.currentProblem.description || ""
                    wrapMode: Text.WordWrap
                    color: Theme.textSecondary
                    font.pointSize: Theme.fontSM
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 1
                    color: Theme.divider
                }

                // FIELDS
                Repeater {
                    model: problemConfigPanel.currentProblem.configurable
                        ? Object.keys(problemConfigPanel.currentProblem.configurable)
                        : []

                    delegate: ColumnLayout {
                        Layout.fillWidth: true
                        spacing: 4

                        property string key: modelData
                        property var spec: problemConfigPanel.currentProblem.configurable[key]

                        Text {
                            text: spec.label || key
                            color: Theme.textSecondary
                            font.pointSize: Theme.fontSM
                        }

                        Loader {
                            Layout.fillWidth: true
                            sourceComponent: {
                                if (spec.type === "int")   return intField
                                if (spec.type === "float") return floatField
                                if (spec.type === "bool")  return boolField
                                return null
                            }
                        }

                        Component {
                            id: intField
                            SpinBox {
                                from: spec.min ?? 0
                                to: spec.max ?? 100000
                                value: problemConfigPanel.problemParams[key]
                                editable: true
                                onValueChanged: problemConfigPanel.problemParams[key] = value
                            }
                        }

                        Component {
                            id: floatField
                            SpinBox {
                                from: spec.min ?? 0.0
                                to: spec.max ?? 1.0
                                stepSize: 1
                                value: problemConfigPanel.problemParams[key]
                                editable: true
                                onValueChanged: problemConfigPanel.problemParams[key] = value
                            }
                        }

                        Component {
                            id: boolField
                            CheckBox {
                                checked: problemConfigPanel.problemParams[key] === true
                                onToggled: problemConfigPanel.problemParams[key] = checked
                            }
                        }
                    }
                }
            }
        }
    }
}
