import itertools
import numpy as np
from scipy.optimize import linear_sum_assignment

def test_karaka_uniqueness(n_words=6):
    """
    Worst-case adversarial tie test for Kāraka-CSP objective:
    All n_words words share identical compatibility M_yogyata=1 for all 6 kāraka roles,
    identical pragmatic intent v_{i,j}=0, and equidistant proximity d(i,v)=1.
    Compares the symmetric baseline penalty vs. the base-(N_words+1) positional tie-breaker.
    """
    assert n_words == 6, "Exhaustive non-zero permutation check assumes full-rank n_words == 6"
    eps = 1e-5
    d_iv = 1.0
    w_canon = np.array([0, 1, 2, 3, 4, 5, 6], dtype=np.float64)

    delta_old = 1e-2
    delta_new = 0.5 / (n_words * ((n_words + 1) ** 5))

    def score_assignment(perm_roles, patched=False):
        total = 0.0
        for i_idx, j in enumerate(perm_roles, start=1):
            if j == 0:
                continue
            if not patched:
                pen = eps * (d_iv + delta_old * i_idx)
            else:
                pen = eps * (d_iv + delta_new * i_idx * ((n_words + 1) ** (j - 1)))
            total += w_canon[j] - pen
        return total

    roles_pool = list(range(1, 7))
    old_scores = {}
    new_scores = {}
    for perm in itertools.permutations(roles_pool, min(n_words, 6)):
        old_scores[perm] = score_assignment(perm, patched=False)
        new_scores[perm] = score_assignment(perm, patched=True)

    max_old = max(old_scores.values())
    max_new = max(new_scores.values())
    opt_old = [p for p, s in old_scores.items() if abs(s - max_old) < 1e-12]
    opt_new = [p for p, s in new_scores.items() if abs(s - max_new) < 1e-15]

    cost = np.zeros((n_words, 6 + n_words), dtype=np.float64)
    for i in range(n_words):
        i_idx = i + 1
        for j in range(1, 7):
            pen = eps * (d_iv + delta_new * i_idx * ((n_words + 1) ** (j - 1)))
            cost[i, j - 1] = -(w_canon[j] - pen)
    _, col_ind = linear_sum_assignment(cost)
    hungarian_perm = tuple(int(c + 1) if c < 6 else 0 for c in col_ind)

    print(f"[*] Adversarial N_words={n_words} syncretic test:")
    print(f"    Old objective optimal ties:     {len(opt_old)} tied optima (H > 0 -> FAILS uniqueness)")
    print(f"    Patched objective optimal ties: {len(opt_new)} unique optimum (H = 0)")
    print(f"    Patched argmax == Hungarian:    {opt_new[0] == hungarian_perm} -> {hungarian_perm}")
    assert len(opt_old) > 1
    assert len(opt_new) == 1
    assert opt_new[0] == hungarian_perm

if __name__ == "__main__":
    test_karaka_uniqueness(n_words=6)
