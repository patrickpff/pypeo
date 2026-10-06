import json
import importlib
from pathlib import Path

PROBLEMS_PATH = Path(__file__).parent.parent / "problems"


def load_problem_list():
    """
    Load all available problems grouped by test suite.

    Returns:
        list: [
            {
                "suite": "DTLZ",
                "items": [ problem_metadata, ... ]
            }
        ]
    """
    suites = []

    for suite_dir in PROBLEMS_PATH.iterdir():
        if not suite_dir.is_dir() or suite_dir.name.startswith("_"):
            continue

        suite_name = suite_dir.name
        items = []

        for problem_dir in suite_dir.iterdir():
            if not problem_dir.is_dir() or problem_dir.name.startswith("_"):
                continue

            metadata_file = problem_dir / "metadata.json"
            if not metadata_file.exists():
                continue

            try:
                with open(metadata_file, "r", encoding="utf-8") as f:
                    info = json.load(f)
            except json.JSONDecodeError:
                print(f"Warning: Invalid JSON in {metadata_file}")
                continue

            # Normalize
            info["suite"] = suite_name
            info["problem"] = problem_dir.name
            info["module_path"] = (
                f"pypeo.problems.{suite_name}.{problem_dir.name}.main"
            )

            items.append(info)

        if items:
            suites.append({
                "suite": suite_name,
                "items": items
            })

    return suites



def load_problem(name: str):
    """
    Dynamically load a problem module by its name.
    """
    problems = load_problem_list()

    for suite in problems.values():
        if name in suite:
            module_path = suite[name]["module_path"]
            try:
                return importlib.import_module(module_path)
            except ImportError as e:
                raise ImportError(f"Could not import module '{module_path}': {e}")

    raise ValueError(f"Problem '{name}' not found.")



def get_problem_config(name: str):
    """
    Retrieve metadata for a specific problem.
    """
    problems = load_problem_list()

    for suite in problems.values():
        if name in suite:
            return suite[name]

    raise ValueError(f"Problem '{name}' not found.")
