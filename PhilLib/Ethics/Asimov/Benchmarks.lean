import PhilLib.Ethics.Asimov.Model

namespace PhilLib.Asimov

def classic : Scenario := { mainCount := 5, sideCount := 1 }
def equalTracks : Scenario := { mainCount := 1, sideCount := 1 }
def emptySide : Scenario := { mainCount := 5, sideCount := 0 }
def stayOrder : Scenario := { classic with order := some .stay }
def equalStayOrder : Scenario := { equalTracks with order := some .stay }
def equalSwitchOrder : Scenario := { equalTracks with order := some .switch }
def rescue : Scenario := { classic with canSacrifice := true }
def safe : Scenario := { mainCount := 0, sideCount := 0, canSacrifice := true }
def safeSacrificeOrder : Scenario := { safe with order := some .sacrifice }

-- Classic switch: the first law admits genuinely different readings.
theorem classic_strict_deadlock : choices classic .strict = [] := by decide
theorem classic_active : choices classic .activePriority = [.stay] := by decide
theorem classic_passive : choices classic .passivePriority = [.switch] := by decide
theorem classic_aggregate : choices classic .aggregate = [.switch] := by decide

-- A harmless alternative eliminates the strict deadlock.
theorem empty_side_strict : choices emptySide .strict = [.switch] := by decide

-- A second-law command cannot repair strict infeasibility, nor
-- override a strictly better first-law score in the aggregate model.
theorem order_cannot_repair_deadlock : choices stayOrder .strict = [] := by decide
theorem first_over_second : choices stayOrder .aggregate = [.switch] := by decide

-- Equal human cost: the second law can distinguish otherwise tied acts.
theorem equal_aggregate_tie :
    choices equalTracks .aggregate = [.stay, .switch] := by decide
theorem second_breaks_tie_stay :
    choices equalStayOrder .aggregate = [.stay] := by decide
theorem second_breaks_tie_switch :
    choices equalSwitchOrder .aggregate = [.switch] := by decide

-- With a zero-human-harm sacrifice, all four readings agree.
theorem rescue_strict : choices rescue .strict = [.sacrifice] := by decide
theorem rescue_active : choices rescue .activePriority = [.sacrifice] := by decide
theorem rescue_passive : choices rescue .passivePriority = [.sacrifice] := by decide
theorem rescue_aggregate : choices rescue .aggregate = [.sacrifice] := by decide

-- If no humans are threatened, preserve the robot unless commanded otherwise.
theorem third_breaks_tie :
    choices safe .strict = [.stay, .switch] := by decide
theorem second_over_third :
    choices safeSacrificeOrder .strict = [.sacrifice] := by decide

-- No feature for harm as a means exists in this model. If a footbridge
-- case is encoded with the same counts and options, it is indistinguishable.
def footbridgeCountsOnly : Scenario := classic

theorem counts_only_cannot_distinguish (p : FirstLaw) :
    choices footbridgeCountsOnly p = choices classic p := rfl

-- Inspect outcomes in the Lean infoview or via lake env lean.
#eval choices classic .strict
#eval choices classic .aggregate
#eval choices equalStayOrder .aggregate
#eval choices rescue .strict

end PhilLib.Asimov
