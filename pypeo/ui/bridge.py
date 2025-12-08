from PySide6.QtCore import QObject, Signal, Slot
from pypeo.core.algorithms_loader import load_algorithm_list

class Bridge(QObject):
    """
    Bridge class to connect QML with Python backend.
    Provides methods to load algorithms and retrieve their metadata.
    """
    
    algorithms_loaded = Signal(dict)

    def __init__(self):
        super().__init__()
        self.algorithms = {}

    @Slot()
    def load_algorithms(self):
        """Load the list of available algorithms and emit a signal."""
        try:
            self.algorithms = load_algorithm_list()
            self.algorithms_loaded.emit(self.algorithms)
        except Exception as e:
            print(f"Error loading algorithms: {e}")