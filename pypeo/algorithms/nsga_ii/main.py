import numpy as np

try:
    import cupy as cp
except ImportError:
    cp = None

from pypeo.core.individual import Individual
from pypeo.core.utils.metrics import crowding_distance
from pypeo.core.utils.operators import (
    gaussian_mutation,
    uniform_crossover,
)
from pypeo.core.utils.random import (
    set_seed,
    tournament_selection,
)
from pypeo.core.utils.sampling import uniform_random_sampling
from pypeo.core.utils.sorting import fast_non_dominated_sort


class NSGAII:
    """
    NSGA-II algorithm for multi-objective optimization.
    """

    def __init__(
        self,
        problem,
        population_size=100,
        generations=200,
        crossover_prob=0.9,
        mutation_prob=0.1,
        use_gpu=False,
        seed=None,
    ):
        self.problem = problem
        self.N = population_size
        self.generations = generations
        self.pc = crossover_prob
        self.pm = mutation_prob
        self.use_gpu = use_gpu

        self.xp = cp if use_gpu and cp is not None else np

        if seed is not None:
            set_seed(seed, use_gpu=use_gpu)

    def initialize_population(self):
        """
        Generate and evaluate the initial population.
        """
        return uniform_random_sampling(
            self.problem,
            self.N,
            xp=self.xp,
        )

    def selection(self, population):
        """
        Select an individual using tournament selection.
        """
        return tournament_selection(population)

    def run(self):
        """
        Execute NSGA-II.

        Returns:
            list[Individual]: Final population.
        """

        # ==================================
        # Initial population
        # ==================================

        P = self.initialize_population()

        # ==================================
        # Evolution
        # ==================================

        for _ in range(self.generations):

            # ------------------------------
            # Rank current population
            # ------------------------------

            fronts = fast_non_dominated_sort(P)

            for front in fronts:
                crowding_distance(front)

            # ------------------------------
            # Create offspring
            # ------------------------------

            Q = []

            while len(Q) < self.N:

                p1 = self.selection(P)
                p2 = self.selection(P)

                # Crossover
                c1, c2 = uniform_crossover(
                    p1.x,
                    p2.x,
                    crossover_prob=self.pc,
                    xp=self.xp,
                )

                # Mutation
                c1 = gaussian_mutation(
                    c1,
                    mutation_prob=self.pm,
                    lower=self.problem.lower_bounds,
                    upper=self.problem.upper_bounds,
                    xp=self.xp,
                )

                c2 = gaussian_mutation(
                    c2,
                    mutation_prob=self.pm,
                    lower=self.problem.lower_bounds,
                    upper=self.problem.upper_bounds,
                    xp=self.xp,
                )

                # Create offspring
                i1 = Individual(c1)
                i2 = Individual(c2)

                # Evaluate offspring
                i1.evaluate(self.problem)
                i2.evaluate(self.problem)

                Q.append(i1)

                if len(Q) < self.N:
                    Q.append(i2)

            # ------------------------------
            # Combine parents + offspring
            # ------------------------------

            R = P + Q

            fronts = fast_non_dominated_sort(R)

            # ------------------------------
            # Build next population
            # ------------------------------

            P = []

            for front in fronts:

                crowding_distance(front)

                # Entire front fits
                if len(P) + len(front) <= self.N:
                    P.extend(front)

                # Only part of front fits
                else:
                    front.sort(
                        key=lambda ind: ind.crowding_distance,
                        reverse=True,
                    )

                    remaining = self.N - len(P)

                    P.extend(front[:remaining])

                    break

        return P
