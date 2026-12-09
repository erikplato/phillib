/-!
# A toy comparison of universalization criteria

This deliberately weak semantic abstraction is motivated by Groundwork 4:421–424.
It is not a faithful reconstruction of Kant or a complete account of maxims.
All modeling choices are provisional; see RESEARCH.md.
-/
namespace PhilLib.Kant.Groundwork

/-- The universal-adoption world is specified, not derived from agent behavior. -/
structure MaximModel where
  World : Type
  actual : World
  universal : World
  coherent : World → Prop
  endAttainable : World → Prop

/-- A placeholder for a conception criterion, not a theory of logical coherence. -/
def Conceivable (m : MaximModel) : Prop :=
  m.coherent m.universal

/-- The end is attainable before but not after universal adoption. -/
def PracticalSelfDefeat (m : MaximModel) : Prop :=
  m.endAttainable m.actual ∧ ¬ m.endAttainable m.universal

/-- An explicit two-world model. No claim about the institution of promising. -/
def toyModel : MaximModel where
  World := Bool
  actual := false
  universal := true
  coherent := fun _ => True
  endAttainable := fun w => w = false

/-- Candidate counterexample to the implication from conceivability to no self-defeat. -/
theorem toy_disagreement : Conceivable toyModel ∧ PracticalSelfDefeat toyModel := by
  constructor
  · exact True.intro
  · constructor
    · rfl
    · change ¬ (true = false)
      intro h
      cases h

/-- An explicit, additional bridge premise is sufficient to exclude disagreement. -/
theorem bridge_excludes_self_defeat (m : MaximModel)
    (bridge : m.coherent m.universal → m.endAttainable m.universal)
    (hc : Conceivable m) : ¬ PracticalSelfDefeat m := by
  intro h
  exact h.2 (bridge hc)

#print axioms toy_disagreement
#print axioms bridge_excludes_self_defeat

end PhilLib.Kant.Groundwork
