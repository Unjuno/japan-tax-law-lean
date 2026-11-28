import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe64c982e8d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe64c982e8d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa224e9e342
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa224e9e342

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6ba65b4cd9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6ba65b4cd9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6bd6a7dcf2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6bd6a7dcf2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x581fa65f0c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x581fa65f0c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4a8a8b97b1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4a8a8b97b1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x654eeb8050
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x654eeb8050

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaf7dd9cf03
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaf7dd9cf03

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfc35eb88b4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfc35eb88b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe393870107
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe393870107

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6af4971b14
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6af4971b14

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x52325585ac
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x52325585ac

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x177dd53cde
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x177dd53cde

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe3aca8c2b4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe3aca8c2b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa348c424b4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa348c424b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0dea556b6d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0dea556b6d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa786b07aa5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa786b07aa5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd2b5691fe6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd2b5691fe6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x92d8ba8a84
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x92d8ba8a84

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x926a3258f5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x926a3258f5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc06a213302
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc06a213302

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe498a431e0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe498a431e0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf76689d5b2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf76689d5b2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfb7cb49d47
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfb7cb49d47

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd4a47b9a37
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd4a47b9a37

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe321111f0d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe321111f0d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4dc3a37fda
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4dc3a37fda

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb23f69806f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb23f69806f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8a39106e8c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8a39106e8c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1f2710133c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1f2710133c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3fae2fe4c5
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3fae2fe4c5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1aa7a5f991
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1aa7a5f991

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4dadc0407e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4dadc0407e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x63595bf985
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x63595bf985

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf817e2d4f9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf817e2d4f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2864422882
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2864422882

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6147ca4ec3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6147ca4ec3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe2dfb5f60b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe2dfb5f60b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf186c57ad9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf186c57ad9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf103e86243
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf103e86243

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x657b41d7f0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x657b41d7f0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa485f34d7e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa485f34d7e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xffeffe9327
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xffeffe9327

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x37820c3ee1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x37820c3ee1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8928c8ac0f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8928c8ac0f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd2c888a883
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd2c888a883

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd281267c59
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd281267c59

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x864eb6fa8b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x864eb6fa8b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc98086b4bd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc98086b4bd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x30c2e0568d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x30c2e0568d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x40b282fee8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x40b282fee8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc87f571cab
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc87f571cab

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb078421ba8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb078421ba8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3ef7d3dc06
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3ef7d3dc06

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8b3552eb87
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8b3552eb87

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa892cccb32
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa892cccb32

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x275d5be143
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x275d5be143

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd133948501
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd133948501

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf592bac04c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf592bac04c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ed0d7d10a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ed0d7d10a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3ea0f7d73e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3ea0f7d73e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x32a9af5323
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x32a9af5323

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf8bc837e37
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf8bc837e37

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7afe6f2c86
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7afe6f2c86

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe437d4bf3d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe437d4bf3d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe6992d91d6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe6992d91d6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x59e944994a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x59e944994a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x352b83be8f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x352b83be8f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xebd66d2912
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xebd66d2912

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1a75068b24
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1a75068b24

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc89da4727d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc89da4727d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf1c9b4017b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf1c9b4017b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xad5cfc05b1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xad5cfc05b1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xed3b78dce1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xed3b78dce1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x96f3ed3561
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x96f3ed3561

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9b7bd122cf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9b7bd122cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x80c359ca80
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x80c359ca80

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8681f9147d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8681f9147d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe621b1c5f8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe621b1c5f8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xed21820b4f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xed21820b4f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x892d863635
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x892d863635

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x67e14d32f4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x67e14d32f4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xded86f4270
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xded86f4270

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4b28948083
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4b28948083

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3b68db7045
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3b68db7045

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8470418053
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8470418053

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0d73e429d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0d73e429d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x657c010540
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x657c010540

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x912b9c8166
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x912b9c8166

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ea483431b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ea483431b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4386b2c2e6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4386b2c2e6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb70a17edb1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb70a17edb1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xad8d4dfbb9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xad8d4dfbb9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5f1c56d102
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5f1c56d102

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc3fb92c5eb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc3fb92c5eb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4eb407c59d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4eb407c59d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3b7c0655d0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3b7c0655d0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf43e11ee30
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf43e11ee30

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdbb24512f9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdbb24512f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x79a3e34d24
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x79a3e34d24

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0a1b0af2a9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0a1b0af2a9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3f9618e6d3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3f9618e6d3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbf7be61f7f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbf7be61f7f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb209cdb41b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb209cdb41b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5215bd91ca
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5215bd91ca

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x04137fce09
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x04137fce09

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8eaf7e1e69
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8eaf7e1e69

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4a36fffd42
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4a36fffd42

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7fd7422424
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7fd7422424

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9af411476d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9af411476d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x386fb1f9a3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x386fb1f9a3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcb71f24d89
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcb71f24d89

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0a4ddb065e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0a4ddb065e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf123433c09
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf123433c09

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2d4b4451b3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2d4b4451b3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x958eec3517
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x958eec3517

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x81bad3379c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x81bad3379c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x01f790954f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x01f790954f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x89b1da6f1b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x89b1da6f1b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6d932096ee
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6d932096ee

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x69cb98b199
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x69cb98b199

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x962aec281f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x962aec281f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x925d97b924
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x925d97b924

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6c738153ba
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6c738153ba

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5fbc804ff5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5fbc804ff5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7dbb2f0a1e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7dbb2f0a1e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa4df0967fe
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa4df0967fe

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x71d874ed9c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x71d874ed9c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x22cca144f9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x22cca144f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x944b693a67
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x944b693a67

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbb1522d2e5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbb1522d2e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x99244add18
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x99244add18

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3291e1453f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3291e1453f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x15ae18a247
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x15ae18a247

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0c1c1edb05
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0c1c1edb05

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb3346f65fc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb3346f65fc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9485fa1eea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9485fa1eea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x711cd1a2b8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x711cd1a2b8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2f6780ba5a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2f6780ba5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7e19169794
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7e19169794

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2d5f358be4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2d5f358be4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x910c274ceb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x910c274ceb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9e068f030f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9e068f030f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x44ff3ed6b7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x44ff3ed6b7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfdf88de45f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfdf88de45f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x358a0717b8
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x358a0717b8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x12919f62f3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x12919f62f3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdcf9e6d5d7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdcf9e6d5d7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x26efddd887
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x26efddd887

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3941cd2ad0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3941cd2ad0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x115ec742ba
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x115ec742ba

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2d6f292485
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2d6f292485

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3a3851d0f6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3a3851d0f6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9b0e17b96a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9b0e17b96a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x010926f1a9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x010926f1a9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x309e289ea4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x309e289ea4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbd28d66a1b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbd28d66a1b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xac8aff972b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xac8aff972b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8f8cf84434
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8f8cf84434

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe3611abe5e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe3611abe5e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xec68a05c7d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xec68a05c7d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9356d2a916
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9356d2a916

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x66a106da43
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x66a106da43

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x662a21aa03
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x662a21aa03

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd7ada1b899
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd7ada1b899

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3295bc224b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3295bc224b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa5f61fafb9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa5f61fafb9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9ac890f5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9ac890f5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x93ee167ba0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x93ee167ba0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd011f20861
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd011f20861

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf35ed467b4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf35ed467b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x30e1a1658d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x30e1a1658d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x84a4ce339c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x84a4ce339c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa8ea9ad8a2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa8ea9ad8a2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd22b19f8e5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd22b19f8e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x612918ce58
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x612918ce58

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0be457764e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0be457764e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x346d7c0cd0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x346d7c0cd0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7eadbdaadc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7eadbdaadc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x35a5c3e141
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x35a5c3e141

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe442796e14
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe442796e14

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x379a2fff7f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x379a2fff7f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x07b119239f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x07b119239f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc1abb31339
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc1abb31339

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbe29e9f76f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbe29e9f76f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8975beb9fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8975beb9fa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4922cfe27e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4922cfe27e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x38da4f9181
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x38da4f9181

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x65b4b63acf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x65b4b63acf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa27a936abb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa27a936abb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4b3436d4d5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4b3436d4d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe1dc8b3b6c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe1dc8b3b6c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x74a2319c82
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x74a2319c82

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd46b203e9d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd46b203e9d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdf833453ee
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdf833453ee

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc31e74a004
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc31e74a004

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5d01e14668
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5d01e14668

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x027bf7afde
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x027bf7afde

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x76d39f7385
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x76d39f7385

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x026d9d43f9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x026d9d43f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x727ea5abe4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x727ea5abe4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb0629fad7f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb0629fad7f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x300e2ba7ad
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x300e2ba7ad

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0641a6638c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0641a6638c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x63f2b47ff2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x63f2b47ff2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x226c5310eb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x226c5310eb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3c41ae0bc7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3c41ae0bc7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe155556178
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe155556178

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe223d22e35
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe223d22e35

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x728fd71f6a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x728fd71f6a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8557677afd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8557677afd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x06a84bf912
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x06a84bf912

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6471fe58a0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6471fe58a0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe9c955d8bf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe9c955d8bf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3daa9e763c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3daa9e763c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf5a0021bbd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf5a0021bbd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa116d3de65
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa116d3de65

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xda747c63ef
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xda747c63ef

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2160020432
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2160020432

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7d31d7e0dc
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7d31d7e0dc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xef23575f82
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xef23575f82

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9e6995e6b0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9e6995e6b0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x04966a65b1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x04966a65b1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x55d893db2b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x55d893db2b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0a437e41c9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0a437e41c9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6f49521233
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6f49521233

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3933277793
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3933277793

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x20ceb22416
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x20ceb22416

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc2e0574392
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc2e0574392

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x69442477de
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x69442477de

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x135705971c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x135705971c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x49182f5609
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x49182f5609

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1b3c3185d1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1b3c3185d1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x86b11a9219
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x86b11a9219

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0d87d9fcb4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0d87d9fcb4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf1ec7b4e9c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf1ec7b4e9c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x06721a2f56
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x06721a2f56

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa3414c9e6d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa3414c9e6d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc2b4358459
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc2b4358459

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x64fee09e13
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x64fee09e13

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5dd8fd8b6f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5dd8fd8b6f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaa5ba4003c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaa5ba4003c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x15379800bb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x15379800bb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x97e8b11832
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x97e8b11832

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3d0ac50f00
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3d0ac50f00

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x139f5158ff
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x139f5158ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x72e7af21c6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x72e7af21c6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5d99cffc97
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5d99cffc97

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x74820cea52
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x74820cea52

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf498109e2a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf498109e2a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5cdcd3626b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5cdcd3626b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x62a25f4973
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x62a25f4973

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x41a9e17060
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x41a9e17060

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x810d3987aa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x810d3987aa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x63e7057753
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x63e7057753

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb4edce8117
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb4edce8117

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7f6c3ac014
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7f6c3ac014

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb69ddc5808
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb69ddc5808

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5c8f039ac3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5c8f039ac3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0292686e39
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0292686e39

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x685691a4c6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x685691a4c6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1ff94f4a31
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1ff94f4a31

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe26dbff86c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe26dbff86c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x922caadb51
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x922caadb51

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2f5769b9b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2f5769b9b7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe948d50bdd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe948d50bdd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf67598a29b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf67598a29b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfbc5cd674f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfbc5cd674f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0f5289337a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0f5289337a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa1c6495b7a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa1c6495b7a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x451e2c55a6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x451e2c55a6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3da0dd8762
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3da0dd8762

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x53347e2222
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x53347e2222

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8b22a69a0a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8b22a69a0a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe41a955aa2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe41a955aa2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x57e8ed4f53
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x57e8ed4f53

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x488acb0720
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x488acb0720

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1f1360f844
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1f1360f844

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x328aba216c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x328aba216c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa71ce2a8d5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa71ce2a8d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8dd4b7d0eb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8dd4b7d0eb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbef582e637
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbef582e637

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x75eb128296
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x75eb128296

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xafd4da6c62
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xafd4da6c62

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x25eb7b69ea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x25eb7b69ea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6563b8eb53
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6563b8eb53

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb4993fde93
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb4993fde93

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b345e042d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b345e042d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5302841af1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5302841af1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf6d37f81cb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf6d37f81cb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcbc9218f8c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcbc9218f8c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4883a0e105
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4883a0e105

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x89c609a6c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x89c609a6c4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0fde1b0d0a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0fde1b0d0a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x667528d44d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x667528d44d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xef3c909e84
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xef3c909e84

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x775909e1e0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x775909e1e0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5a2c167586
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5a2c167586

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfafb670de0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfafb670de0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2c0bc5fa00
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2c0bc5fa00

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9826116e10
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9826116e10

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5b33767922
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5b33767922

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1dab2d9a76
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1dab2d9a76

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd09d618185
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd09d618185

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5910ecdbc8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5910ecdbc8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x50ca43a2d9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x50ca43a2d9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x919738cf6d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x919738cf6d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x93058e32c2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x93058e32c2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd5200be139
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd5200be139

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x143e95396a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x143e95396a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xec7d0344b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xec7d0344b7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2b054a1f3e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2b054a1f3e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8b12a8f9c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8b12a8f9c4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe9a520c3e5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe9a520c3e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7d2103e5ce
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7d2103e5ce

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb40eb0ba27
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb40eb0ba27

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7d792c3aba
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7d792c3aba

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa8a81416cb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa8a81416cb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6deb9e6b3e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6deb9e6b3e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc4d9af95c6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc4d9af95c6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5a15ceaa85
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5a15ceaa85

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1c20a51d0b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1c20a51d0b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4fb061647f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4fb061647f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf9599163c3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf9599163c3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x964499d4b5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x964499d4b5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x98053b5b1a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x98053b5b1a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x519e9a603e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x519e9a603e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xad6e896953
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xad6e896953

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xeb2fe44b5c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xeb2fe44b5c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x69843bf55c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x69843bf55c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1a2aa9d79f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1a2aa9d79f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x16d12c1789
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x16d12c1789

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x49ff3fd54f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x49ff3fd54f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6dcc63c297
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6dcc63c297

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe1627cd793
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe1627cd793

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3d2f33978d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3d2f33978d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9993a11d27
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9993a11d27

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x22f16e5106
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x22f16e5106

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x79539a9c2e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x79539a9c2e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd7cbf19780
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd7cbf19780

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x646cd79cea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x646cd79cea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3d46511fc3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3d46511fc3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x39dd739eb5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x39dd739eb5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x120c2dd99b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x120c2dd99b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x85c711da86
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x85c711da86

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x199ae887c9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x199ae887c9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8d13a8bc5a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8d13a8bc5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x59ea407cde
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x59ea407cde

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9762735c76
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9762735c76

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb42e6029b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb42e6029b6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5bb2fa83b0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5bb2fa83b0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x01128e5e84
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x01128e5e84

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdcb23f875c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdcb23f875c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x02f3b4ab1f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x02f3b4ab1f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4ded9a0512
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4ded9a0512

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x69a9ce8474
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x69a9ce8474

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x12d3255d6c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x12d3255d6c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x436175ae33
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x436175ae33

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9d3b895e19
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9d3b895e19

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd1205f10a1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd1205f10a1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xed8e3303de
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xed8e3303de

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7abec1baf3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7abec1baf3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0570621742
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0570621742

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xca0816f74f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xca0816f74f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc0f93c4426
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc0f93c4426

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbe5a78c546
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbe5a78c546

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x857a98b4e7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x857a98b4e7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb21fc3c4ff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb21fc3c4ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3f3b63ec4f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3f3b63ec4f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2ac9ed9c34
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2ac9ed9c34

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd5ac389257
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd5ac389257

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9bd06b3caf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9bd06b3caf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f479ff2be
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f479ff2be

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x683b18b8e2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x683b18b8e2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfc04d6c542
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfc04d6c542

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfafa29f9c1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfafa29f9c1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x15a18a3e4c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x15a18a3e4c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x61a05b7520
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x61a05b7520

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x169e1f5a70
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x169e1f5a70

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x56ee214d40
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x56ee214d40

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4943da99b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4943da99b6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b4b0a1c91
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b4b0a1c91

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7c2ead13ff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7c2ead13ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x08b4d7ccec
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x08b4d7ccec

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1ddae79378
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1ddae79378

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb48d400065
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb48d400065

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2dac4d917d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2dac4d917d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe377d68f84
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe377d68f84

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x10f8ca1de1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x10f8ca1de1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x67b66c537e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x67b66c537e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1d880e582a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1d880e582a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa766567e96
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa766567e96

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x39c2428975
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x39c2428975

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5e76188b41
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5e76188b41

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x21cdf756a5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x21cdf756a5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5cd909424c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5cd909424c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbf92f4c706
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbf92f4c706

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8ac37a60c7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8ac37a60c7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5d6ee47ad4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5d6ee47ad4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdb048154d1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdb048154d1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x107ac3b7b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x107ac3b7b6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x034b74a37a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x034b74a37a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x744c82abd6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x744c82abd6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x30f7197278
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x30f7197278

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa956a16696
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa956a16696

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x14f1cc979b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x14f1cc979b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe11a193c6e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe11a193c6e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0d9281924b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0d9281924b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x48726eb807
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x48726eb807

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3fbffb4010
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3fbffb4010

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x18d0280f38
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x18d0280f38

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x57f01c5146
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x57f01c5146

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfff6db7f71
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfff6db7f71

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2bcf0b00be
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2bcf0b00be

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5afa1e74b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5afa1e74b7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x45c4e3b595
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x45c4e3b595

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd6c099427a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd6c099427a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x334a5ef898
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x334a5ef898

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0acdf7a2c5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0acdf7a2c5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa9385c4a4e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa9385c4a4e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8a1caf6081
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8a1caf6081

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x05e054421c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x05e054421c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc616b3c8db
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc616b3c8db

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x977e654e0a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x977e654e0a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd210f8d312
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd210f8d312

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x032e60f1e8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x032e60f1e8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa9b518e0fd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa9b518e0fd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2dc2473e98
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2dc2473e98

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc496d2b442
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc496d2b442

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1098f4a694
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1098f4a694

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2b09e77427
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2b09e77427

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x11158c721d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x11158c721d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2c3d80f359
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2c3d80f359

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2bfb53249d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2bfb53249d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x907ca64149
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x907ca64149

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaf38328fc0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaf38328fc0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x86a6f07ac9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x86a6f07ac9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6e7b6a22b4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6e7b6a22b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x76ced8d7bf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x76ced8d7bf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc28b1bb55f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc28b1bb55f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8676b2a801
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8676b2a801

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9331036f94
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9331036f94

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x41a1374175
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x41a1374175

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf5053843fd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf5053843fd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x750297aea4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x750297aea4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd3355a7055
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd3355a7055

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7996d9888b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7996d9888b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc4dc05acf1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc4dc05acf1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf0a05bee04
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf0a05bee04

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2820351e94
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2820351e94

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9023e876
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9023e876

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x89f5ab161a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x89f5ab161a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe1bcfc57e6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe1bcfc57e6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcf4b270c61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcf4b270c61

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5f7521af4d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5f7521af4d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x52d61ac46c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x52d61ac46c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb0002e40cf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb0002e40cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4a7ee2c7e6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4a7ee2c7e6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x291bae3c07
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x291bae3c07

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b6e53e24e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b6e53e24e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7b97dfe4d6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7b97dfe4d6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x38177af22b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x38177af22b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb62f9ec9d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb62f9ec9d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9032872ba8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9032872ba8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0472b68d51
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0472b68d51

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcc120744aa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcc120744aa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x12b7345add
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x12b7345add

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2fa3807e7e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2fa3807e7e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcdffd3915a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcdffd3915a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9c6c544870
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9c6c544870

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x66e9226212
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x66e9226212

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6f94e0cd7f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6f94e0cd7f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbdf802231d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbdf802231d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbe069f54a6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbe069f54a6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfb6c774f81
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfb6c774f81

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa7236ae52c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa7236ae52c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x61e46c0562
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x61e46c0562

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcee203dec8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcee203dec8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x52293d0bac
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x52293d0bac

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xff125dfafa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xff125dfafa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x65c89056de
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x65c89056de

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb208879bc9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb208879bc9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x79e39ce53f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x79e39ce53f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7507206082
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7507206082

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9833350086
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9833350086

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xda6f5c8ef2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xda6f5c8ef2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3b98039e61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3b98039e61

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdef78c8726
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdef78c8726

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1e08779fc3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1e08779fc3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x72d5528818
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x72d5528818

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd1a2831ca6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd1a2831ca6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8f0c4f2f51
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8f0c4f2f51

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2cabd765af
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2cabd765af

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6e604efc9e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6e604efc9e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf0778dad12
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf0778dad12

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8bb9297435
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8bb9297435

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x05c32fa3ff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x05c32fa3ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8bc518914d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8bc518914d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5476a04a98
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5476a04a98

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4293129668
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4293129668

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x73068cc8db
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x73068cc8db

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x611d84defe
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x611d84defe

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x71342eccb3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x71342eccb3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6a21cae9c2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6a21cae9c2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf0ada25649
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf0ada25649

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe89b944a5a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe89b944a5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd92edd6e68
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd92edd6e68

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x173683f9d7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x173683f9d7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x84df9940d4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x84df9940d4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe4a1738602
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe4a1738602

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1ef8aeaa85
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1ef8aeaa85

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x95042eb8fc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x95042eb8fc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbeb9217f61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbeb9217f61

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x20e1699355
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x20e1699355

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbc052dd0af
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbc052dd0af

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd76b490cac
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd76b490cac

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc163ce7888
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc163ce7888

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8d48ae0a8a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8d48ae0a8a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9b0ae813ba
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9b0ae813ba

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8597db06e9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8597db06e9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbb3cebc9b8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbb3cebc9b8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa1fa4aed14
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa1fa4aed14

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7603442966
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7603442966

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe765c29fd9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe765c29fd9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbcc0e8f5ab
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbcc0e8f5ab

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x79689c2d17
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x79689c2d17

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x66b4b4fbe0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x66b4b4fbe0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc5d1c5c269
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc5d1c5c269

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdc3bd31bf6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdc3bd31bf6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x18a8f63c57
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x18a8f63c57

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x52284ca731
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x52284ca731

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x515accbeb8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x515accbeb8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x52bbf0a987
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x52bbf0a987

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa456510ec5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa456510ec5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd3885729fb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd3885729fb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7174ad6013
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7174ad6013

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x36babb4913
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x36babb4913

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8b1df4fae9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8b1df4fae9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xae4d8dc08a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xae4d8dc08a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xff98d6782f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xff98d6782f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4a480a4a00
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4a480a4a00

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x441061537c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x441061537c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf61f3debff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf61f3debff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x753273285f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x753273285f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x94468e9296
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x94468e9296

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ded44a12c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ded44a12c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe16ae40443
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe16ae40443

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x36ae4dd587
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x36ae4dd587

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x54463c85af
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x54463c85af

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x93f5b8d23e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x93f5b8d23e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe01083de91
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe01083de91

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0cfb90b08c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0cfb90b08c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5171067b28
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5171067b28

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf623bbc27b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf623bbc27b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x82ac963616
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x82ac963616

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe22785444c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe22785444c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x120f2777dc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x120f2777dc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa92e6514c7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa92e6514c7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa632056e47
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa632056e47

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdf06cd6e6f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdf06cd6e6f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x623b5c4418
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x623b5c4418

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x466ded0a59
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x466ded0a59

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb1e718f421
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb1e718f421

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1f0bc5f648
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1f0bc5f648

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2af70d5c24
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2af70d5c24

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6fd9a18faa
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6fd9a18faa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcb364b6a8f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcb364b6a8f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0532d2bdda
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0532d2bdda

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4a43bdd772
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4a43bdd772

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x95864efe81
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x95864efe81

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcea1455d28
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcea1455d28

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2d6e1bd6a5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2d6e1bd6a5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb93ab892d3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb93ab892d3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x46e8f0a6c6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x46e8f0a6c6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x926551b66e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x926551b66e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdd3998907a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdd3998907a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x49d9815c71
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x49d9815c71

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9306ebf927
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9306ebf927

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc6869a2ad0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc6869a2ad0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x51fc0a0d5d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x51fc0a0d5d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x479e33f7ad
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x479e33f7ad

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x686f41e1e0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x686f41e1e0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x72b336d4ff
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x72b336d4ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xce2dc261ef
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xce2dc261ef

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7ee03ef6b4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7ee03ef6b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcef6daf47d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcef6daf47d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6a6a8346a3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6a6a8346a3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xba3f15e6b8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xba3f15e6b8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8550c114fd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8550c114fd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x73b8a97c2f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x73b8a97c2f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdd0a041b65
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdd0a041b65

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x408f7c9f18
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x408f7c9f18

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdf41ce3a92
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdf41ce3a92

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8beed979cc
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8beed979cc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa27fcba626
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa27fcba626

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x652576ba5e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x652576ba5e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xba1aea460f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xba1aea460f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x55ad7188c0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x55ad7188c0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7824a5bfb2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7824a5bfb2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3f15100559
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3f15100559

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xeb230023b2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xeb230023b2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6386df3ebc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6386df3ebc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc37f1174f9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc37f1174f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4c82ebf819
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4c82ebf819

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8e5867e3cd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8e5867e3cd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf064aba157
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf064aba157

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7a1100ea92
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7a1100ea92

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x10b5a7ea21
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x10b5a7ea21

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x223d306dd2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x223d306dd2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7041b96862
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7041b96862

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc22db9c8fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc22db9c8fa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x762e43c11a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x762e43c11a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x345c059053
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x345c059053

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x753e308e8b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x753e308e8b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5ed58df4d6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5ed58df4d6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcc374445a7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcc374445a7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe04231986a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe04231986a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfc84e1f3b6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfc84e1f3b6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa65f1316c8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa65f1316c8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbaa54d074a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbaa54d074a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd92794a9bd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd92794a9bd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x58c82200fb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x58c82200fb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5f17141745
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5f17141745

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0fa8bb14e1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0fa8bb14e1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdd7a8394e1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdd7a8394e1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9bf8024bf8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9bf8024bf8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x506f78f25f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x506f78f25f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe86837dabd
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe86837dabd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc0c0c56594
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc0c0c56594

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xefd7649f86
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xefd7649f86

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x83ee05b3fa
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x83ee05b3fa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1bbf69d9d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1bbf69d9d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe6a1509f70
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe6a1509f70

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x31e732c804
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x31e732c804

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x515ed71452
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x515ed71452

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x60e984c543
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x60e984c543

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xde855b0f83
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xde855b0f83

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xabe7d3c8e4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xabe7d3c8e4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9968c172e3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9968c172e3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe806254153
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe806254153

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8a63f72801
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8a63f72801

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9a998084e4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9a998084e4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa017710497
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa017710497

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x102cf13172
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x102cf13172

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8012cc44ea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8012cc44ea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x484ed6a69d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x484ed6a69d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x29a92a4c08
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x29a92a4c08

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcc95ef7908
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcc95ef7908

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2f8f4fa0b0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2f8f4fa0b0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x33c6422221
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x33c6422221

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xce73f8804e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xce73f8804e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0c2bc2fbb3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0c2bc2fbb3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6c42c8ea28
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6c42c8ea28

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7cbef99fd6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7cbef99fd6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa4525ee027
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa4525ee027

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x731f8a17b2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x731f8a17b2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x248e7de305
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x248e7de305

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x81b747ce69
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x81b747ce69

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbf117cbeb0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbf117cbeb0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x45f5301ee3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x45f5301ee3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1bb721fa0f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1bb721fa0f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x61dfbc0abc
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x61dfbc0abc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2d808a509c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2d808a509c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe0dc7862f2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe0dc7862f2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc875fbe222
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc875fbe222

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9e0cf768f9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9e0cf768f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x68846a185b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x68846a185b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4dff355f5c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4dff355f5c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbc7e5b9a69
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbc7e5b9a69

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f4cd3a836
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f4cd3a836

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf655ac6509
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf655ac6509

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8484a66eec
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8484a66eec

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4d8082136d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4d8082136d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x84d2d55443
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x84d2d55443

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x11d31227ae
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x11d31227ae

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b0dd438e5
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b0dd438e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe5c3715a0f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe5c3715a0f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbd7213f438
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbd7213f438

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfe8aa24387
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfe8aa24387

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x420afb641d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x420afb641d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7ceaedcb0c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7ceaedcb0c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x072bebeb35
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x072bebeb35

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x87f08f689a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x87f08f689a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0a996c57a9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0a996c57a9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa5ac4b9d5a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa5ac4b9d5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1abd612e55
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1abd612e55

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc34843be28
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc34843be28

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x989ccba767
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x989ccba767

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x10adc72dc1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x10adc72dc1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1e5deae734
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1e5deae734

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x190821931b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x190821931b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8fc0f18fe6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8fc0f18fe6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4c9bc80a63
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4c9bc80a63

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8309db3c99
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8309db3c99

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1f4370ea91
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1f4370ea91

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb6c76b5099
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb6c76b5099

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa43c07b2b1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa43c07b2b1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5ee4bc0bc1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5ee4bc0bc1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7768bf5082
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7768bf5082

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x96b26336bb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x96b26336bb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfc3c31bc58
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfc3c31bc58

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfa2f10e084
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfa2f10e084

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x142eb47bbd
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x142eb47bbd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb3a2db7a0f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb3a2db7a0f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6bd500e460
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6bd500e460

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b011e81c1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b011e81c1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x159ceae8d9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x159ceae8d9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5aa62db741
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5aa62db741

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x81de25bc2b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x81de25bc2b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xeb277f6df0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xeb277f6df0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd79685a0da
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd79685a0da

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x46f196c4e6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x46f196c4e6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcc7878fd56
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcc7878fd56

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6fd60880f4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6fd60880f4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb7887fef7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb7887fef7d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x85e3526109
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x85e3526109

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbbdef20778
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbbdef20778

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6eb17c4150
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6eb17c4150

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xff6f796a3d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xff6f796a3d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7751f9a84e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7751f9a84e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7de0db1f6f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7de0db1f6f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x89dff8e0bd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x89dff8e0bd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe88d592387
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe88d592387

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xde623b7ce0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xde623b7ce0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaf94a4780f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaf94a4780f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x883ea5f64c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x883ea5f64c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x82846fcf4d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x82846fcf4d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4e123230af
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4e123230af

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0da2a16997
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0da2a16997

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7b18d746e9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7b18d746e9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xafef4f3ac3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xafef4f3ac3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaa39074c55
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaa39074c55

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x77e1f151fc
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x77e1f151fc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc1349ea059
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc1349ea059

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbe48d6f2e9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbe48d6f2e9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7a77060916
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7a77060916

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc8239afc9f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc8239afc9f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb7ab8f2269
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb7ab8f2269

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcd2dd0c11a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcd2dd0c11a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3769a10659
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3769a10659

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x17bccdac4b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x17bccdac4b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x64a8c4d3a9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x64a8c4d3a9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf121decc99
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf121decc99

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6dc8883b70
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6dc8883b70

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa55367fcc1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa55367fcc1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdafa07e976
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdafa07e976

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x195f461f25
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x195f461f25

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x55127129cf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x55127129cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x24ebd4e984
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x24ebd4e984

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x530379e7c3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x530379e7c3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb986bda7f0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb986bda7f0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xeb8f19de8f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xeb8f19de8f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa496feee01
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa496feee01

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbb8d9be1be
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbb8d9be1be

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x440a9067b6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x440a9067b6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3445afc7f9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3445afc7f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6ccf4d5e24
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6ccf4d5e24

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfa76485c82
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfa76485c82

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa67ed6c1c0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa67ed6c1c0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x152d102e07
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x152d102e07

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x835ff9b37d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x835ff9b37d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc08a6bd5af
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc08a6bd5af

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3d1c15cbfc
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3d1c15cbfc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdbaab35c8c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdbaab35c8c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x18b08f5480
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x18b08f5480

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcdd6decd27
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcdd6decd27

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x852f3b3a4a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x852f3b3a4a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8a314f2786
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8a314f2786

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc15e89fa12
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc15e89fa12

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5ee621709e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5ee621709e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xea95256318
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xea95256318

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd4f01a5c5f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd4f01a5c5f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x896a0f2d24
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x896a0f2d24

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2c1db0216f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2c1db0216f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6a36642fe1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6a36642fe1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6f8902237d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6f8902237d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaa2c007547
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaa2c007547

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x200f68e6b9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x200f68e6b9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf51300a3d8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf51300a3d8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xeabe1a92bb
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xeabe1a92bb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfea2da33a7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfea2da33a7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7ad2064127
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7ad2064127

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x805cbac9a4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x805cbac9a4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xefc39369c8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xefc39369c8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfe66b2b787
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfe66b2b787

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x86edb9a9fa
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x86edb9a9fa

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb4431aa144
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb4431aa144

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb085594257
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb085594257

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x01d7855daf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x01d7855daf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x28f6084b8c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x28f6084b8c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x11624f0d22
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x11624f0d22

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe8b383ad5d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe8b383ad5d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe302e68a72
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe302e68a72

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3bdf8479e8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3bdf8479e8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf95c993f7e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf95c993f7e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaff587d498
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaff587d498

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x84d7588f1f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x84d7588f1f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9b05e4a9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f9b05e4a9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbb2fffe63d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbb2fffe63d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x66f7d1b50e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x66f7d1b50e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3c18181d1f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3c18181d1f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8567281e03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8567281e03

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xefb51b497a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xefb51b497a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x96543cb634
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x96543cb634

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3417ecc958
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3417ecc958

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x11b8e10534
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x11b8e10534

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7b90ea3e12
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7b90ea3e12

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa4da8bd752
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa4da8bd752

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5812388bab
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5812388bab

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x11687f8c3c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x11687f8c3c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6d8f5d8e55
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6d8f5d8e55

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf664a90d15
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf664a90d15

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf0ed54b6f4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf0ed54b6f4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x831af0f556
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x831af0f556

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x96508a07d1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x96508a07d1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3a920c4829
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3a920c4829

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x078a783b8e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x078a783b8e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x29c0b88520
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x29c0b88520

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x81bf7ebcdf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x81bf7ebcdf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5526275c7e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5526275c7e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xea6d8f834b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xea6d8f834b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc091f601c7
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc091f601c7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1f44b2dd6b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1f44b2dd6b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa95bb5d463
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa95bb5d463

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x53707ca747
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x53707ca747

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbc5e1348c8
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbc5e1348c8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2db329153d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2db329153d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1d556c2fa4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1d556c2fa4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x17f231e082
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x17f231e082

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x860bb0415f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x860bb0415f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcd464fc2d4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcd464fc2d4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb28a09f70f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb28a09f70f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x744ac47d68
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x744ac47d68

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x27727cd036
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x27727cd036

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3c76fe1771
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3c76fe1771

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5113a8c3d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5113a8c3d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xefbc02013e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xefbc02013e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd8836299e4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd8836299e4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1cc4ea55cf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1cc4ea55cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x34e415ad45
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x34e415ad45

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6d1c5a8e3f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6d1c5a8e3f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc04ca0fa30
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc04ca0fa30

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf52f4f8f28
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf52f4f8f28

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x51a0e68bea
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x51a0e68bea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3165fdbcfe
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3165fdbcfe

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa859967481
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa859967481

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x224bece689
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x224bece689

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbd713bdb59
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbd713bdb59

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfd474036b4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfd474036b4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb9dfb25310
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb9dfb25310

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd3680e5a42
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd3680e5a42

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6f77810f5a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6f77810f5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc44ed931d3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc44ed931d3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7cf1151e87
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7cf1151e87

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1d482fc2d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1d482fc2d5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd820fdc5cf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd820fdc5cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7d7c7acee5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7d7c7acee5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x08d1aa00ff
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x08d1aa00ff

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc18fcd71a4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc18fcd71a4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5a6a19e8d1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5a6a19e8d1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x89804244b8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x89804244b8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xda935cee43
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xda935cee43

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3069bb6aa9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3069bb6aa9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe044bd2c23
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe044bd2c23

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2b95c48e39
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2b95c48e39

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x58ae761753
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x58ae761753

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x53307412bd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x53307412bd

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x089462980a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x089462980a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6fa8af5b25
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6fa8af5b25

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x091865d651
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x091865d651

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9505d1cbf8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9505d1cbf8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ba3dd568a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ba3dd568a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc87ce1e2ac
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc87ce1e2ac

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7ddb71c0ee
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7ddb71c0ee

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x46bfbce567
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x46bfbce567

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x19cd6e0f18
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x19cd6e0f18

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x49cefb0057
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x49cefb0057

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5dfa40dde2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5dfa40dde2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x73500e2083
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x73500e2083

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfb18a19b8e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfb18a19b8e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x88d48ef4df
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x88d48ef4df

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x6d0f2afd55
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x6d0f2afd55

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7916fdb1c0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7916fdb1c0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa1980e816b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa1980e816b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x079a9b9dc3
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x079a9b9dc3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa7b43f440a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa7b43f440a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2a95e33ee4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2a95e33ee4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x503bc80f51
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x503bc80f51

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd8b1acd25f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd8b1acd25f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5055a691de
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5055a691de

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x504b0b741f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x504b0b741f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xab04fe5ef2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xab04fe5ef2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd455baa94c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd455baa94c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe6968e02de
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe6968e02de

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcb8ca7cd05
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcb8ca7cd05

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1c7737e25b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1c7737e25b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xda3cca122d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xda3cca122d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbd1fcd25c0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbd1fcd25c0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xaa21aaf53e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xaa21aaf53e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x706c3024ea
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x706c3024ea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x01f0c51ed0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x01f0c51ed0

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8d00db04d9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8d00db04d9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa8183624ae
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa8183624ae

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x564f9b46e5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x564f9b46e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3532e5e712
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3532e5e712

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd92b68be76
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd92b68be76

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x61e00b427d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x61e00b427d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbd925b11f6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbd925b11f6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x55e4f83ebb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x55e4f83ebb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2e38454e8d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2e38454e8d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2193332f66
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2193332f66

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x209592185a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x209592185a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2b15d8a00c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2b15d8a00c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf7b6efecf7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf7b6efecf7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb3a6d054d7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb3a6d054d7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x113df11625
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x113df11625

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8f4eeae4cb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8f4eeae4cb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x23dbaf4738
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x23dbaf4738

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2a6f63a4d8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2a6f63a4d8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x741795215f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x741795215f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xceb240d693
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xceb240d693

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x7c179b6957
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x7c179b6957

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3256cac19f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3256cac19f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb21bc45281
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb21bc45281

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbdeaea3aaf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbdeaea3aaf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd97b57b598
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd97b57b598

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xea1c1f999a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xea1c1f999a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ac0fb7646
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ac0fb7646

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0ba1514e5a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0ba1514e5a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe2e3332e03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe2e3332e03

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc4d0e4d1a8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc4d0e4d1a8

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcba297853f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcba297853f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfb6a3e64f5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfb6a3e64f5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x70dcb910c3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x70dcb910c3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2371494e54
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2371494e54

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x22e81bf064
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x22e81bf064

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x59044eec8f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x59044eec8f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb843486576
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb843486576

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x78d6771431
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x78d6771431

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x136dc87b19
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x136dc87b19

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa52fc87fb5
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa52fc87fb5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xbaca6b82d4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xbaca6b82d4

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3acf1fcf4e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3acf1fcf4e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1ca16f7ac1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1ca16f7ac1

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdcead4cfc6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdcead4cfc6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x61680b4cd3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x61680b4cd3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x522109c631
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x522109c631

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x49310c7921
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x49310c7921

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd74d845bb9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd74d845bb9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9d81222f83
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9d81222f83

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xd7a2411ff6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xd7a2411ff6

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1cd47f86b3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1cd47f86b3

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5aa3585b55
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5aa3585b55

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x370842a5be
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x370842a5be

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x4f2ee51d9b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x4f2ee51d9b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x5259fd7c6f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x5259fd7c6f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x71956704b2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x71956704b2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x464d50c4c9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x464d50c4c9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb4192bdc32
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb4192bdc32

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x16bd8c835e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x16bd8c835e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xc2dc628aa2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xc2dc628aa2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x35fab6c715
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x35fab6c715

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9b1a13189e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9b1a13189e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb8fc58ea7e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb8fc58ea7e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1961388766
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1961388766

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x0b46a27d70
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x0b46a27d70

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x8b7dd8b1ea
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x8b7dd8b1ea

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x466ffb1b29
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x466ffb1b29

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x274498d2f9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x274498d2f9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x60b9d7993a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x60b9d7993a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf5e161fe4a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf5e161fe4a

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x136e410947
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x136e410947

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9ac3902537
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9ac3902537

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x1c7a9359cc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x1c7a9359cc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xa3ebd8b478
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xa3ebd8b478

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2526495056
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2526495056

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x44b78dad75
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x44b78dad75

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe25b8e24e7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe25b8e24e7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2754839a7c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2754839a7c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb96f8c9954
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb96f8c9954

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe3b82e2ff7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe3b82e2ff7

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x833128a3e2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x833128a3e2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x9e9398f70f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x9e9398f70f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf8a0532ad9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf8a0532ad9

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3acd26a5e5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3acd26a5e5

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xcac89d6aee
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xcac89d6aee

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x13262d154b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x13262d154b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xfa7c377603
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xfa7c377603

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb79768bdfb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb79768bdfb

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x016706c81d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x016706c81d

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x595fbee1dc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x595fbee1dc

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xf50bba235e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xf50bba235e

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xe48427c6cf
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xe48427c6cf

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x962c07a85f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x962c07a85f

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x3b3d67940c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x3b3d67940c

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x2cdb102d03
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x2cdb102d03

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xb0d7ed88c2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.xb0d7ed88c2

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.xdec88ca21b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.xdec88ca21b

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x96a33bcf10
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort37ddfb6d61e2.x96a33bcf10

namespace JapanTaxLaw.BulkShort37ddfb6d61e2.x15c7953494
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort37ddfb6d61e2.x15c7953494
