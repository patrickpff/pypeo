import json
import importlib
from pathlib import Path

LIST_PATH = Path(__file__).parent.parent / 'algorithms' / 'list.json'

def load_algorithm_list():
    """
    Load the list of available algorithms from the JSON file.
    
    Returns a dictionary mapping algorithm names to their metadata.
    """
    algorithms = []
    algorithms_path = Path(__file__).parent.parent / "algorithms"

    for algo_dir in algorithms_path.iterdir():
        if algo_dir.is_dir() and not algo_dir.name.startswith("_"):
            metadata_file = algo_dir / "metadata.json"
            if metadata_file.exists():
                try:
                    with open(metadata_file, 'r', encoding="utf-8") as f:
                        algo_info = json.load(f)
                        algorithms.append((algo_dir.name, algo_info))
                except json.JSONDecodeError:
                    print(f"Warning: Could not decode JSON in {metadata_file}. Skipping.")
            else:
                print(f"Warning: No metadata.json found in {algo_dir}. Skipping.")
    
    return dict(algorithms)


def load_algorithm(name: str):
    """
    Dynamically load an algorithm module by its name.
    
    Returns the imported module.
    """
    algorithms = load_algorithm_list()

    if name not in algorithms:
        raise ValueError(f"Algorithm '{name}' not found in the available algorithms.")
    
    algo_info = algorithms[name]

    if 'module' not in algo_info:
        raise ValueError(f"Module information missing for algorithm '{name}'.")
    
    module_path = f"pypeo.algorithms.{algo_info['module']}"

    try:
        print (module_path)
        module = importlib.import_module(module_path)
    except ImportError as e:
        raise ImportError(f"Could not import module '{module_path}': {e}")
    except ModuleNotFoundError as e:
        raise ModuleNotFoundError(f"Module not found '{module_path}': {e}")
    
    return module

def get_algorithm_config(name: str):
    """
    Retrieve the configuration metadata for a specified algorithm.
    
    Returns a dictionary of the algorithm's metadata.
    """
    algorithms = load_algorithm_list()

    if name not in algorithms:
        raise ValueError(f"Algorithm '{name}' not found in the available algorithms.")
    
    return algorithms[name]