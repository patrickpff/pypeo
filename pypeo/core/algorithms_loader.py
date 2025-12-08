import json
import importlib
from pathlib import Path

LIST_PATH = Path(__file__).parent.parent / 'algorithms' / 'list.json'

def load_algorithm_list():
    """
    Load the list of available algorithms from the JSON file.
    
    Returns a dictionary mapping algorithm names to their metadata.
    """
    if not LIST_PATH.exists():
        raise FileNotFoundError(f"Algorithm list file not found at {LIST_PATH}")
    
    with open(LIST_PATH, 'r', encoding="utf-8") as f:
        data = json.load(f)

    if 'algorithms' not in data or not isinstance(data['algorithms'], dict):
        raise ValueError("Invalid format in algorithm list JSON file.")
    
    return data['algorithms']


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