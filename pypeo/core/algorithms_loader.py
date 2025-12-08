import json
import importlib
from pathlib import Path

"""Load algorithms from a JSON list and import them dynamically."""
def load_algorithm_list():
    file_path = Path(__file__).parent / 'list.json'
    with open(file_path, 'r') as file:
        return json.load(file)

"""Load a specific algorithm module by name."""
def load_algorithm(name):
    data = load_algorithm_list()[name]
    module = importlib.import_module(f"pypeo.algorithms.{data['module']}")
    return module

