import numpy as np

def random_sampling(problem, n, rng=None):
    """
    Generate an initial population using uniform random sampling.

    Decision variables are sampled uniformly within the problem bounds
    and evaluated using the problem's objective function.

    :param problem: Optimization problem definition containing bounds
                    and an evaluation method.
    :type problem: object
    :param n: Number of individuals to generate.
    :type n: int
    :param rng: NumPy random number generator. If None, a default
                generator is created.
    :type rng: numpy.random.Generator, optional
    :return: List of sampled individuals containing decision variables
             and objective values.
    :rtype: list[dict]
    """
    if rng is None:
        rng = np.random.default_rng()

    population = []

    for _ in range(n):
        x = rng.uniform(
            low=problem.lower_bounds,
            high=problem.upper_bounds,
            size=problem.n_variables
        )

        f = problem.evaluate(x)

        population.append({
            "x": x,
            "f": f
        })
    
    return population
