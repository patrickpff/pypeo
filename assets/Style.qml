// ------assets/Style.qml---------
pragma Singleton

Item {
    property alias fontAwesome: fontAwesomeLoader.name
    FontLoader {
        id: fontAwesomeLoader
        source: "qrc:/fonts/fontawesome.ttf"
        Component.onCompleted: console.log(name)
    }
}