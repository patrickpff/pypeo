import json
import importlib
from pathlib import Path

LIST_PATH = Path(__file__).parent.parent / 'problems' / 'list.json'

def load_problem_list():
    """
    Load the list of available problems from the JSON file.
    
    Returns a dictionary mapping problem names to their metadata.
    """
    if not LIST_PATH.exists():
        raise FileNotFoundError(f"problem list file not found at {LIST_PATH}")
    
    with open(LIST_PATH, 'r', encoding="utf-8") as f:
        data = json.load(f)

    if 'problems' not in data or not isinstance(data['problems'], dict):
        raise ValueError("Invalid format in problem list JSON file.")
    
    return data['problems']


def load_problem(name: str):
    """
    Dynamically load an problem module by its name.
    
    Returns the imported module.
    """
    problems = load_problem_list()

    if name not in problems:
        raise ValueError(f"problem '{name}' not found in the available problems.")
    
    algo_info = problems[name]

    if 'module' not in algo_info:
        raise ValueError(f"Module information missing for problem '{name}'.")
    
    module_path = f"pypeo.problems.{algo_info['module']}"

    try:
        print (module_path)
        module = importlib.import_module(module_path)
    except ImportError as e:
        raise ImportError(f"Could not import module '{module_path}': {e}")
    except ModuleNotFoundError as e:
        raise ModuleNotFoundError(f"Module not found '{module_path}': {e}")
    
    return module

def get_problem_config(name: str):
    """
    Retrieve the configuration metadata for a specified problem.
    
    Returns a dictionary of the problem's metadata.
    """
    problems = load_problem_list()

    if name not in problems:
        raise ValueError(f"problem '{name}' not found in the available problems.")
    
    return problems[name]