from pypeo.algorithms.nsga_ii.main import NSGAII
from pypeo.problems.dtlz.dtlz1.main import DTLZ1
from pypeo.visualization.plot import plot_population

"""
Test runner for NSGA-II on the DTLZ1 problem.
This script sets up and runs the NSGA-II algorithm on the DTLZ1 problem,
and prints the final population's decision variables and objective values.
"""


def run_nsga_ii_dtlz1():
    # 1. Create the problem
    problem = DTLZ1(n_variables=7, n_objectives=3)

    # 2. Create the algorithm
    algorithm = NSGAII(
        problem=problem,
        population_size=100,
        generations=200,
        crossover_prob=0.9,
        mutation_prob=0.1,
        use_gpu=False,
        seed=42,
    )

    # 3. Execute
    result = algorithm.run()

    # 4. Return the final population
    return result


if __name__ == "__main__":
    population = run_nsga_ii_dtlz1()

    plot_population(population)

    print(f"Final population size: {len(population)}")

    for individual in population[:5]:
        print("X:", individual.x)
        print("F:", individual.f)
        print()
