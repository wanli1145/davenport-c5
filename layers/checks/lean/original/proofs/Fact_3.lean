import Lean
import Std

set_option autoImplicit false
set_option Elab.async false
open Lean Elab Command

private def allowedSyntax : List String := ["null", "group", "num", "fieldIdx", "hygieneInfo", "choice", "coeNotation", "patternIgnore", "token.«⊢»", "Lean.explicitBinders", "Lean.unbracketedExplicitBinders", "Lean.binderIdent", "Lean.cdot", "Lean.cdotTk", "Lean.calcTactic", "Lean.calcSteps", "Lean.calcFirstStep", "Lean.calcStep", "Lean.«binderPred∈_»", "«term_=_»", "«term_≠_»", "«term_+_»", "«term_-_»", "«term_*_»", "«term_/_»", "«term_%_»", "«term_^_»", "«term_<_»", "«term_≤_»", "«term_>_»", "«term_≥_»", "«term_∧_»", "«term_∨_»", "«term¬_»", "«term_↔_»", "«term∃_,_»", "«term_∣_»", "«term-_»", "«term|___|»", "«term_⁻¹»", "«term_≡_[MOD_]»", "«term_≡_[ZMOD_]»", "«term_==_»", "«term_++_»", "«term[_]»", "«term_∈_»", "«term_∉_»", "«term∅»", "«term{_}»", "«term_∪_»", "«term_∩_»", "«term_⊆_»", "«term_×_»", "termℕ", "termℤ", "termℚ", "termℝ", "termℂ", "«tacticBy_cases_:_»", "BigOperators.bigsum", "BigOperators.bigprod", "BigOperators.bigOpBinders", "BigOperators.bigOpBinder", "Mathlib.Meta.SetNotationForOrder.subsetStx'", "Mathlib.Meta.SetNotationForOrder.unionStx'", "Mathlib.Meta.SetNotationForOrder.interStx'", "Mathlib.Tactic.RingNF.ring", "Mathlib.Tactic.RingNF.ringNF", "Mathlib.Tactic.normNum", "Mathlib.Tactic.nlinarith", "Mathlib.Tactic.linarithArgsRest", "Mathlib.Tactic.linarith", "Mathlib.Tactic.Positivity.positivity", "Mathlib.Tactic.FieldSimp.fieldSimp", "Mathlib.Tactic.GCongr.gcongr", "Aesop.Frontend.Parser.aesopTactic", "Mathlib.Tactic.useSyntax", "Mathlib.Tactic.Tauto.tauto", "Mathlib.Tactic.Abel.abel", "Batteries.Tactic.byContra", "Mathlib.Tactic.Push.push_neg", "Mathlib.Tactic.splitIfs", "Lean.Parser.Term.forall", "Lean.Parser.Term.typeSpec", "Lean.Parser.Term.arrow", "Lean.Parser.Term.explicitBinder", "Lean.Parser.Term.implicitBinder", "Lean.Parser.Term.instBinder", "Lean.Parser.Term.prop", "Lean.Parser.Term.type", "Lean.Parser.Term.paren", "Lean.Parser.Term.hygienicLParen", "Lean.Parser.Term.app", "Lean.Parser.Term.proj", "Lean.Parser.Term.anonymousCtor", "Lean.Parser.Term.fun", "Lean.Parser.Term.basicFun", "Lean.Parser.Term.byTactic", "Lean.Parser.Term.byTactic'", "Lean.Parser.Term.hole", "Lean.Parser.Term.syntheticHole", "Lean.Parser.Term.typeAscription", "Lean.Parser.Term.letConfig", "Lean.Parser.Term.letDecl", "Lean.Parser.Term.letIdDecl", "Lean.Parser.Term.letId", "Lean.Parser.Term.sufficesDecl", "Lean.Parser.Term.show", "Lean.Parser.Term.fromTerm", "Lean.Parser.Term.namedArgument", "Lean.Parser.Term.explicit", "Lean.Parser.Term.structInst", "Lean.Parser.Term.structInstFields", "Lean.Parser.Term.structInstField", "Lean.Parser.Term.structInstLVal", "Lean.Parser.Term.optEllipsis", "Lean.Parser.Tactic.tacticSeq", "Lean.Parser.Tactic.tacticSeq1Indented", "Lean.Parser.Tactic.tacticSeqBracketed", "Lean.Parser.Tactic.intro", "Lean.Parser.Tactic.intros", "Lean.Parser.Tactic.apply", "Lean.Parser.Tactic.exact", "Lean.Parser.Tactic.simp", "Lean.Parser.Tactic.optConfig", "Lean.Parser.Tactic.simpLemma", "Lean.Parser.Tactic.rwSeq", "Lean.Parser.Tactic.rwRuleSeq", "Lean.Parser.Tactic.rwRule", "Lean.Parser.Tactic.location", "Lean.Parser.Tactic.locationWildcard", "Lean.Parser.Tactic.locationHyp", "Lean.Parser.Tactic.locationType", "Lean.Parser.Tactic.simpa", "Lean.Parser.Tactic.simpaArgsRest", "Lean.Parser.Tactic.simpArgs", "Lean.Parser.Tactic.«tactic_<;>_»", "Lean.Parser.Tactic.constructor", "Lean.Parser.Tactic.tacticHave__", "Lean.Parser.Tactic.tacticLet__", "Lean.Parser.Tactic.tacticTrivial", "Lean.Parser.Tactic.tacticSuffices_", "Lean.Parser.Tactic.omega", "Lean.Parser.Tactic.induction", "Lean.Parser.Tactic.elimTarget", "Lean.Parser.Tactic.inductionAlts", "Lean.Parser.Tactic.inductionAlt", "Lean.Parser.Tactic.inductionAltLHS", "Lean.Parser.Tactic.tacticRfl", "Lean.Parser.Tactic.decide", "Lean.Parser.Tactic.cases", "Lean.Parser.Tactic.refine", "Lean.Parser.Tactic.simpStar", "Lean.Parser.Tactic.subst", "Lean.Parser.Tactic.contradiction", "Lean.Parser.Tactic.assumption", "Lean.Parser.Tactic.first", "Lean.Parser.Tactic.simpAll", "Lean.Parser.Tactic.grind", "Lean.Parser.Tactic.rcases", "Lean.Parser.Tactic.rcasesPatLo", "Lean.Parser.Tactic.rcasesPatMed", "Lean.Parser.Tactic.rcasesPat.tuple", "Lean.Parser.Tactic.rcasesPat.one", "Lean.Parser.Tactic.left", "Lean.Parser.Tactic.right", "Lean.Parser.Tactic.renameI", "Lean.Parser.Tactic.tacticExact_mod_cast_", "Lean.Parser.Tactic.pushCast", "Lean.Parser.Tactic.tacticNorm_cast__", "Lean.Parser.Tactic.dsimp", "Lean.Parser.Tactic.classical", "Lean.Parser.Tactic.allGoals", "Lean.Parser.Tactic.tacticTry_", "Lean.Parser.Tactic.specialize", "Lean.Parser.Tactic.obtain", "Lean.Parser.Tactic.unfold", "Lean.Parser.Tactic.change", "Lean.Parser.Tactic.case", "Lean.Parser.Tactic.caseArg", "Lean.Parser.Tactic.simpArith", "Lean.Parser.Tactic.tacticRepeat_", "Lean.Parser.Tactic.paren", "Lean.Parser.Tactic.congr", "Lean.Parser.Tactic.exfalso", "Lean.Parser.Tactic.symm", "Lean.«term∀__,_»", "Lean.bracketedExplicitBinders", "termIfThenElse", "«term_&&_»", "«term_||_»", "Lean.Parser.Tactic.generalize", "Lean.Parser.Tactic.generalizeArg", "Lean.Parser.Tactic.rcasesPat.ignore", "Lean.Parser.Tactic.tacticExfalso", "Lean.Parser.Tactic.rintro", "Lean.Parser.Tactic.rintroPat.one"]

private partial def checkTree (stx : Syntax) (isStatement : Bool) : CommandElabM Unit := do
  if stx.isAtom || stx.isIdent then return
  let k := stx.getKind.toString
  if !allowedSyntax.contains k then throwError "unsupported syntax {k}"
  if isStatement && ["Lean.Parser.Term.byTactic", "Lean.Parser.Term.byTactic'",
      "Lean.Parser.Term.hole", "Lean.Parser.Term.syntheticHole"].contains k then
    throwError "no tactics or holes in a statement"
  for arg in stx.getArgs do checkTree arg isStatement

private def readTerm (s : String) (isStatement : Bool) : CommandElabM (TSyntax `term) := do
  match Parser.runParserCategory (← getEnv) `term s with
  | .error e => throwError "cannot parse term: {e}"
  | .ok stx =>
    checkTree stx isStatement
    return ⟨stx⟩

private def certify (name : Name) (statement proof : String) : CommandElabM Unit := do
  let t ← readTerm statement true
  let p ← readTerm proof false
  let n := mkIdent name
  elabCommand (← `(theorem $n : ($t : Prop) := $p))
  let env ← getEnv
  let some (.thmInfo info) := env.checked.get.find? name | throwError "no kernel theorem"
  for ax in ← collectAxioms name do
    unless [`propext, `Classical.choice, `Quot.sound].contains ax do
      throwError "unapproved axiom {ax}"
  -- Follow auxiliary declarations generated by tactics. Stop at the first
  -- research theorem or imported constant on each path.
  let mut seen : NameSet := {}
  let mut todo := info.value.getUsedConstants.toList ++ info.type.getUsedConstants.toList
  let mut deps : Array String := #[]
  repeat
    let x :: xs := todo | break
    todo := xs
    if seen.contains x then continue
    seen := seen.insert x
    if (env.getModuleIdxFor? x).isSome || (x.isAtomic && x.toString.startsWith "fact_") then
      deps := deps.push x.toString
    else if let some c := env.checked.get.find? x then
      todo := c.getUsedConstantsAsSet.toList ++ todo
  logInfo m!"constants {name}: {(toJson deps).compress}"

run_cmd certify `research_goal "∀ a b c : Nat, 2 ≤ a → 0 < b → 0 < c → a ∣ b → b ∣ c → ∃ s : List (Nat × Nat × Nat), s.length = a+b+c-3 ∧ ¬ (∃ u : List (Nat × Nat × Nat), u.Sublist s ∧ u ≠ List.nil ∧ (u.map (fun v => v.1)).sum % a = 0 ∧ (u.map (fun v => v.2.1)).sum % b = 0 ∧ (u.map (fun v => v.2.2)).sum % c = 0)" "by\n  intro a b c ha hb hc hab hbc\n  let e₁ : Nat × Nat × Nat := ⟨1,0,0⟩\n  let e₂ : Nat × Nat × Nat := ⟨0,1,0⟩\n  let e₃ : Nat × Nat × Nat := ⟨0,0,1⟩\n  let s := List.replicate (a-1) e₁ ++ List.replicate (b-1) e₂ ++ List.replicate (c-1) e₃\n  refine ⟨s, ?_, ?_⟩\n  case refine_1 =>\n    simp only [s, List.length_append, List.length_replicate]\n    omega\n  case refine_2 =>\n    intro hex\n    obtain ⟨u, hs, hne, h1, h2, h3⟩ := hex\n    have mono : ∀ p q : List Nat, p.Sublist q → p.sum ≤ q.sum := by\n      intro p q h\n      induction h with\n      | slnil => exact Nat.le_refl 0\n      | cons x h ih =>\n        rw [List.sum_cons]\n        omega\n      | cons_cons x h ih =>\n        rw [List.sum_cons, List.sum_cons]\n        omega\n    let x := fun v : Nat × Nat × Nat => v.1\n    let y := fun v : Nat × Nat × Nat => v.2.1\n    let z := fun v : Nat × Nat × Nat => v.2.2\n    have hx := mono _ _ (hs.map x)\n    have hy := mono _ _ (hs.map y)\n    have hz := mono _ _ (hs.map z)\n    simp [x,y,z,s,e₁,e₂,e₃,List.sum_replicate_nat] at hx hy hz\n    have lm : ∀ l : List (Nat × Nat × Nat), (∀ v : Nat × Nat × Nat, v ∈ l → x v + y v + z v = 1) → l.length = (l.map x).sum + (l.map y).sum + (l.map z).sum := by\n      intro l\n      induction l with\n      | nil => intro h <;> rfl\n      | cons v l ih =>\n        intro h\n        have hv := h v List.mem_cons_self\n        have htail := ih (fun w hw => h w (List.mem_cons_of_mem v hw))\n        simp only [List.length_cons, List.map_cons, List.sum_cons]\n        omega\n    have hu : ∀ v : Nat × Nat × Nat, v ∈ u → x v + y v + z v = 1 := by\n      intro v hv\n      have h := hs.subset hv\n      simp only [s,List.mem_append,List.mem_replicate] at h\n      cases h\n      case inl h =>\n        cases h\n        case inl h => rw [h.2] <;> rfl\n        case inr h => rw [h.2] <;> rfl\n      case inr h => rw [h.2] <;> rfl\n    have hlen := lm u hu\n    dsimp only [x,y,z] at hlen\n    rw [Nat.mod_eq_of_lt (by omega)] at h1\n    rw [Nat.mod_eq_of_lt (by omega)] at h2\n    rw [Nat.mod_eq_of_lt (by omega)] at h3\n    apply hne\n    apply List.length_eq_zero_iff.mp\n    omega"
#print axioms research_goal
