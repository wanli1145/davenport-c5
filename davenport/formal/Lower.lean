import Init

/-!
An explicit sequence in a product of three cyclic groups.
Entries are nonnegative lifts. Each coordinate sum is reduced modulo its
group order. List.Sublist selects positions and allows repeated values.
-/
namespace Davenport.Lower

abbrev Entry := Nat × Nat × Nat

def x (v : Entry) := v.1
def y (v : Entry) := v.2.1
def z (v : Entry) := v.2.2

def standard (m n k : Nat) : List Entry :=
  List.replicate (m - 1) (1, 0, 0) ++
  List.replicate (n - 1) (0, 1, 0) ++
  List.replicate (k - 1) (0, 0, 1)

def ZeroSum (m n k : Nat) (s : List Entry) : Prop :=
  (s.map x).sum % m = 0 ∧ (s.map y).sum % n = 0 ∧ (s.map z).sum % k = 0

theorem standard_length (m n k : Nat) (hm : 0 < m) (hn : 0 < n) (hk : 0 < k) :
    (standard m n k).length = m + n + k - 3 := by
  simp only [standard, List.length_append, List.length_replicate]
  omega

private theorem sub_sum {u v : List Nat} (hs : u.Sublist v) : u.sum ≤ v.sum := by
  induction hs with
  | slnil => exact Nat.le_refl 0
  | cons a hs ih => rw [List.sum_cons]; omega
  | cons_cons a hs ih => rw [List.sum_cons, List.sum_cons]; omega

private theorem unit_length (u : List Entry) (h : ∀ v ∈ u, x v + y v + z v = 1) :
    u.length = (u.map x).sum + (u.map y).sum + (u.map z).sum := by
  induction u with
  | nil => rfl
  | cons a u ih =>
    have ha := h a (List.mem_cons_self ..)
    have hu := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    omega

/-- No nonempty subsequence can sum to zero in all three coordinates. -/
theorem standard_free (m n k : Nat) (hm : 0 < m) (hn : 0 < n) (hk : 0 < k)
    (u : List Entry) (hs : u.Sublist (standard m n k)) (hne : u ≠ []) :
    ¬ ZeroSum m n k u := by
  have hx := sub_sum (hs.map x)
  have hy := sub_sum (hs.map y)
  have hz := sub_sum (hs.map z)
  simp [standard, List.sum_replicate_nat, x, y, z] at hx hy hz
  have hlen := unit_length u (by
    intro v hv
    have hv' := hs.subset hv
    simp only [standard, List.mem_append, List.mem_replicate] at hv'
    rcases hv' with ((⟨_, rfl⟩ | ⟨_, rfl⟩) | ⟨_, rfl⟩) <;> rfl)
  rintro ⟨h₁, h₂, h₃⟩
  rw [Nat.mod_eq_of_lt (by omega)] at h₁
  rw [Nat.mod_eq_of_lt (by omega)] at h₂
  rw [Nat.mod_eq_of_lt (by omega)] at h₃
  apply hne
  apply List.length_eq_zero_iff.mp
  omega

/-- The witness has length exactly one below the claimed threshold.
    Primality and the ordering of the exponents are not needed for this bound. -/
theorem mixed_witness (p a b c : Nat) (hp : 0 < p) :
    let m := 5 * p^a
    let n := 5 * p^b
    let k := 5 * p^c
    let s := standard m n k
    s.length + 1 = 5 * (p^a + p^b + p^c) - 2 ∧
    ∀ u, u.Sublist s → u ≠ [] → ¬ ZeroSum m n k u := by
  have ha := Nat.pow_pos hp (n := a)
  have hb := Nat.pow_pos hp (n := b)
  have hc := Nat.pow_pos hp (n := c)
  dsimp only
  constructor
  · rw [standard_length _ _ _ (by omega) (by omega) (by omega)]
    omega
  · exact standard_free _ _ _ (by omega) (by omega) (by omega)

/-- Any positive-length threshold with the universal zero-sum property
    must be at least the proposed value. Take a prefix to test shorter lengths. -/
theorem mixed_lower_bound (p a b c L : Nat) (hp : 0 < p)
    (hL : ∀ s : List Entry, s.length = L →
      ∃ u, u.Sublist s ∧ u ≠ [] ∧ ZeroSum (5*p^a) (5*p^b) (5*p^c) u) :
    5 * (p^a + p^b + p^c) - 2 ≤ L := by
  let s := standard (5*p^a) (5*p^b) (5*p^c)
  obtain ⟨hlen, hfree⟩ := mixed_witness p a b c hp
  change s.length + 1 = _ at hlen
  apply Nat.le_of_not_lt
  intro hshort
  have le : L ≤ s.length := by omega
  obtain ⟨u, hu, nonempty, hz⟩ := hL (s.take L)
    (by rw [List.length_take, Nat.min_eq_left le])
  exact hfree u (hu.trans (List.take_sublist ..)) nonempty hz

#print axioms mixed_lower_bound
#print axioms standard_length
#print axioms standard_free
#print axioms mixed_witness
end Davenport.Lower
