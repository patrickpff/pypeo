"""
Plotting utilities for multi-objective optimization problems.
"""

import matplotlib.pyplot as plt


def plot_population(population, objectives=(0, 1), title="Objective Space"):
    """
    Plot a population in the objective space.

    Each individual must expose its objective vector through `f`.

    Parameters
    ----------
    population : list
        Population of individuals.
    objectives : tuple[int, int]
        Indices of the objectives to plot.
    title : str
        Title of the plot.

    Raises
    ------
    ValueError
        If the population is empty or the selected objectives are invalid.
    """

    if not population:
        raise ValueError("Cannot plot an empty population.")

    if len(objectives) != 2:
        raise ValueError("Exactly two objective indices must be provided.")

    objective_vectors = [individual.f for individual in population]

    n_objectives = len(objective_vectors[0])

    if any(len(f) != n_objectives for f in objective_vectors):
        raise ValueError("All individuals must have the same number of objectives.")

    if any(index < 0 or index >= n_objectives for index in objectives):
        raise ValueError(f"Objective indices must be between 0 and {n_objectives - 1}.")

    x_index, y_index = objectives

    x_values = [f[x_index] for f in objective_vectors]
    y_values = [f[y_index] for f in objective_vectors]

    fig, ax = plt.subplots(figsize=(8, 6))

    ax.scatter(x_values, y_values, alpha=0.75, edgecolors="none")

    ax.set_xlabel(f"Objective {x_index + 1}")
    ax.set_ylabel(f"Objective {y_index + 1}")
    ax.set_title(title)

    ax.grid(True, linestyle="--", alpha=0.3)
    fig.tight_layout()

    plt.show()

    return fig, ax
