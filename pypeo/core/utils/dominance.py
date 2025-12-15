def dominates(f_p, f_q):
    """
    Check whether one solution dominates another.

    A solution p dominates q if p is no worse than q in all objectives
    and strictly better in at least one objective.

    :param f_p: Objective values of solution p.
    :type f_p: iterable of float
    :param f_q: Objective values of solution q.
    :type f_q: iterable of float
    :return: True if p dominates q, False otherwise.
    :rtype: bool
    """
    return all(fp <= fq for fp, fq in zip(f_p, f_q)) and \
            any (fp < fq for fp, fq in zip (f_p, f_q))