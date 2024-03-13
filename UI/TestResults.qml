import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import "." // <- This is part of the magic

Column {
    Text {
        text: "Teste"
    }

    Canvas {
        id: mycanvas
        width: 100
        height: 200
        onPaint: {
            var ctx = getContext("2d");
            ctx.fillStyle = Qt.rgba(1, 0, 0, 1);
            ctx.fillRect(0, 0, width, height);
        }
    }

    RadioButton {
        id: italic
        Layout.alignment: Qt.AlignLeft
        text: "Italic"
        onToggled: {
            leftlabel.font.italic = bridge.getItalic(italic.text)
            leftlabel.font.bold = bridge.getBold(italic.text)
            leftlabel.font.underline = bridge.getUnderline(italic.text)

        }
    }
}