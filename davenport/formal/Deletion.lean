import Init

/-!
Changing a deleted position preserves every signed integer moment up to order t.
Rows are Boolean functions and lists of positions may contain repetitions.
The group-valued support condition is separate: in a zero-sum ambient sequence,
complementation takes a nonempty proper zero-sum block to another such block.
-/
namespace Davenport.Deletion

universe u
variable {α : Type u}

abbrev Row (α : Type u) := α → Bool
abbrev Term (α : Type u) := Int × Row α

def moment (J : List α) (ts : List (Term α)) : Int :=
  (ts.map fun t => if J.all t.2 then t.1 else 0).sum

def Identity (t : Nat) (ts : List (Term α)) : Prop :=
  ∀ J : List α, J.length ≤ t → moment J ts = if J.isEmpty then 1 else 0

def orient (t : Nat) (j : α) (b : Term α) : Term α :=
  if b.2 j then ((-1 : Int)^t * b.1, fun i => !(b.2 i)) else b

/-- The weighted sum of rows containing K and avoiding J. -/
private def mixed (K J : List α) (ts : List (Term α)) : Int :=
  (ts.map fun b => if K.all b.2 && J.all (fun i => !(b.2 i)) then b.1 else 0).sum

private theorem expand (K J : List α) (i : α) (ts : List (Term α)) :
    mixed K (i :: J) ts = mixed K J ts - mixed (K ++ [i]) J ts := by
  induction ts with
  | nil => rfl
  | cons b ts ih =>
    change (if K.all b.2 && (i :: J).all (fun p => !(b.2 p)) then b.1 else 0)
        + mixed K (i :: J) ts =
      (if K.all b.2 && J.all (fun p => !(b.2 p)) then b.1 else 0) + mixed K J ts -
      ((if (K ++ [i]).all b.2 && J.all (fun p => !(b.2 p)) then b.1 else 0)
        + mixed (K ++ [i]) J ts)
    rw [ih, List.all_cons, List.all_append]
    cases h : b.2 i <;> simp [h] <;> omega

/-- All lower-degree terms vanish because the required positions include j.
    The top-degree term of the product of complements has sign (-1)^|J|. -/
private theorem top (t : Nat) (ts : List (Term α)) (hI : Identity t ts)
    (j : α) (K J : List α) (h : K.length + J.length ≤ t) :
    mixed (j :: K) J ts = (-1 : Int)^J.length * moment (j :: (K ++ J)) ts := by
  induction J generalizing K with
  | nil => simp [mixed, moment]
  | cons i J ih =>
    rw [List.length_cons] at h
    have zero : moment (j :: (K ++ J)) ts = 0 := by
      apply hI (j :: (K ++ J))
      simp only [List.length_cons, List.length_append]
      omega
    rw [expand, ih K (by omega), zero, Int.mul_zero, List.cons_append,
      ih (K ++ [i]) (by simp only [List.length_append, List.length_cons, List.length_nil]; omega),
      List.append_assoc, List.singleton_append, List.length_cons, Int.pow_succ,
      Int.mul_neg_one, Int.neg_mul, Int.zero_sub]

private theorem change_moment (t : Nat) (j : α) (J : List α) (ts : List (Term α)) :
    moment J (ts.map (orient t j)) =
      moment J ts - moment (j :: J) ts + (-1 : Int)^t * mixed [j] J ts := by
  induction ts with
  | nil => simp [moment, mixed]
  | cons b ts ih =>
    change (if J.all (orient t j b).2 then (orient t j b).1 else 0) +
      moment J (ts.map (orient t j)) =
      ((if J.all b.2 then b.1 else 0) + moment J ts) -
      ((if (j :: J).all b.2 then b.1 else 0) + moment (j :: J) ts) +
      (-1 : Int)^t * ((if [j].all b.2 && J.all (fun i => !(b.2 i)) then b.1 else 0) +
        mixed [j] J ts)
    rw [ih, Int.mul_add]
    cases hj : b.2 j <;> cases h : J.all (fun i => !(b.2 i)) <;>
      simp [orient, hj, h] <;> omega

private theorem sign_sq (t : Nat) : (-1 : Int)^t * (-1 : Int)^t = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Int.pow_succ, Int.mul_neg_one, Int.neg_mul_neg, ih]

/-- The change of deletion is valid over the integers, at every order.
    No given deleted position is needed in the moment hypothesis. -/
theorem change_deletion (t : Nat) (ts : List (Term α)) (hI : Identity t ts) (j : α) :
    Identity t (ts.map (orient t j)) ∧ (∀ b ∈ ts.map (orient t j), b.2 j = false) := by
  constructor
  · intro J h
    rw [change_moment, hI J h, top t ts hI j [] J (by simpa using h), List.nil_append]
    by_cases eq : J.length = t
    · rw [eq, ← Int.mul_assoc, sign_sq, Int.one_mul]
      omega
    · have zero : moment (j :: J) ts = 0 := by
        apply hI (j :: J)
        rw [List.length_cons]
        omega
      rw [zero, Int.mul_zero, Int.mul_zero]
      omega
  · intro b hb
    obtain ⟨x, _, rfl⟩ := List.mem_map.mp hb
    cases hj : x.2 j <;> simp [orient, hj]

#print axioms change_deletion
end Davenport.Deletion
