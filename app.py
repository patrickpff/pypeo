import json
import sys
import qtawesome as qta
from PyQt6.QtGui import QGuiApplication
from PyQt6.QtQml import QQmlApplicationEngine
from PyQt6.QtQuick import QQuickWindow
from PyQt6.QtWidgets import (
    QApplication,
    QMainWindow,
)

import matplotlib
from matplotlib.backends.backend_qt5agg import FigureCanvasQTAgg as FigureCanvas
from matplotlib.backends.backend_qt5agg import NavigationToolbar2QT as NavigationToolbar
from matplotlib.figure import Figure
matplotlib.use('Qt5Agg')


class Main(QMainWindow):
    algorithms: dict

    def __init__(self):
        file = open('algorithms/list.json')
        algorithms = json.load(file)
        file.close()

        print(list(algorithms))
        QQuickWindow.setSceneGraphBackend('software') 
        QQuickStyle.setStyle("Material")
        app = QGuiApplication(sys.argv)
        engine = QQmlApplicationEngine()
        engine.quit.connect(app.quit)
        engine.setProperty("algorithms", algorithms)
        engine.load('./UI/main.qml')
        sys.exit(app.exec())


app = QApplication(sys.argv)
window = Main()
window.show()
app.exec()