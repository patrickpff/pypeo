import random
import numpy as np

def uniform_crossover(p1, p2, crossover_prob=0.9, xp=np):
    """
    Perform uniform crossover between two parent vectors.

    :param p1: Parent 1 vector.
    :type p1: array-like
    :param p2: Parent 2 vector.
    :type p2: array-like
    :param crossover_prob: Probability of performing crossover.
    :type crossover_prob: float
    :param xp: Numerical library to use (numpy or cupy).
    :type xp: module
    :return: Two child vectors.
    :rtype: tuple
    """
    if xp.random.random() > crossover_prob:
        return p1.copy(), p2.copy()
    
    alpha = xp.random.random()
    c1 = alpha * p1 + (1 - alpha) * p2
    c2 = alpha * p2 + (1 - alpha) * p1

    return c1, c2

def gaussian_mutation(x, mutation_prob=0.1, lower=None, upper=None, sigma=0.1, xp=np):
    """
    Perform Gaussian mutation on a vector of decision variables.

    :param x: Input vector.
    :param mutation_prob: Probability of mutating each variable.
    :param lower: Lower bounds.
    :param upper: Upper bounds.
    :param sigma: Standard deviation of Gaussian noise.
    :param xp: Numerical library to use (numpy or cupy).
    :return: Mutated vector.
    """
    x_new = xp.array(x)
    for i in range(len(x_new)):
        if random.random() < mutation_prob:
            x_new[i] += xp.random.normal(0, sigma)
    
    if lower is not None and upper is not None:
        x_new = xp.clip(x_new, lower, upper)

    return x_new