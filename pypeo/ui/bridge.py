from PySide6.QtCore import QObject, Signal, Slot
from pypeo.core.algorithms_loader import load_algorithm_list
from pypeo.core.problems_loader import load_problem_list
import json

class Bridge(QObject):
    """
    Bridge class to connect QML with Python backend.
    Provides methods to load algorithms and retrieve their metadata.
    """
    
    algorithms_loaded = Signal(dict)
    problems_loaded = Signal(dict)

    def __init__(self):
        super().__init__()
        self.algorithms = {}

    @Slot(result=dict)
    def getAlgorithms(self):
        """Load the list of available algorithms and emit a signal."""
        try:
            self.algorithms = load_algorithm_list()
            self.algorithms_loaded.emit(self.algorithms)

            return self.algorithms
        except Exception as e:
            print(f"Error loading algorithms: {e}")
    
    @Slot(result=dict)
    def getProblems(self):
        """Load the list of available problems and emit a signal."""
        # Assuming a similar structure for problems as for algorithms
        try:
            self.problems = load_problem_list()
            self.problems_loaded.emit(self.problems)
            
            return self.problems
        except Exception as e:
            print(f"Error loading problems: {e}")