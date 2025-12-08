from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from pypeo.ui.bridge import Bridge
import sys

def main():
    """Main entry point for the Pypeo GUI application."""
    app = QGuiApplication(sys.argv)

    engine = QQmlApplicationEngine()

    bridge = Bridge()
    engine.rootContext().setContextProperty("bridge", bridge)
    
    # Load the main QML file
    engine.load("pypeo/ui/main.qml")

    if not engine.rootObjects():
        print("\033[31mError: The UI failed to load.\033[0m")
        sys.exit(-1)

    sys.exit(app.exec())

if __name__ == "__main__":
    main()