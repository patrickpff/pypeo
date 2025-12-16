# PyPEO

**PyPEO (Python Platform for Evolutionary Optimization)** is a desktop application focused on experimentation, execution, and analysis of evolutionary and multi-objective optimization algorithms.  
The project combines **Python** for computation and orchestration with **Qt/QML** for a modern, interactive graphical user interface.

The architecture is modular and extensible, allowing new algorithms and problems to be added as plugins with minimal coupling to the core system.

---

## Features

- Desktop application with QML-based UI
- Modular evolutionary algorithms (plugin-based)
- Support for multi-objective optimization
- Separation between **core logic**, **algorithms**, **problems**, and **UI**
- Python ↔ QML bridge for real-time interaction
- Prepared structure for GPU acceleration

---

## Project Structure

```
pypeo/
│
├── pypeo/                         # Main Python package
│   │
│   ├── __init__.py
│   │
│   ├── algorithms/                # Evolutionary algorithms
│   │   ├── __init__.py
│   │   ├── kdt_moea/               # KDT-MOEA algorithm
│   │   ├── moea_d/                 # MOEA/D algorithm
│   │   ├── moea_d_de/              # MOEA/D-DE variant
│   │   ├── nsga_ii/                # NSGA-II algorithm
│   │   └── optbees/                # OptBees algorithm
│   │
│   ├── core/                      # Core system logic
│   │   ├── __init__.py
│   │   ├── algorithms_loader.py   # Dynamic loading of algorithms
│   │   ├── problems_loader.py     # Dynamic loading of problems
│   │   ├── executor.py            # Execution control (threads/processes/GPU)
│   │   ├── preferences.py         # User and system preferences
│   │   ├── cli.py                 # Command-line interface entry point
│   │   └── utils.py               # Shared utilities
│   │
│   ├── problems/                  # Optimization benchmark problems
│   │   ├── __init__.py
│   │   ├── dtlz/                  # DTLZ family problems
│   │   └── wfg/                   # WFG family problems
│   │
│   ├── gpu/                       # GPU-related utilities (future extensions)
│   │   └── __init__.py
│   │
│   └── ui/                        # QML user interface
│       ├── __init__.py
│       ├── main.qml               # Application entry QML
│       ├── AlgorithmList.qml      # Algorithm selection view
│       ├── AlgorithmSettings.qml  # Algorithm parameter configuration
│       ├── ExecutionCard.qml      # Execution summary card
│       ├── ExecutionQueue.qml     # Execution queue management
│       └── bridge.py              # Python ↔ QML communication layer
│
├── app.py                         # Application entry point
├── requirements.txt               # Python dependencies
├── README.md                      # Project documentation
├── .gitignore
└── venv/                          # Local virtual environment (not versioned)
```

---

## Architecture Overview

### Core Layer (`pypeo.core`)
Responsible for:
- Loading algorithms and problems dynamically
- Managing executions and parallelism
- Providing CLI access
- Acting as the backbone of the system

### Algorithms (`pypeo.algorithms`)
Each algorithm is self-contained in its own folder, following a plugin-like approach.  
This allows new optimization methods to be added without modifying the core.

### Problems (`pypeo.problems`)
Contains benchmark problem definitions (e.g., **DTLZ**, **WFG**) used to evaluate algorithms.

### UI Layer (`pypeo.ui`)
Built with **Qt/QML**, focusing on:
- Algorithm selection
- Parameter configuration
- Execution visualization
- Queue management

The `bridge.py` module exposes Python objects and data models to QML.

---
## Metadata
### Problems example
```
{
  "name": "Human readable name",
  "suite": "Optional (problemas)",
  "module": "python.import.path",
  "description": "Optional short description",

  "supports_gpu": true | false,

  "configurable": {
    "...": { }
  },

  "default_params": {
    "...": value
  }
}

```

### Algorithm example

## Running the Application

```bash
python app.py
```

(Optional) Command-line interface:

```bash
python -m pypeo.core.cli
```

---

## Dependencies

The project relies on the following main libraries:

- **Qt / QML Interface**
  - PySide6 / PyQt6 – Desktop UI and QML integration

- **Scientific & Visualization Stack**
  - NumPy – Numerical computation
  - Matplotlib – Result plotting and visualization

- **CLI & Utilities**
  - Click – Command-line interface
  - Colorama – Colored terminal output

- **Supporting Libraries**
  - Pillow – Image handling
  - Python-dateutil, packaging, six – Utility and compatibility helpers

All Python dependencies are pinned and listed in `requirements.txt`.

To install them:

```bash
pip install -r requirements.txt
```

---

## Roadmap

- GPU acceleration support (CuPy / Numba)
- Result visualization and export
- Custom problem definition via UI
- Algorithm comparison dashboards

---

## License

This project is currently under development. License information will be added in the future.
