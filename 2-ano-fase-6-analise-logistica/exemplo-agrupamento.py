"""Exemplo didático de agrupamento, com pontos fictícios em um plano cartesiano."""

from collections import Counter
from math import dist
from random import Random
from statistics import mean, pstdev

POINTS = (
    (1, 2), (2, 2), (1, 3), (2, 3),
    (12, 10), (13, 10), (12, 11), (13, 11),
    (22, 2), (23, 2), (22, 3), (23, 3),
)


def standardize(points):
    columns = tuple(zip(*points))
    means = [mean(column) for column in columns]
    scales = [pstdev(column) or 1.0 for column in columns]
    return [tuple((v - m) / s for v, m, s in zip(point, means, scales))
            for point in points]


def fit_kmeans(points, k, restarts=20):
    rng = Random(42)
    best = None
    for _ in range(restarts):
        centers = rng.sample(points, k)
        for _ in range(100):
            labels = [min(range(k), key=lambda j: dist(p, centers[j]))
                      for p in points]
            if len(set(labels)) != k:
                break
            groups = [[p for p, label in zip(points, labels) if label == j]
                      for j in range(k)]
            new_centers = [tuple(map(mean, zip(*group))) for group in groups]
            if new_centers == centers:
                inertia = sum(dist(p, centers[label]) ** 2
                              for p, label in zip(points, labels))
                if best is None or inertia < best[0]:
                    best = (inertia, labels)
                break
            centers = new_centers
    if best is None:
        raise RuntimeError(f"Nenhum agrupamento válido com k={k}.")
    return best


def silhouette(points, labels):
    groups = sorted(set(labels))
    if not 2 <= len(groups) < len(points):
        raise ValueError("A silhueta exige ao menos dois grupos válidos.")
    scores = []
    for i, (point, label) in enumerate(zip(points, labels)):
        same = [dist(point, other) for j, (other, group)
                in enumerate(zip(points, labels)) if group == label and j != i]
        if not same:
            scores.append(0.0)
            continue
        a = mean(same)
        b = min(mean(dist(point, other) for other, group in zip(points, labels)
                     if group == candidate)
                for candidate in groups if candidate != label)
        scores.append((b - a) / max(a, b) if max(a, b) else 0.0)
    return mean(scores)


def main():
    points = standardize(POINTS)
    results = []
    for k in range(2, 6):
        inertia, labels = fit_kmeans(points, k)
        score = silhouette(points, labels)
        results.append((k, inertia, score, labels))
        print(f"k={k} | inércia={inertia:.4f} | silhueta={score:.4f}")
    k, _, score, labels = max(results, key=lambda item: item[2])
    print(f"Melhor silhueta no exemplo: k={k}; tamanho dos grupos: "
          f"{sorted(Counter(labels).values())}.")
    return k, score


if __name__ == "__main__":
    main()
