import random

import numpy as np

try:
    import cupy as cp
except ImportError:
    cp = None


def set_seed(seed, use_gpu=False):
    """
    Set the global random seed for Python and NumPy.

    This function ensures reproducibility by synchronizing the random
    number generators used by the standard library and NumPy.

    :param seed: Integer value used to initialize the random number generators.
    :type seed: int
    """
    random.seed(seed)
    np.random.seed(seed)

    if use_gpu and cp is not None:
        cp.random.seed(seed)


def tournament_selection(
    population, k=2, key=lambda ind: (ind.rank, -ind.crowding_distance)
):
    """
    Perform tournament selection on a population of individuals.

    This method randomly selects `k` individuals from the population and returns the best
    one according to the provided `key` function. By default, the key prioritizes individuals
    with lower rank and higher crowding distance, as used in NSGA-II.

    :param population: List of individuals to participate in the tournament.
    :type population: list
    :param k: Number of individuals participating in the tournament.
    :type k: int
    :param key: Function that returns a value used to compare individuals.
                The individual with the lowest value is selected.
    :type key: callable
    :return: Selected individual from the tournament.
    :rtype: Individual
    """
    contestants = random.sample(population, k)
    return min(contestants, key=key)


def random_choice(population):
    """
    Randomly select a single individual from a population.

    This function is useful for operations such as crossover or mutation
    that require parents to be chosen completely at random.

    :param population: List of individuals to select from.
    :type population: list
    :return: Randomly chosen individual.
    :rtype: Individual
    """
    return random.choice(population)
