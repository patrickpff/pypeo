import importlib
import traceback

class Executor:
    def __init__(self):
        self.running = False

    def run(self, algorithm, problem=None, params=None, callback=None):
        """
        Execyte a single algorithm
        
        :param algorithm: dict with algorithm metadata
        :param problem: dict or object
        :param params: dict
        :param callback: 
        """

        try:
            self.running = True

            module_path = self._resolve_algorithm_module(algorithm)
            module = importlib.import_module(module_path)

            if not hasattr(module, "run"):
                raise AttributeError(
                    f"Algorithm '{algorithm['name']}' has no run() function"
                )
            
            print(f"[Executor] Running {algorithm['name']}")

            result = module.run(
                problem=problem,
                params=params,
                callback=callback
            )

            print(f"[Executor] Finished {algorithm['name']}")
            return result
        except Exception as e:
            print(f"[Executor] Error running {algorithm['name']}")
            traceback.print_exc()
            return {
                "status": "error",
                "message": str(e)
            }
        finally:
            self.running = False

    def _resolve_algorithm_module(self, algorithm):
        """
        Build module path dinamically

        Excpected algorithm dic example:
        {
            "name": "NSGA-II"
            "module": "nsga_ii"
        }
        """

        if "module" not in algorithm:
            raise ValueError("Algorithm metadata must define 'module'")
        
        return f"pypeo.algorithms.{algorithm['module']}.main"