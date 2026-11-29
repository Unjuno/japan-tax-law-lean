import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1efc5aa8de
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1efc5aa8de

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xcfdf41b725
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xcfdf41b725

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf0f0d4f141
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf0f0d4f141

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xde893c1c26
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xde893c1c26

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1a95b7153f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1a95b7153f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8f8e1b39f3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x8f8e1b39f3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x436874d09f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x436874d09f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc25c7b5580
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc25c7b5580

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x21b1c27bf9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x21b1c27bf9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb373c39df2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb373c39df2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4d952c25b2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x4d952c25b2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xcca8c0b7a0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xcca8c0b7a0

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9e5ecc55a4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9e5ecc55a4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x50a6fe85ef
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x50a6fe85ef

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x70bbb7a1c9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x70bbb7a1c9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5de84f0b00
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5de84f0b00

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb263a95486
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb263a95486

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb29004ccc5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb29004ccc5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdae626cfd9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdae626cfd9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc1641e9e24
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc1641e9e24

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x784ae50003
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x784ae50003

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x39b6084edf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x39b6084edf

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd538f0d283
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd538f0d283

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb029afcd5b
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb029afcd5b

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3a9e4e94cd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3a9e4e94cd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x362d624d55
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x362d624d55

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xcb73b1ee7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xcb73b1ee7d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x569912bcca
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x569912bcca

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf1e3ca9524
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf1e3ca9524

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfca760360f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfca760360f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xac60ad3db6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xac60ad3db6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x811cadc8e8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x811cadc8e8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0930c8f47e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0930c8f47e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7778356e0f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7778356e0f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc982dee393
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc982dee393

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0df152c8d4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0df152c8d4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5e22a64790
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5e22a64790

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x177d1ec8ea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x177d1ec8ea

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0249e5c1e7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0249e5c1e7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5f3ba2dc9d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x5f3ba2dc9d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0721926664
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0721926664

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7ff85dd789
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x7ff85dd789

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x38b8dbaa64
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x38b8dbaa64

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xda125512b2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xda125512b2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc810e9f881
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc810e9f881

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x756b900478
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x756b900478

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7f1dbbfbc4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7f1dbbfbc4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9dc95923a6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9dc95923a6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0be96fab61
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x0be96fab61

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1b58c226dc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1b58c226dc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1eb9c998f8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1eb9c998f8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd7cd3a9d3d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd7cd3a9d3d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x15208ce395
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x15208ce395

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6329f9bbc6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6329f9bbc6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x50b1109ebd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x50b1109ebd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x25a223cd52
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x25a223cd52

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7fe0f69860
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7fe0f69860

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd8a8ba9172
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd8a8ba9172

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd9aeb26324
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xd9aeb26324

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x30c6bbd3e2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x30c6bbd3e2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x595e072c75
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x595e072c75

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe344d6fe4d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe344d6fe4d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9897fa6fa0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9897fa6fa0

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x73c3b2bacc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x73c3b2bacc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x93d48a8176
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x93d48a8176

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6c93683075
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6c93683075

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdcffb4ddd5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdcffb4ddd5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6971d5c6e0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6971d5c6e0

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdb1c715f61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdb1c715f61

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa3743f0291
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa3743f0291

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe80b49d422
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xe80b49d422

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x25810caf6c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x25810caf6c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd212850a60
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xd212850a60

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8c7e5f9c9b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x8c7e5f9c9b

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xaa7ce3da9f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xaa7ce3da9f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xbe15b37e04
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xbe15b37e04

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe391cf4e7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe391cf4e7d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xac41cb9c08
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xac41cb9c08

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x04bd9a84a5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x04bd9a84a5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd293a8dfa3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd293a8dfa3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xab570ed72b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xab570ed72b

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3f598c52fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3f598c52fa

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9d17c24eb5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9d17c24eb5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf800d15364
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf800d15364

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x471ab70d15
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x471ab70d15

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf9346722e2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf9346722e2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xaf07e794e4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xaf07e794e4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc7e72a4193
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc7e72a4193

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x87a1d82d8c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x87a1d82d8c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdf96ab00a8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdf96ab00a8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3c4e3e6307
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3c4e3e6307

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3e5b8d12a3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3e5b8d12a3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe57986c2f7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xe57986c2f7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe853f644a5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xe853f644a5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc885b12db9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xc885b12db9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9da742557d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x9da742557d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4c462a0e57
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x4c462a0e57

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x426a6e2104
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x426a6e2104

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfb749422a4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfb749422a4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x107ade8a3d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x107ade8a3d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3147aa28ec
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3147aa28ec

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf9540a2162
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf9540a2162

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe277a61ac7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xe277a61ac7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x937b153f20
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x937b153f20

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x37c68d5bb0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x37c68d5bb0

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x78ebc7648c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x78ebc7648c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1bd262d23a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1bd262d23a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xad7fb4fa58
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xad7fb4fa58

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1160323783
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1160323783

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x74afdf2f84
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x74afdf2f84

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xff2156582a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xff2156582a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc0b00cc6db
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xc0b00cc6db

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xeca872d217
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xeca872d217

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5bf688a704
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5bf688a704

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd83e6800a9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd83e6800a9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x23320208fc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x23320208fc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x21a489a0ea
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x21a489a0ea

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb5b1089633
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xb5b1089633

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf1280b7266
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xf1280b7266

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa850f091c8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xa850f091c8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb1166e1663
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xb1166e1663

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xacb7f082a8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xacb7f082a8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x30c9ebadba
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x30c9ebadba

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x14057516ac
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x14057516ac

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x209b81a4b8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x209b81a4b8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8cab023c5e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8cab023c5e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5518292607
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5518292607

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfdb8739590
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfdb8739590

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x74fd937c40
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x74fd937c40

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfcc6365333
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfcc6365333

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9ff860c536
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9ff860c536

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4ed3530eb5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x4ed3530eb5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5760f3c3b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5760f3c3b7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf7ef264ebb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf7ef264ebb

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xbde4631251
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xbde4631251

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0befac0c6c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0befac0c6c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe7acf8dd0d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe7acf8dd0d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x33bb5d44f7
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x33bb5d44f7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6467dd7113
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6467dd7113

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7721b48411
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7721b48411

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9ddf1412ab
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9ddf1412ab

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5854c7312a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5854c7312a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4e8b61af63
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x4e8b61af63

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x52423beb45
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x52423beb45

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4f3f95d737
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x4f3f95d737

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x408823ceaf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x408823ceaf

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1396450280
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x1396450280

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x00903ed8c2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x00903ed8c2

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5af8988758
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5af8988758

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7476ea9232
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7476ea9232

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd070591156
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xd070591156

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xad41ed94ea
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xad41ed94ea

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc3d0ccad3a
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc3d0ccad3a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x753a18ff1e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x753a18ff1e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc0c90cd646
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc0c90cd646

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x005d46d83c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x005d46d83c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x10415f2c32
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x10415f2c32

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9aca91e26a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9aca91e26a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9575d1e67a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x9575d1e67a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x00a6d224b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x00a6d224b6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x99683b96b4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x99683b96b4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9b4e7690bc
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9b4e7690bc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc5715a272f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc5715a272f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0cc23d4755
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0cc23d4755

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe2117d3c7a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe2117d3c7a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x10f4ef80c1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x10f4ef80c1

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xeb393ac4c4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xeb393ac4c4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xceec58b02f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xceec58b02f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x4ad88fe78d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x4ad88fe78d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0a56c57e03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0a56c57e03

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdbdc033e1d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdbdc033e1d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfe304052de
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfe304052de

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe902d6574a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe902d6574a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x314e8fe603
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x314e8fe603

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x50698c3e04
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x50698c3e04

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x596ce69f21
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x596ce69f21

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc366e2906a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc366e2906a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3d6bcbd11d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3d6bcbd11d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xef41c3fbaf
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xef41c3fbaf

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe8f6facbdd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe8f6facbdd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdffd8f6967
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdffd8f6967

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb2b6bdfba3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb2b6bdfba3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3ad26e432d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x3ad26e432d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa882915efb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa882915efb

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x427260b3d9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x427260b3d9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf7aa5b8664
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf7aa5b8664

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x885710c2a7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x885710c2a7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfc5d642cd9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfc5d642cd9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa5d523d2f5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa5d523d2f5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5affbba435
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x5affbba435

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf238e4a68d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf238e4a68d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd5112e23a3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd5112e23a3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xee82a348b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xee82a348b7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x646d1dd04e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x646d1dd04e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8a12cb11d1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8a12cb11d1

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xad1c9765d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xad1c9765d5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5ddaf0c6c5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5ddaf0c6c5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xef2a8e9640
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xef2a8e9640

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1674ca06cc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1674ca06cc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x840b6f4867
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x840b6f4867

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe0474ecd4c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe0474ecd4c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xaf768e383e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xaf768e383e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x74d5b7d966
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x74d5b7d966

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc37f939aed
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc37f939aed

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7f06f20148
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7f06f20148

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdad5dc9c71
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdad5dc9c71

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9952a231de
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9952a231de

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdcc99f5bfd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdcc99f5bfd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf23ace24c3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf23ace24c3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb4e527cb4d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb4e527cb4d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6dd375617c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6dd375617c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9cfcd9dda7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9cfcd9dda7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb6c34ff869
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb6c34ff869

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x47b72efb4e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x47b72efb4e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x2f38a99e35
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x2f38a99e35

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd7b318926d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd7b318926d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x3ce6296033
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x3ce6296033

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x2c842c233d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x2c842c233d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x788efa7379
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x788efa7379

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7b67b3bb9f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x7b67b3bb9f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x24a9c0ab61
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x24a9c0ab61

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x08e0662525
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x08e0662525

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9145386d78
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9145386d78

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8aa7a156c5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8aa7a156c5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0c8de67f40
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0c8de67f40

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd583587914
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xd583587914

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfc403c20b6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xfc403c20b6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8097a83d65
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x8097a83d65

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7ebbef3d78
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7ebbef3d78

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1cb472919a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1cb472919a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x11cdf0c102
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x11cdf0c102

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x2688c672fb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x2688c672fb

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdafc57b054
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdafc57b054

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x05f13bc717
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x05f13bc717

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x859b400716
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x859b400716

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xfcf4bc851c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xfcf4bc851c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7fdf5b38e1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7fdf5b38e1

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x125692347e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x125692347e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6e9b03738d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x6e9b03738d

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb62024688b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb62024688b

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc665f37605
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc665f37605

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x005dd3db2e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x005dd3db2e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x0a0b9fb531
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x0a0b9fb531

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xcb34443c06
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xcb34443c06

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xbaa6c653bc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xbaa6c653bc

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x08cef2e0ef
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x08cef2e0ef

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x03efe12ceb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x03efe12ceb

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb52dd622a0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb52dd622a0

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x00976ba875
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x00976ba875

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xbf208d94bd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xbf208d94bd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x19682c5e0c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x19682c5e0c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa25cc07353
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa25cc07353

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1655746a27
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x1655746a27

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9fa92798b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9fa92798b7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb8e994b0f6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb8e994b0f6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x36daadf21f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x36daadf21f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8d89211c62
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8d89211c62

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x2c9c29b1b8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x2c9c29b1b8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xab28f93379
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xab28f93379

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x72398d6278
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x72398d6278

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc9b37bae74
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc9b37bae74

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x727a265e04
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x727a265e04

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf34bde200c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf34bde200c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8e37be96e4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8e37be96e4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd36d5f701e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd36d5f701e

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd8c5143595
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd8c5143595

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa711b180e7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xa711b180e7

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x1f4c0401cd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x1f4c0401cd

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xd3d764abc3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xd3d764abc3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5f27ab8b19
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5f27ab8b19

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x89984bf17a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x89984bf17a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc41d7079e3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xc41d7079e3

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xf24b658cf1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xf24b658cf1

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x95163e1db9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x95163e1db9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x2bc75cabad
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x2bc75cabad

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x9c0513fb2a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x9c0513fb2a

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x896b685cd5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x896b685cd5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xdd10dc62b4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xdd10dc62b4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa4adb021d8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa4adb021d8

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x7fc4e2fd65
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x7fc4e2fd65

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xa09ccb86ef
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xa09ccb86ef

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xda31f5cbb4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xda31f5cbb4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xb629eb0924
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xb629eb0924

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x685c9edf9f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x685c9edf9f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x8038474979
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x8038474979

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x633948aa2f
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x633948aa2f

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xff735a1382
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xff735a1382

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x529bad3fa6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x529bad3fa6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xac0c7e7c55
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xac0c7e7c55

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x25c4f7a2cb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x25c4f7a2cb

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x10d237b829
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x10d237b829

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x6a2c86e7c5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x6a2c86e7c5

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x261b54a477
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x261b54a477

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x866238add6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x866238add6

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x772d0aa830
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x772d0aa830

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xc78e51bb0c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.xc78e51bb0c

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x60717b50d4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortb1a02367ff0c.x60717b50d4

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x32d3274fb9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x32d3274fb9

namespace JapanTaxLaw.BulkShortb1a02367ff0c.x5873253c14
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.x5873253c14

namespace JapanTaxLaw.BulkShortb1a02367ff0c.xe4e7ece2dc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortb1a02367ff0c.xe4e7ece2dc
