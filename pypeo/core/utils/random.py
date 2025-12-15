import random
import nympy as np

def set_seed(seed):
    """
    Set the global random seed for Python and NumPy.

    This function ensures reproducibility by synchronizing the random
    number generators used by the standard library and NumPy.

    :param seed: Integer value used to initialize the random number generators.
    :type seed: int
    """
    random.seed(seed)
    np.random.seed(seed)