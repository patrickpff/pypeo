# pypeo
A Python Plataform for Evolutionary Optimization


file structure:

pypeo/
│
├── pypeo/                      # Main package
│   ├── __init__.py
│   │
│   ├── core/                   # System core code
│   │   ├── algorithms_loader.py
│   │   ├── executor.py         # Deal with threads/processes and GPU
│   │   ├── preferences.py
│   │   ├── cli.py              # Line code entry
│   │   └── utils.py
│   │
│   ├── algorithms/             # Algorithms plugins
│   │   ├── nsga_ii/
│   │   │   └── main.py
│   │   ├── moea_d/
│   │   │   └── main.py
│   │   └── list.json
│   │
│   ├── ui/                     # Interface on QML
│   │   ├── main.qml
│   │   ├── AlgorithmSettings.qml
│   │   ├── TestResults.qml
│   │   └── bridge.py           # Bridge between Python ↔ QML
│   │
│   └── gpu/                    # Optimizations using GPU (ex.: cupy, numba)
│       └── gpu_executor.py
│
├── assets/                     # Graphic files, icons, qml libs
│
├── app.py                      # Main file
├── requirements.txt
└── README.md


Depedencies: