import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

import "../Theme"

ColumnLayout {
    id: root
    spacing: Theme.spacingSM

    property var algorithm
    property var params

    Repeater {
        model: algorithm && algorithm.configurable
            ? Object.keys(algorithm.configurable)
            : []

        delegate: ColumnLayout {
            width: parent.width
            height: field.implicitHeight

            property string key: modelData
            property var spec: algorithm.configurable[key]

            ColumnLayout {
                anchors.fill: parent
                spacing: 4

                Text {
                    text: spec.label || key
                    color: Theme.textSecondary
                    font.pointSize: Theme.fontSM
                }

                Loader {
                    id: field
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
            }

            Component {
                id: intField

                SpinBox {
                    from: spec.min ?? 0
                    to: spec.max ?? 100000
                    value: params[key]
                    editable: true

                    onValueChanged: params[key] = value
                }
            }

            Component {
                id: floatField

                SpinBox {
                    readonly property int scale: 100

                    from: Math.round((spec.min ?? 0) * scale)
                    to: Math.round((spec.max ?? 1) * scale)
                    stepSize: 1
                    editable: true

                    value: Math.round((params[key] ?? spec.default ?? 0) * scale)

                    textFromValue: function(v) {
                        return (v / scale).toFixed(2)
                    }

                    valueFromText: function(t) {
                        return Math.round(parseFloat(t) * scale)
                    }

                    onValueChanged: {
                        params[key] = value / scale
                    }
                }
            }

            Component {
                id: boolField

                CheckBox {
                    checked: params[key]
                    text: ""

                    onToggled: params[key] = checked
                }
            }
        }
    }
}
