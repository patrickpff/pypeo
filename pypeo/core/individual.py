import numpy as np


class Individual:
    def __init__(self, x):
        self.x = np.array(x)
        self.f = None
        self.rank = None
        self.crowding_distance = 0.0
        self.domination_count = 0
        self.dominated_solutions = []

    def evaluate(self, problem):
        self.f = problem.evaluate(self.x)
