import numpy as np

from pypeo.core.individual import Individual


def uniform_random_sampling(problem, n, rng=None, xp=np):
    """
    Generate an initial population using uniform random sampling.

    :param problem: Problem object with bounds and evaluate().
    :param n: Number of individuals.
    :param rng: Random generator (optional).
    :param xp: Numerical library (numpy or cupy).
    :return: List of Individual instances.
    """
    if rng is None:
        rng = xp.random.default_rng()

    population = []

    for _ in range(n):
        x = xp.array(
            rng.uniform(
                low=problem.lower_bounds,
                high=problem.upper_bounds,
                size=problem.n_variables,
            )
        )

        ind = Individual(x)
        ind.evaluate(problem)
        population.append(ind)

    return population
