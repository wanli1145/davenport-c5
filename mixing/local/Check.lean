import Std
theorem oneSide : ∀ x n e q : Int, 0 ≤ x → x ≤ n →
    -n ≤ 2*e → 2*e ≤ n →
    (2*x ≤ n → e ≤ 0) → (n < 2*x → 0 ≤ e) →
    q = x - e → 0 ≤ q ∧ q ≤ n := by
  intro x n e q hx hn h1 h2 hl hu he
  omega
#print axioms oneSide
