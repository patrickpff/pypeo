import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

Rectangle {
    id: problemConfigPanel

    color: Theme.panel
    radius: Theme.radiusLG
    border.color: Theme.border

    // =====================================================
    // SIGNALS
    // =====================================================

    // Emitted whenever the configured problem list changes.
    signal problemsChanged(var problems)

    // =====================================================
    // DATA
    // =====================================================

    ListModel {
        id: problemsModel
    }

    // =====================================================
    // PUBLIC API
    // =====================================================

    /*
     * Add a problem to the execution configuration.
     *
     * A problem can only be added once.
     */
    function openProblem(problem) {
        if (!problem)
            return

        // ---------------------------------------------
        // Avoid duplicates
        // ---------------------------------------------

        for (let i = 0; i < problemsModel.count; i++) {
            let item = problemsModel.get(i)

            if (!item.problem)
                continue

            if (item.problem.name === problem.name &&
                item.problem.suite === problem.suite) {
                return
            }
        }

        // ---------------------------------------------
        // Create default parameters
        // ---------------------------------------------

        let params = {}

        if (problem.configurable) {
            for (let key in problem.configurable) {
                params[key] = problem.configurable[key].default
            }
        }

        // ---------------------------------------------
        // Add to model
        // ---------------------------------------------

        problemsModel.append({
            problem: problem,
            params: params
        })

        notifyProblemsChanged()
    }

    /*
     * Remove one problem from the configuration.
     */
    function removeProblem(index) {
        if (index < 0 || index >= problemsModel.count)
            return

        problemsModel.remove(index)

        notifyProblemsChanged()
    }

    /*
     * Remove all configured problems.
     */
    function clearProblems() {
        problemsModel.clear()

        notifyProblemsChanged()
    }

    /*
     * Return all configured problems in a format suitable
     * for sending to the Python backend.
     *
     * Example:
     *
     * [
     *     {
     *         name: "DTLZ1",
     *         suite: "dtlz",
     *         module: "dtlz.dtlz1.main",
     *         params: {
     *             n_objectives: 3,
     *             n_variables: 7
     *         }
     *     }
     * ]
     */
    function getConfiguredProblems() {
        let result = []

        for (let i = 0; i < problemsModel.count; i++) {
            let item = problemsModel.get(i)

            if (!item.problem)
                continue

            result.push({
                name: item.problem.name,
                suite: item.problem.suite,
                module: item.problem.module,
                module_path: item.problem.module_path || "",
                params: item.params
            })
        }

        return result
    }

    /*
     * Notify whoever is interested that the problem
     * configuration has changed.
     */
    function notifyProblemsChanged() {
        problemsChanged(getConfiguredProblems())
    }

    // =====================================================
    // CONTENT
    // =====================================================

    ListView {
        id: problemListView

        anchors.fill: parent
        anchors.margins: Theme.spacingLG

        clip: true

        model: problemsModel

        spacing: Theme.spacingMD

        // =================================================
        // SCROLLBAR
        // =================================================

        ScrollBar.vertical: ScrollBar {
            id: vbar

            policy: ScrollBar.AsNeeded
            implicitWidth: 6

            contentItem: Rectangle {
                radius: 6

                color: vbar.hovered || vbar.pressed
                    ? "#555"
                    : "#999"

                opacity: 0.6
            }

            background: Rectangle {
                color: "transparent"
            }
        }

        // =================================================
        // EMPTY STATE
        // =================================================

        Text {
            anchors.centerIn: parent

            visible: problemsModel.count === 0

            text: "Select a problem from the sidebar"

            color: Theme.textMuted
            font.pointSize: Theme.fontXS
        }

        // =================================================
        // PROBLEM CARD
        // =================================================

        delegate: Rectangle {
            width: problemListView.width

            height: cardColumn.implicitHeight + 28

            radius: Theme.radiusLG

            color: Theme.panel

            border.color: Theme.border

            property var problemData: model.problem
            property var paramsData: model.params

            ColumnLayout {
                id: cardColumn

                x: 14
                y: 14

                width: parent.width - 28

                spacing: Theme.spacingMD

                // =========================================
                // HEADER
                // =========================================

                RowLayout {
                    Layout.fillWidth: true

                    Text {
                        text: problemData && problemData.name
                            ? problemData.name
                            : ""

                        font.bold: true
                        font.pointSize: Theme.fontLG

                        color: Theme.textPrimary

                        Layout.fillWidth: true

                        elide: Text.ElideRight
                    }

                    ToolButton {
                        text: "✖"

                        onClicked: {
                            problemConfigPanel.removeProblem(index)
                        }

                        contentItem: Text {
                            text: parent.text

                            color: parent.hovered
                                ? Theme.danger
                                : Theme.disabledText

                            font.bold: true
                        }

                        background: Rectangle {
                            color: "transparent"
                        }

                        ToolTip.visible: hovered
                        ToolTip.text: "Remove problem"
                    }
                }

                // =========================================
                // DIVIDER
                // =========================================

                Rectangle {
                    Layout.fillWidth: true

                    height: 1

                    color: Theme.divider
                }

                // =========================================
                // DESCRIPTION
                // =========================================

                Text {
                    Layout.fillWidth: true

                    text: problemData && problemData.description
                        ? problemData.description
                        : ""

                    wrapMode: Text.WordWrap

                    color: Theme.textSecondary

                    font.pointSize: Theme.fontSM
                }

                // =========================================
                // CONFIGURATION
                // =========================================

                Repeater {
                    model: problemData && problemData.configurable
                        ? Object.keys(problemData.configurable)
                        : []

                    delegate: ColumnLayout {
                        Layout.fillWidth: true

                        spacing: 4

                        property string key: modelData

                        property var spec:
                            problemData.configurable[key]

                        // ---------------------------------
                        // LABEL
                        // ---------------------------------

                        Text {
                            Layout.fillWidth: true

                            text: spec.label || key

                            color: Theme.textSecondary

                            font.pointSize: Theme.fontSM
                        }

                        // ---------------------------------
                        // FIELD
                        // ---------------------------------

                        Loader {
                            Layout.fillWidth: true

                            sourceComponent: {
                                if (spec.type === "int")
                                    return intField

                                if (spec.type === "float")
                                    return floatField

                                if (spec.type === "bool")
                                    return boolField

                                return null
                            }
                        }

                        // =================================
                        // INTEGER
                        // =================================

                        Component {
                            id: intField

                            SpinBox {
                                Layout.fillWidth: true

                                from: spec.min ?? 0

                                to: spec.max ?? 100000

                                value: paramsData[key]

                                editable: true

                                onValueChanged: {
                                    paramsData[key] = value
                                    problemConfigPanel.notifyProblemsChanged()
                                }
                            }
                        }

                        // =================================
                        // FLOAT
                        // =================================

                        Component {
                            id: floatField

                            SpinBox {
                                Layout.fillWidth: true

                                // Internally store the value
                                // multiplied by 100 so that
                                // SpinBox can work with integers.
                                from: Math.round(
                                    (spec.min ?? 0) * 100
                                )

                                to: Math.round(
                                    (spec.max ?? 1) * 100
                                )

                                value: Math.round(
                                    (paramsData[key] ?? 0) * 100
                                )

                                editable: true

                                onValueChanged: {
                                    paramsData[key] = value / 100

                                    problemConfigPanel
                                        .notifyProblemsChanged()
                                }

                                textFromValue: function(value, locale) {
                                    return Number(
                                        value / 100
                                    ).toFixed(2)
                                }

                                valueFromText: function(text, locale) {
                                    return Math.round(
                                        Number(text) * 100
                                    )
                                }
                            }
                        }

                        // =================================
                        // BOOLEAN
                        // =================================

                        Component {
                            id: boolField

                            CheckBox {
                                checked: paramsData[key] === true

                                onToggled: {
                                    paramsData[key] = checked

                                    problemConfigPanel
                                        .notifyProblemsChanged()
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}