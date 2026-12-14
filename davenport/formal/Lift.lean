import Init

/-!
Integer moments only. An index list is allowed to repeat a position.
The validity of the support as nonempty zero-sum blocks is separate.
-/
namespace Davenport.Lift

universe u
variable {α : Type u}

abbrev Row (α : Type u) := α → Bool
abbrev Term (α : Type u) := Int × Row α

def moment (J : List α) (ts : List (Term α)) : Int :=
  (ts.map fun t => if J.all t.2 then t.1 else 0).sum

def Identity (s : Nat) (ts : List (Term α)) : Prop :=
  ∀ J : List α, J.length ≤ s → moment J ts = if J.isEmpty then 1 else 0

def lifted (B : Row α) (ts : List (Term α)) : List (Term α) :=
  ts ++ [(1, B)] ++ ts.map (fun t => (-t.1, fun i => B i || t.2 i))

private theorem all_union (B E : Row α) (J : List α) :
    J.all (fun i => B i || E i) = (J.filter fun i => !(B i)).all E := by
  induction J with
  | nil => rfl
  | cons i J ih =>
    cases h : B i <;> simp only [List.all_cons, List.filter_cons, h, Bool.false_or,
      Bool.true_or, Bool.not_false, Bool.not_true, ite_true, Bool.false_eq_true,
      ite_false, Bool.true_and, ih]

private theorem all_iff_empty (B : Row α) (J : List α) :
    J.all B = (J.filter fun i => !(B i)).isEmpty := by
  induction J with
  | nil => rfl
  | cons i J ih => cases h : B i <;> simp [h, ih]

private theorem union_sum (B : Row α) (ts : List (Term α)) (J : List α) :
    moment J (ts.map (fun t => (-t.1, fun i => B i || t.2 i))) =
      -moment (J.filter fun i => !(B i)) ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    change (if J.all (fun i => B i || t.2 i) then -t.1 else 0) +
      moment J (ts.map (fun t => (-t.1, fun i => B i || t.2 i))) =
      -((if (J.filter fun i => !(B i)).all t.2 then t.1 else 0) +
        moment (J.filter fun i => !(B i)) ts)
    rw [all_union, ih]
    split <;> omega

/-- The inclusion-exclusion identity underlying the lift, with no disjointness needed. -/
theorem lifted_moment (B : Row α) (ts : List (Term α)) (J : List α) :
    moment J (lifted B ts) = moment J ts +
      (if (J.filter fun i => !(B i)).isEmpty then 1 else 0) -
      moment (J.filter fun i => !(B i)) ts := by
  have add : ∀ (a b : List (Term α)), moment J (a ++ b) = moment J a + moment J b := by
    intros
    unfold moment
    rw [List.map_append, List.sum_append_int]
  have single : moment J [(1, B)] = (if J.all B then 1 else 0) := by
    simp [moment]
  unfold lifted
  rw [add, add, single, all_iff_empty, union_sum]
  omega

private theorem vanishing (ts : List (Term α)) (J : List α) (i : α) (hi : i ∈ J)
    (hoff : ∀ t ∈ ts, t.2 i = false) : moment J ts = 0 := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    have ht : J.all t.2 = false := by
      cases h : J.all t.2 with
      | false => rfl
      | true =>
        have bad := List.all_eq_true.mp h i hi
        rw [hoff t (by simp)] at bad
        contradiction
    change (if J.all t.2 then t.1 else 0) + moment J ts = 0
    rw [ht, ih (by intro a ha; exact hoff a (by simp [ha]))]
    rfl

/-- Appending a disjoint row and subtracting its unions raises the moment order by one. -/
theorem lift_identity (s : Nat) (B : Row α) (ts : List (Term α))
    (hI : Identity s ts)
    (hd : ∀ t ∈ ts, ∀ i, B i = true → t.2 i = false) :
    Identity (s + 1) (lifted B ts) := by
  intro J hlen
  rw [lifted_moment]
  by_cases hit : J.any B = true
  · obtain ⟨i, hi, hb⟩ := List.any_eq_true.mp hit
    have shorter : (J.filter fun i => !(B i)).length < J.length :=
      List.length_filter_lt_length_iff_exists.mpr ⟨i, hi, by simp [hb]⟩
    have ne : J.isEmpty = false := by
      cases J with
      | nil => cases hi
      | cons => rfl
    rw [vanishing ts J i hi (fun t ht => hd t ht i hb), hI _ (by omega), ne]
    simp only [Bool.false_eq_true, ite_false]
    omega
  · have same : (J.filter fun i => !(B i)) = J := by
      apply List.filter_eq_self.mpr
      intro i hi
      have hn : ¬ B i = true := fun h => hit (List.any_eq_true.mpr ⟨i, hi, h⟩)
      simp [hn]
    rw [same]
    omega

#print axioms lift_identity
end Davenport.Lift
