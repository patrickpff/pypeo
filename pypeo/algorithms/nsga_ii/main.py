import numpy as np
try:
    import cupy as cp
except ImportError:
    cp = None
from pypeo.core.individual import Individual
from pypeo.core.utils.operators import uniform_crossover, gaussian_mutation
from pypeo.core.utils.random import tournament_selection, random_choice, set_seed
from pypeo.core.utils.sampling import uniform_random_sampling
from pypeo.core.utils.sorting import fast_non_dominated_sort
from pypeo.core.utils.metrics import crowding_distance

# ==================================
# NSGA-II Core
# ==================================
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
            seed=None
    ):
        """
        Initialize the NSGA-II algorithm.

        :param problem: Optimization problem object with evaluation and bounds.
        :param population_size: Number of individuals in the population.
        :param generations: Number of generations to evolve.
        :param crossover_prob: Probability of performing crossover.
        :param mutation_prob: Probability of mutating each variable.
        :param use_gpu: Whether to use GPU via CuPy (if available).
        :param seed: Optional seed for reproducibility.
        """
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
        Generate the initial population using uniform random sampling.

        :return: List of Individual instances evaluated on the problem.
        """
        return uniform_random_sampling(self.problem, self.N, xp=self.xp)
    
    def selection(self, population):
        """
        Select an individual from the population using tournament selection.

        :param population: Current population.
        :return: Selected Individual.
        """
        return tournament_selection(population)

    def run(self):
        """
        Execute the NSGA-II optimization process.

        :return: Final population after all generations.
        """
        # Initialize population
        P = self.initialize_population()

        for _ in range(self.generations):
            # Fast non-dominated sorting and crowding distance calculation
            fronts = fast_non_dominated_sort(P)
            for f in fronts:
                crowding_distance(f)

            # Create offspring population
            Q = []
            while len(Q) < self.N:
                p1 = self.selection(P)
                p2 = self.selection(P)

                # Crossover
                c1, c2 = uniform_crossover(p1.x, p2.x, crossover_prob=self.pc, xp=self.xp)

                # Mutation
                c1 = gaussian_mutation(c1, mutation_prob=self.pm, 
                                       lower=self.problem.lower_bounds, 
                                       upper=self.problem.upper_bounds, 
                                       xp=self.xp)
                c2 = gaussian_mutation(c2, mutation_prob=self.pm, 
                                       lower=self.problem.lower_bounds, 
                                       upper=self.problem.upper_bounds, 
                                       xp=self.xp)

                # Create individuals
                i1 = Individual(c1)
                i2 = Individual(c2)
                i1.evaluate(self.problem)
                i2.evaluate(self.problem)

                Q.extend([i1, i2])
            
            # Combine parent and offspring populations
            R = P + Q
            fronts = fast_non_dominated_sort(R)

            # Select the next generation
            P = []
            for front in fronts:
                crowding_distance(front)
                if len(P) + len(front) <= self.N:
                    P.extend(front)
                else:
                    front.sort(key=lambda ind: ind.crowding_distance, reverse=True)
                    P.extend(front[: self.N - len(P)])
                    break
        
        return P
