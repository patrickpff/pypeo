def crowding_distance(self, front):
    if not front:
        return
    
    m = len(front[0].f)
    for ind in front:
        ind.crowding_distance = 0.0
    
    for i in range(m):
        front.sort(key=lambda x: x.f[i])
        front[0].crowding_distance =front[-1].crowding_distance = float("inf")
        f_min = front[0].f[i]
        f_max = front[-1].f[i]

        if f_max == f_min:
            continue

        for j in range(1, len(front) - 1):
            front[j].crowding_distance += (
                (front[j + 1].f[i] - front[j - 1].f[i]) / (f_max - f_min)
            )
