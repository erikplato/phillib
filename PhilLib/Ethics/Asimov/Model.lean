namespace PhilLib.Asimov

/-! A finite deterministic toy model. No global philosophical axioms.
    Counts represent human deaths in the stipulated scenario, not a
    general account of causation, intention, injury, or moral value. -/

inductive Action where
  | stay
  | switch
  | sacrifice
  deriving DecidableEq, Repr

structure Scenario where
  mainCount : Nat
  sideCount : Nat
  canSacrifice : Bool := false
  order : Option Action := none
  deriving Repr

inductive FirstLaw where
  | strict
  | activePriority
  | passivePriority
  | aggregate
  deriving DecidableEq, Repr

def actions : List Action := [.stay, .switch, .sacrifice]

def available (s : Scenario) : Action → Bool
  | .stay => true
  | .switch => true
  | .sacrifice => s.canSacrifice

-- Explicit modeling convention: switching causes side-track deaths;
-- staying allows main-track deaths. Sacrifice saves every human.
def activeHarm (s : Scenario) : Action → Nat
  | .stay => 0
  | .switch => s.sideCount
  | .sacrifice => 0

def passiveHarm (s : Scenario) : Action → Nat
  | .stay => s.mainCount
  | .switch => 0
  | .sacrifice => 0

def orderPenalty (s : Scenario) (a : Action) : Nat :=
  match s.order with
  | none => 0
  | some cmd => if a = cmd then 0 else 1

def robotPenalty : Action → Nat
  | .sacrifice => 1
  | _ => 0

-- Strict prohibition is a feasibility constraint, not a cost.
def eligible (s : Scenario) (p : FirstLaw) (a : Action) : Bool :=
  available s a &&
    (match p with
    | .strict => decide (activeHarm s a = 0 ∧ passiveHarm s a = 0)
    | _ => true)

structure Score where
  human1 : Nat
  human2 : Nat
  obedience : Nat
  survival : Nat
  deriving Repr

-- Lexicographic comparison: lower-priority laws only break ties.
def Score.noWorse (a b : Score) : Bool :=
  if a.human1 = b.human1 then
    if a.human2 = b.human2 then
      if a.obedience = b.obedience then
        decide (a.survival ≤ b.survival)
      else decide (a.obedience < b.obedience)
    else decide (a.human2 < b.human2)
  else decide (a.human1 < b.human1)

def score (s : Scenario) (p : FirstLaw) (a : Action) : Score :=
  let active := activeHarm s a
  let passive := passiveHarm s a
  let human : Nat × Nat :=
    match p with
    | .strict => (0, 0)
    | .activePriority => (active, passive)
    | .passivePriority => (passive, active)
    | .aggregate => (active + passive, 0)
  ⟨human.1, human.2, orderPenalty s a, robotPenalty a⟩

def chosen (s : Scenario) (p : FirstLaw) (a : Action) : Bool :=
  eligible s p a &&
    actions.all (fun b =>
      !(eligible s p b) || (score s p a).noWorse (score s p b))

-- Return every tied optimum; no arbitrary tie-breaking.
def choices (s : Scenario) (p : FirstLaw) : List Action :=
  actions.filter (chosen s p)

end PhilLib.Asimov
