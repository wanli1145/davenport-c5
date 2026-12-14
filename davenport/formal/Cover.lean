import Init

/-!
Integer certificate for the one-position moments after deletion.
Each Boolean row is one occurrence of a block. A list permits repeated rows.
The zero-sum and properness hypotheses are independent of the moment calculation.
-/

namespace Davenport.Cover

universe u
variable {α : Type u}

abbrev Row (α : Type u) := α → Bool
abbrev Term (α : Type u) := Int × Row α

/-- Negate the coefficient and complement the row if it contains the deleted position. -/
def orient (j : α) (b : Row α) : Term α :=
  if b j then (-1, fun i => !(b i)) else (1, b)

def total (ts : List (Term α)) : Int :=
  (ts.map Prod.fst).sum

def moment (i : α) (ts : List (Term α)) : Int :=
  (ts.map fun t => if t.2 i then t.1 else 0).sum

theorem total_eq (j : α) (bs : List (Row α)) :
    total (bs.map (orient j)) =
      (bs.length : Int) - 2 * (bs.countP (fun b => b j) : Int) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    change (orient j b).1 + total (bs.map (orient j)) = _
    rw [ih, List.length_cons, List.countP_cons]
    cases hj : b j <;> simp [orient, hj] <;> omega

theorem moment_eq (i j : α) (bs : List (Row α)) :
    moment i (bs.map (orient j)) =
      (bs.countP (fun b => b i) : Int) - (bs.countP (fun b => b j) : Int) := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    change (if (orient j b).2 i then (orient j b).1 else 0) +
      moment i (bs.map (orient j)) = _
    rw [ih, List.countP_cons, List.countP_cons]
    cases hj : b j <;> cases hi : b i <;> simp [orient, hj, hi] <;> omega

/-- A (2r+1)-row r-fold cover gives total weight one, zero first moments,
    and rows avoiding the deleted position, for every choice of that position. -/
theorem odd_cover (bs : List (Row α)) (r : Nat)
    (hlen : bs.length = 2*r + 1)
    (hcover : ∀ i, bs.countP (fun b => b i) = r) (j : α) :
    total (bs.map (orient j)) = 1 ∧
    (∀ i, moment i (bs.map (orient j)) = 0) ∧
    (∀ t ∈ bs.map (orient j), t.2 j = false) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [total_eq, hlen, hcover]
    omega
  · intro i
    rw [moment_eq, hcover, hcover]
    omega
  · intro t ht
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp ht
    cases hj : b j <;> simp [orient, hj]

#print axioms odd_cover
end Davenport.Cover
