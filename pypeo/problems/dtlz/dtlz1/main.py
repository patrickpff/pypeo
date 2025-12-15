import numpy as np

class DTLZ1:
    """
    DTLZ1 multi-objective benchmark problem.

    This problem is part of the DTLZ test suite introduced by
    Deb et al. (2002) for evaluating multi-objective evolutionary
    algorithms.

    Decision variables are defined in the range [0, 1].

    Reference:
    Deb, K., Pratap, A., Agarwal, S., & Meyarivan, T. (2002).
    A fast and elitist multiobjective genetic algorithm: NSGA-II.
    IEEE Transactions on Evolutionary Computation.
    """

    def __init__(self, n_variables=7, n_objectives=3):
        """
        Initialize the DTLZ1 problem.

        :param n_variables: Number of decision variables.
                            Must satisfy n_variables >= n_objectives.
        :type n_variables: int
        :param n_objectives: Number of objectives.
        :type n_objectives: int
        """
        if n_variables < n_objectives:
            raise ValueError("n_variables must be >= n_objectives")

        self.name = "DTLZ1"
        self.n_variables = n_variables
        self.n_objectives = n_objectives

        self.lower_bounds = np.zeros(n_variables)
        self.upper_bounds = np.ones(n_variables)
    
    def evaluate(self, x):
        """
        Evaluate the objective functions for a decision vector.

        :param x: Decision vector.
        :type x: numpy.ndarray
        :return: Objective vector.
        :rtype: numpy.ndarray
        """
        x = np.asarray(x)

        if x.shape[0] != self.n_variables:
            raise ValueError("Invalid decision vector size")
        
        m = self.n_objectives
        n = self.n_variables

        # g(x)
        g = 100 * (
            k +
            np.sum(
                (x[m - 1:] - 0.5) ** 2 -
                np.cos(20 * np.pi * (x[m - 1:] - 0.5))
            )
        )

        f = np.zeros(m)

        for i in range(m):
            f[i] = 0.5 * (1 + g)

            for j in range(m - i - 1):
                f[i] *= x[j]

            if i > 0:
                f[i] *= (1 - x[m - i - 1])

        return f