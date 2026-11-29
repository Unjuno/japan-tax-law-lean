import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShort5df70505cc6e.x617a9bc0f7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x617a9bc0f7

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcb5ffc0ad9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcb5ffc0ad9

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7345c31960
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7345c31960

namespace JapanTaxLaw.BulkShort5df70505cc6e.x02a68f32fa
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x02a68f32fa

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4f397661d9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4f397661d9

namespace JapanTaxLaw.BulkShort5df70505cc6e.xae53a26a97
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xae53a26a97

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5678b264ee
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5678b264ee

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4bfbe49a32
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4bfbe49a32

namespace JapanTaxLaw.BulkShort5df70505cc6e.x59819d32f5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x59819d32f5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3c7f52f660
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3c7f52f660

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf925683c00
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf925683c00

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfcd8c7fabe
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfcd8c7fabe

namespace JapanTaxLaw.BulkShort5df70505cc6e.xdbe691196a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xdbe691196a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc694a05449
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc694a05449

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa892829d8e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa892829d8e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd6c76d302f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xd6c76d302f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x39a1f457a6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x39a1f457a6

namespace JapanTaxLaw.BulkShort5df70505cc6e.x24487671f1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x24487671f1

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfa17a77d07
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xfa17a77d07

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb118358d52
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb118358d52

namespace JapanTaxLaw.BulkShort5df70505cc6e.x18bb42d304
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x18bb42d304

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb96abd3dca
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb96abd3dca

namespace JapanTaxLaw.BulkShort5df70505cc6e.x10dea66770
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x10dea66770

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcc50a8ea11
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xcc50a8ea11

namespace JapanTaxLaw.BulkShort5df70505cc6e.x845ba30903
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x845ba30903

namespace JapanTaxLaw.BulkShort5df70505cc6e.x778b00d241
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x778b00d241

namespace JapanTaxLaw.BulkShort5df70505cc6e.x522bc79855
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x522bc79855

namespace JapanTaxLaw.BulkShort5df70505cc6e.x348110c0d4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x348110c0d4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x99c3948795
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x99c3948795

namespace JapanTaxLaw.BulkShort5df70505cc6e.x900a77706f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x900a77706f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3fcab90816
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3fcab90816

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe7e197ae0a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe7e197ae0a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x80b0fd25bf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x80b0fd25bf

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb5947d7c2f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xb5947d7c2f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4a3e314ca3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x4a3e314ca3

namespace JapanTaxLaw.BulkShort5df70505cc6e.x69e08d3846
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x69e08d3846

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf2acd79b58
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf2acd79b58

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2f4f002e7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2f4f002e7d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8503ab9833
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8503ab9833

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9ca187d50c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9ca187d50c

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc9600abc0e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc9600abc0e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa6b146c5de
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa6b146c5de

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4020b9d349
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x4020b9d349

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2aa65098cb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x2aa65098cb

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbfc3dcd00c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbfc3dcd00c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6beb29c654
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6beb29c654

namespace JapanTaxLaw.BulkShort5df70505cc6e.x918d595193
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x918d595193

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfdd4ab83da
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfdd4ab83da

namespace JapanTaxLaw.BulkShort5df70505cc6e.x907e02c5e9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x907e02c5e9

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf6d6037bda
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xf6d6037bda

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4f7a85a591
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x4f7a85a591

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0b710f2331
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x0b710f2331

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa74ed9bd08
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa74ed9bd08

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2f2dcf53ea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2f2dcf53ea

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe34db5a274
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe34db5a274

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfbe167e68d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfbe167e68d

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcbc97b34e9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcbc97b34e9

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0d86a5fc93
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0d86a5fc93

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3f974e6d5d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3f974e6d5d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6da6ee29d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6da6ee29d5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8b78c13f14
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8b78c13f14

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8c2a53eb0f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8c2a53eb0f

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb3c56ac296
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb3c56ac296

namespace JapanTaxLaw.BulkShort5df70505cc6e.x556108f57e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x556108f57e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb2ec452daa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb2ec452daa

namespace JapanTaxLaw.BulkShort5df70505cc6e.x11c1e55b14
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x11c1e55b14

namespace JapanTaxLaw.BulkShort5df70505cc6e.xef3fe86044
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xef3fe86044

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0198e8e6a1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0198e8e6a1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6b8d775686
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6b8d775686

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1720a6403a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1720a6403a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7a647d3d6d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x7a647d3d6d

namespace JapanTaxLaw.BulkShort5df70505cc6e.xada7845b29
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xada7845b29

namespace JapanTaxLaw.BulkShort5df70505cc6e.xab21209e77
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xab21209e77

namespace JapanTaxLaw.BulkShort5df70505cc6e.x28c673adb9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x28c673adb9

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd1a99d792e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd1a99d792e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe2196b4858
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xe2196b4858

namespace JapanTaxLaw.BulkShort5df70505cc6e.xeb38ffcca1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xeb38ffcca1

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd011ec173e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd011ec173e

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8235d7e29d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8235d7e29d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4551eb44ab
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4551eb44ab

namespace JapanTaxLaw.BulkShort5df70505cc6e.xff3c259317
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xff3c259317

namespace JapanTaxLaw.BulkShort5df70505cc6e.x89adfe4941
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x89adfe4941

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4002fec889
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4002fec889

namespace JapanTaxLaw.BulkShort5df70505cc6e.x36214f8f15
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x36214f8f15

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1e8de6adba
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1e8de6adba

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbce11ca66d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbce11ca66d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5e9e744440
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x5e9e744440

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1e9b048b2e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1e9b048b2e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc746f5605c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc746f5605c

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc9a390818b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc9a390818b

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc31880e132
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc31880e132

namespace JapanTaxLaw.BulkShort5df70505cc6e.xaebd5d9287
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xaebd5d9287

namespace JapanTaxLaw.BulkShort5df70505cc6e.x366c1ccf5c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x366c1ccf5c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5a4e2a34e8
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5a4e2a34e8

namespace JapanTaxLaw.BulkShort5df70505cc6e.x812521fc50
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x812521fc50

namespace JapanTaxLaw.BulkShort5df70505cc6e.xde30b5db41
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xde30b5db41

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfce031c94d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfce031c94d

namespace JapanTaxLaw.BulkShort5df70505cc6e.xab86ead299
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xab86ead299

namespace JapanTaxLaw.BulkShort5df70505cc6e.x84a47620f2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x84a47620f2

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1d82f0d78a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1d82f0d78a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcac8c8c102
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcac8c8c102

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8caff19b16
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8caff19b16

namespace JapanTaxLaw.BulkShort5df70505cc6e.x495ae031d3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x495ae031d3

namespace JapanTaxLaw.BulkShort5df70505cc6e.xac76d6ebfe
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xac76d6ebfe

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb096fe7512
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb096fe7512

namespace JapanTaxLaw.BulkShort5df70505cc6e.x69d8115ed9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x69d8115ed9

namespace JapanTaxLaw.BulkShort5df70505cc6e.x70a8946a29
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x70a8946a29

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa4b7204008
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa4b7204008

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7368ef2eb0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7368ef2eb0

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf536c13aec
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf536c13aec

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbfb1052ee5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbfb1052ee5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x32ba0b894c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x32ba0b894c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7f535acfa1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7f535acfa1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x09bfc812b5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x09bfc812b5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4ebaa9364e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4ebaa9364e

namespace JapanTaxLaw.BulkShort5df70505cc6e.x499c414c61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x499c414c61

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf17ad63b1a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf17ad63b1a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9b2a539180
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9b2a539180

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5531f5ab1a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5531f5ab1a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcd9394d909
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcd9394d909

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf8f75c4c99
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xf8f75c4c99

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb82cd513fb
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb82cd513fb

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa31d8b94a1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa31d8b94a1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x86c9bd3cf0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x86c9bd3cf0

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf768e60fc1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf768e60fc1

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcb686422f3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcb686422f3

namespace JapanTaxLaw.BulkShort5df70505cc6e.xad67f891b1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xad67f891b1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x65476c6448
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x65476c6448

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7f4a653f96
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7f4a653f96

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0fe4d175ec
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0fe4d175ec

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6870ca4620
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6870ca4620

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc557188fba
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc557188fba

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb56f0f4f73
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb56f0f4f73

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa6e4134d10
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa6e4134d10

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9bec2e33b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9bec2e33b6

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8a1de4f8f4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8a1de4f8f4

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf5852784aa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf5852784aa

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0b8206d051
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0b8206d051

namespace JapanTaxLaw.BulkShort5df70505cc6e.x45e5e905a4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x45e5e905a4

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd01589dbf2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd01589dbf2

namespace JapanTaxLaw.BulkShort5df70505cc6e.x88345e4d31
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x88345e4d31

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4d568b241b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4d568b241b

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf459a6199a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf459a6199a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xebd826f00c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xebd826f00c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x951c09acf7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x951c09acf7

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8dcae61b36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8dcae61b36

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8f3e4ec1cb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8f3e4ec1cb

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf3790fd5f2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf3790fd5f2

namespace JapanTaxLaw.BulkShort5df70505cc6e.x04068f0301
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x04068f0301

namespace JapanTaxLaw.BulkShort5df70505cc6e.x17da291a73
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x17da291a73

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6e3cffde02
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6e3cffde02

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd37fc205b1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd37fc205b1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x162c9970c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x162c9970c4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x70691939dc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x70691939dc

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8c7a4ee34f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8c7a4ee34f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x964b08bf0a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x964b08bf0a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd55d4859bd
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd55d4859bd

namespace JapanTaxLaw.BulkShort5df70505cc6e.xad341029d2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xad341029d2

namespace JapanTaxLaw.BulkShort5df70505cc6e.x401a235c8c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x401a235c8c

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe8ca60752d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe8ca60752d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0922e42e76
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0922e42e76

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfa95415f4e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfa95415f4e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf27a52094d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf27a52094d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x32fcf6c26d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x32fcf6c26d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1496bfafb9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1496bfafb9

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa534d0d96b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa534d0d96b

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9ea315ca4f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9ea315ca4f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x36c8030640
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x36c8030640

namespace JapanTaxLaw.BulkShort5df70505cc6e.x75a901d397
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x75a901d397

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc746591bc4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xc746591bc4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x51a5fa21c2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x51a5fa21c2

namespace JapanTaxLaw.BulkShort5df70505cc6e.xde27dab266
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xde27dab266

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd6883603ef
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd6883603ef

namespace JapanTaxLaw.BulkShort5df70505cc6e.xef0aaef5e5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xef0aaef5e5

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf341798852
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf341798852

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd6399399e3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd6399399e3

namespace JapanTaxLaw.BulkShort5df70505cc6e.x20a9dbbcb4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x20a9dbbcb4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0f3b40a13f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0f3b40a13f

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb261fe17ed
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb261fe17ed

namespace JapanTaxLaw.BulkShort5df70505cc6e.x27a9ecfe22
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x27a9ecfe22

namespace JapanTaxLaw.BulkShort5df70505cc6e.xdd4b4db4ab
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xdd4b4db4ab

namespace JapanTaxLaw.BulkShort5df70505cc6e.x999ef7ecfe
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x999ef7ecfe

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe9144dce57
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe9144dce57

namespace JapanTaxLaw.BulkShort5df70505cc6e.x209b92e79a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x209b92e79a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x96fb4c6618
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x96fb4c6618

namespace JapanTaxLaw.BulkShort5df70505cc6e.xaf0dc7d7fe
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xaf0dc7d7fe

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbbda61bc62
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbbda61bc62

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbb7022b26a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbb7022b26a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa00b389c81
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa00b389c81

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5451a45743
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5451a45743

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc7c3bab0ae
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc7c3bab0ae

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc4d04254e2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc4d04254e2

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5254e0092a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5254e0092a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x83b428c59e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x83b428c59e

namespace JapanTaxLaw.BulkShort5df70505cc6e.x33bb87bc9e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x33bb87bc9e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb0c4b28ad0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb0c4b28ad0

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb8329b3a81
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb8329b3a81

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7f0300721d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7f0300721d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x946f060733
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x946f060733

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbe34a59526
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbe34a59526

namespace JapanTaxLaw.BulkShort5df70505cc6e.xdcf58db3e8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xdcf58db3e8

namespace JapanTaxLaw.BulkShort5df70505cc6e.x51eecbc923
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x51eecbc923

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe94a29d6b0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe94a29d6b0

namespace JapanTaxLaw.BulkShort5df70505cc6e.xef30a9fcb4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xef30a9fcb4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x407d728971
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x407d728971

namespace JapanTaxLaw.BulkShort5df70505cc6e.x17463833c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x17463833c4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x269dd8659d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x269dd8659d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x69e50056eb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x69e50056eb

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb25ac5779b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb25ac5779b

namespace JapanTaxLaw.BulkShort5df70505cc6e.x221d75533d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x221d75533d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x1b21b3075e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x1b21b3075e

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb0f3a3cf00
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb0f3a3cf00

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6f82fd0ef4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6f82fd0ef4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3c9c2304f6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3c9c2304f6

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6b74847325
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6b74847325

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3a550588a1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3a550588a1

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf88710db58
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf88710db58

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9e1a83fe6e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9e1a83fe6e

namespace JapanTaxLaw.BulkShort5df70505cc6e.x618694cf1b
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x618694cf1b

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc314b8925c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc314b8925c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6844678b38
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6844678b38

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd074db2a72
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd074db2a72

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7f0f5fe72a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7f0f5fe72a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd4a404d07a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd4a404d07a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4b0d1b1613
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4b0d1b1613

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa3c5a71584
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa3c5a71584

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb01a4be5f5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb01a4be5f5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6e10694b90
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6e10694b90

namespace JapanTaxLaw.BulkShort5df70505cc6e.xea7f1aad32
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xea7f1aad32

namespace JapanTaxLaw.BulkShort5df70505cc6e.xbb240f854a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xbb240f854a

namespace JapanTaxLaw.BulkShort5df70505cc6e.xcc3f5c6ca0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xcc3f5c6ca0

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd0bed070e1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd0bed070e1

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4a2f33033f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4a2f33033f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x056749b7c0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x056749b7c0

namespace JapanTaxLaw.BulkShort5df70505cc6e.x65fcee98ad
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x65fcee98ad

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa7e24dc149
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa7e24dc149

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3fb2fd4247
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3fb2fd4247

namespace JapanTaxLaw.BulkShort5df70505cc6e.x93db9f8bd6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x93db9f8bd6

namespace JapanTaxLaw.BulkShort5df70505cc6e.xada8485e86
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xada8485e86

namespace JapanTaxLaw.BulkShort5df70505cc6e.xec5cc20dfd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xec5cc20dfd

namespace JapanTaxLaw.BulkShort5df70505cc6e.x327c9b166e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x327c9b166e

namespace JapanTaxLaw.BulkShort5df70505cc6e.x111850890c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x111850890c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x57e87ec1aa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x57e87ec1aa

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc23d2e4515
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc23d2e4515

namespace JapanTaxLaw.BulkShort5df70505cc6e.xa7395ab6c3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xa7395ab6c3

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe3adcbb431
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe3adcbb431

namespace JapanTaxLaw.BulkShort5df70505cc6e.x53cb8ba76d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x53cb8ba76d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x513fcb80d3
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x513fcb80d3

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3272ed0cba
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x3272ed0cba

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2408388a51
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2408388a51

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2a0311745b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2a0311745b

namespace JapanTaxLaw.BulkShort5df70505cc6e.x165669749a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x165669749a

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4f16cc1075
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4f16cc1075

namespace JapanTaxLaw.BulkShort5df70505cc6e.x74bb03ec58
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x74bb03ec58

namespace JapanTaxLaw.BulkShort5df70505cc6e.x9106dbd61c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x9106dbd61c

namespace JapanTaxLaw.BulkShort5df70505cc6e.xac30ef131d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xac30ef131d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x75d24235e8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x75d24235e8

namespace JapanTaxLaw.BulkShort5df70505cc6e.x979e17f687
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x979e17f687

namespace JapanTaxLaw.BulkShort5df70505cc6e.x723c637f09
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x723c637f09

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb4671222d4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb4671222d4

namespace JapanTaxLaw.BulkShort5df70505cc6e.xea6ea54155
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xea6ea54155

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7a6fe0836c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7a6fe0836c

namespace JapanTaxLaw.BulkShort5df70505cc6e.x08ecf44893
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x08ecf44893

namespace JapanTaxLaw.BulkShort5df70505cc6e.x55a8072c33
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x55a8072c33

namespace JapanTaxLaw.BulkShort5df70505cc6e.x4ce6e2bb93
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x4ce6e2bb93

namespace JapanTaxLaw.BulkShort5df70505cc6e.xec5284c2a5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xec5284c2a5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x640b2a1861
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x640b2a1861

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0de75abc91
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0de75abc91

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2fea2eec31
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x2fea2eec31

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8448814b06
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x8448814b06

namespace JapanTaxLaw.BulkShort5df70505cc6e.x87c3646aaa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.x87c3646aaa

namespace JapanTaxLaw.BulkShort5df70505cc6e.xaf6bef4a3c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xaf6bef4a3c

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf819f5fcec
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xf819f5fcec

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0fd6ed5fb5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0fd6ed5fb5

namespace JapanTaxLaw.BulkShort5df70505cc6e.xc344e1c2f4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xc344e1c2f4

namespace JapanTaxLaw.BulkShort5df70505cc6e.x52cb04941b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x52cb04941b

namespace JapanTaxLaw.BulkShort5df70505cc6e.x795ca50bb7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x795ca50bb7

namespace JapanTaxLaw.BulkShort5df70505cc6e.x5448100f13
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x5448100f13

namespace JapanTaxLaw.BulkShort5df70505cc6e.x7c2f0e6f03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x7c2f0e6f03

namespace JapanTaxLaw.BulkShort5df70505cc6e.x672671d220
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x672671d220

namespace JapanTaxLaw.BulkShort5df70505cc6e.x3c40935fc5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x3c40935fc5

namespace JapanTaxLaw.BulkShort5df70505cc6e.x8cc6497992
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x8cc6497992

namespace JapanTaxLaw.BulkShort5df70505cc6e.x37fa2c35f6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x37fa2c35f6

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf257f41fe4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf257f41fe4

namespace JapanTaxLaw.BulkShort5df70505cc6e.xb7454cb6db
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xb7454cb6db

namespace JapanTaxLaw.BulkShort5df70505cc6e.xfd53950ed9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xfd53950ed9

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2489340511
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2489340511

namespace JapanTaxLaw.BulkShort5df70505cc6e.xaf7e4a0e77
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xaf7e4a0e77

namespace JapanTaxLaw.BulkShort5df70505cc6e.x72fa5ce216
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x72fa5ce216

namespace JapanTaxLaw.BulkShort5df70505cc6e.x2099f5f290
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x2099f5f290

namespace JapanTaxLaw.BulkShort5df70505cc6e.xf050078959
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xf050078959

namespace JapanTaxLaw.BulkShort5df70505cc6e.x6eba55315b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x6eba55315b

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe366465dd8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort5df70505cc6e.xe366465dd8

namespace JapanTaxLaw.BulkShort5df70505cc6e.xe05326fa8d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xe05326fa8d

namespace JapanTaxLaw.BulkShort5df70505cc6e.x70fa82cb87
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x70fa82cb87

namespace JapanTaxLaw.BulkShort5df70505cc6e.x03e824e16f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x03e824e16f

namespace JapanTaxLaw.BulkShort5df70505cc6e.xce616fa87f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xce616fa87f

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0eac60d222
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0eac60d222

namespace JapanTaxLaw.BulkShort5df70505cc6e.x0b49113f83
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort5df70505cc6e.x0b49113f83

namespace JapanTaxLaw.BulkShort5df70505cc6e.xd2f7514aae
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort5df70505cc6e.xd2f7514aae
