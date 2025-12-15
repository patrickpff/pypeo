from pypeo.core.utils.dominance import dominates

def fast_non_dominated_sort(population):
    """
    Perform fast non-dominated sorting on a population.

    This function implements the non-dominated sorting procedure
    described in Deb et al. (2002) for NSGA-II. It assigns a Pareto
    rank to each individual and groups them into successive fronts.

    Each individual in the population is expected to have:
    - an objective vector accessible for dominance comparison
    - attributes `domination_count`, `dominated_solutions`, and `rank`

    :param population: List of individuals to be sorted.
    :type population: list
    :return: List of Pareto fronts, where each front is a list of individuals.
    :rtype: list[list]
    """
    fronts =[[]]

    for p in population:
        p.domination_count = 0
        p.dominated_solutions = []

        for q in population:
            if dominates(p, q):
                p.dominated_solutions.append(q)
            elif dominates(q, p):
                p.domination_count += 1
        
        if p.domination_count == 0:
            p.rank = 0
            fronts[0].append(p)
    
    i = 0
    while fronts[i]:
        next_front = []
        for p in fronts[i]:
            for p in p.dominated_solutions:
                q.domination_count -= 1
                if q.domination_count == 0:
                    q.rank = i + 1
                    next_front .append(q)
        i += 1
        fronts.append(next_front)
    
    return fronts[:-1]
