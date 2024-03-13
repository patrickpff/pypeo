import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import "."

ApplicationWindow {
    visible: true
    width: 900
    height: 750
    title: "PyPEO - Python Plataform for Evolutionary Optimization"
    Bridge {
        id: bridge
    }
    
    FontLoader { 
        id: fontAwesome; 
        source: "http://maxcdn.bootstrapcdn.com/font-awesome/4.1.0/fonts/fontawesome-webfont.ttf"
    }

    Grid {
        spacing: 5
        columns: 2

        Row {
            spacing: 2

            AlgorithmSettings{}
            TestResults{}
        }
    }
    
}