import json

from PySide6.QtCore import QObject, Signal, Slot

from pypeo.core.algorithms_loader import load_algorithm_list
from pypeo.core.executor import Executor
from pypeo.core.problems_loader import load_problem_list


class Bridge(QObject):
    """
    Bridge class to connect QML with Python backend.
    Provides methods to load algorithms and retrieve their metadata.
    """

    algorithms_loaded = Signal("QVariantList")
    problems_loaded = Signal("QVariantList")
    execution_added = Signal("QVariantList")

    def __init__(self):
        super().__init__()
        self.algorithms = {}
        self.executor = Executor()

    @Slot(result="QVariantList")
    def getAlgorithms(self):
        """Load the list of available algorithms and emit a signal."""
        try:
            self.algorithms = load_algorithm_list()
            self.algorithms_loaded.emit(self.algorithms)

            return json.loads(json.dumps(self.algorithms))
        except Exception as e:
            print(f"Error loading algorithms: {e}")

    @Slot(result="QVariantList")
    def getProblems(self):
        """Load the list of available problems and emit a signal."""
        # Assuming a similar structure for problems as for algorithms
        try:
            self.problems = load_problem_list()
            self.problems_loaded.emit(self.problems)

            return json.loads(json.dumps(self.problems))
        except Exception as e:
            print(f"Error loading problems: {e}")

    @Slot(str, result=bool)
    def addExecution(self, algorithm_name: str) -> bool:
        """
        Find algorithm metadata and send it to QML as an execution card.
        """
        try:
            # Find the algorithm metadata
            algorithm_metadata = next(
                (a for a in self.algorithms if a["name"] == algorithm_name), None
            )
            if algorithm_metadata is None:
                print(f"[Bridge] Algorithm '{algorithm_name}' not found.")
                return False

            # Emit the execution_added signal with the algorithm metadata
            self.execution_added.emit([algorithm_metadata])
            print(f"[Bridge] Execution for algorithm '{algorithm_name}' added.")
            return True
        except Exception as e:
            print(f"Error adding execution for algorithm '{algorithm_name}': {e}")
            return False

    @Slot(list)
    def runExecutionQueue(self, queue):
        for execution in queue:
            self.executor.run(
                algorithm=execution["algorithm"],
                problem=execution.get("problem"),
                params=execution.get("params"),
            )

    @Slot(dict)
    def runSingleAlgorithm(self, algorithm):
        self.executor.run(algorithm=algorithm)
