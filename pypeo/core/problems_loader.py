import json
import importlib
from pathlib import Path

LIST_PATH = Path(__file__).parent.parent / 'problems' / 'list.json'

def load_problem_list():
    """
    Load the list of available problems from the JSON file.
    
    Returns a dictionary mapping problem names to their metadata.
    """
    problems = {}
    problems_path = Path(__file__).parent.parent / "problems"

    for suite_dir in problems_path.iterdir():
        if suite_dir.is_dir() and not suite_dir.name.startswith("_"):
            problems = []
                
            for problem_dir in suite_dir.iterdir():
                if problem_dir.is_dir() and not problem_dir.name.startswith("_"):
                    metadata_file = problem_dir / "metadata.json"
                    if metadata_file.exists():
                        try:
                            with open(metadata_file, 'r', encoding="utf-8") as f:
                                problem_info = json.load(f)
                                problems.append(problem_info)
                        except json.JSONDecodeError:
                            print(f"Warning: Could not decode JSON in {metadata_file}. Skipping.")
                    else:
                        print(f"Warning: No metadata.json found in {problem_dir}. Skipping.")
                        
    return problems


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