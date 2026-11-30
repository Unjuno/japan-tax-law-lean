import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0fc3efe5d2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0fc3efe5d2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x87bec389d3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x87bec389d3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x35f0894ac2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x35f0894ac2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0e82de9771
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0e82de9771

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4ab77691ff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x4ab77691ff

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa2e91f3403
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa2e91f3403

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x28d6b5f785
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x28d6b5f785

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa036ec3793
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa036ec3793

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6a1dc82984
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6a1dc82984

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x432381de09
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x432381de09

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x49240eb96d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x49240eb96d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x92764b6233
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x92764b6233

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x537f5e7e00
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x537f5e7e00

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6a688c9958
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x6a688c9958

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x055c2562bb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x055c2562bb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5bac5e8115
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x5bac5e8115

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6bfd4a3568
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6bfd4a3568

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x699b6f7269
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x699b6f7269

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb7e93dbc13
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb7e93dbc13

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa153ee90eb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa153ee90eb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x41e53996d8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x41e53996d8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe2350b42f7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe2350b42f7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2d9fa227a8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2d9fa227a8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1f539e9d2b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1f539e9d2b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf74f950065
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf74f950065

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9071764719
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9071764719

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4e592fa788
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x4e592fa788

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3b9a333656
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x3b9a333656

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9238df050e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x9238df050e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x301d44271f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x301d44271f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xcb4bb5351c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xcb4bb5351c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf6872ea38a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xf6872ea38a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0d9953a3f3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x0d9953a3f3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4cb2046737
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x4cb2046737

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf46c665765
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf46c665765

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd01f41750e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xd01f41750e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8203cf1cb2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x8203cf1cb2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7e5d908c57
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7e5d908c57

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x02a584352f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x02a584352f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb14f908fc5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb14f908fc5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x60afb7cac7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x60afb7cac7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc5b50a167e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc5b50a167e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe9ac2e0335
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe9ac2e0335

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa87aaac5fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa87aaac5fa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc1d10dff0f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc1d10dff0f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x191e7adfb3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x191e7adfb3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x97a653e6b8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x97a653e6b8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3c6f370403
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3c6f370403

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc4cc4b9100
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc4cc4b9100

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x61861585e0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x61861585e0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x707b4463d4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x707b4463d4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7087e698aa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7087e698aa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x50d8312320
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x50d8312320

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc19a879dbe
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc19a879dbe

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2db99d7573
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x2db99d7573

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc7a994dca0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc7a994dca0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x40cd44a517
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x40cd44a517

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xeeea264c57
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xeeea264c57

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf64a19f2ad
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xf64a19f2ad

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x76dbd0ff33
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x76dbd0ff33

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xce1451be51
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xce1451be51

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x65ba653550
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x65ba653550

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x690d7f7c2c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x690d7f7c2c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x50b4f80608
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x50b4f80608

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x28fb7b6285
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x28fb7b6285

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x593047a44d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x593047a44d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xec8cb0347d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xec8cb0347d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf69709e267
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xf69709e267

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x79a144c3f1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x79a144c3f1

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfcb9ec5ee5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xfcb9ec5ee5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x72ece212b8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x72ece212b8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd195efcef0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xd195efcef0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x72fc3a3f67
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x72fc3a3f67

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaa23edafa6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xaa23edafa6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x77a425e3f4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x77a425e3f4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0fa6f9c6f5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x0fa6f9c6f5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2cd94929c3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x2cd94929c3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xdc32ca01fa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xdc32ca01fa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x799e455c81
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x799e455c81

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1c766f258a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x1c766f258a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2098e3a900
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x2098e3a900

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe81c2c3acb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe81c2c3acb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6052cf81c3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x6052cf81c3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x23db326da6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x23db326da6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x41df09faef
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x41df09faef

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x71e639810d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x71e639810d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xdab2d47080
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xdab2d47080

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4e2e7d598c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x4e2e7d598c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4ba07980c4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x4ba07980c4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb86e6e0f80
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xb86e6e0f80

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x65ecf32075
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x65ecf32075

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfedff1c9bd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xfedff1c9bd

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x499b73ef5a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x499b73ef5a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8ce1d57295
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x8ce1d57295

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x814c85f2b1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x814c85f2b1

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe08e8147c5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe08e8147c5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x12302d1d4f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x12302d1d4f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbb54a39319
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xbb54a39319

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x12b2425648
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x12b2425648

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x985a745cd5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x985a745cd5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x12e9c50476
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x12e9c50476

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xffb60e97fe
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xffb60e97fe

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaeb31c1c40
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xaeb31c1c40

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x381f58eff7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x381f58eff7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6157fff38c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6157fff38c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6c02d6a274
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6c02d6a274

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7a108d9ab3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x7a108d9ab3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe84c730850
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe84c730850

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf80f8d32c7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf80f8d32c7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9b6cab9019
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9b6cab9019

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2b6b8e0519
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2b6b8e0519

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x23a0b7c773
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x23a0b7c773

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xeaded38fd4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xeaded38fd4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8ee41268a5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x8ee41268a5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xcc1804cd85
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xcc1804cd85

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd6b5f24ec0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xd6b5f24ec0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9d5aa1fbc2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9d5aa1fbc2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x04289a6a01
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x04289a6a01

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaa994c3fdb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xaa994c3fdb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9cff178679
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9cff178679

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfafb3b5807
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xfafb3b5807

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x05db7abe12
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x05db7abe12

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2835df9130
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2835df9130

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa329b146ac
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa329b146ac

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xffd4140572
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xffd4140572

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2dd8c88b57
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2dd8c88b57

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd55dfb9ce4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xd55dfb9ce4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x31b2594d51
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x31b2594d51

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaf1e053d9e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xaf1e053d9e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x39e3a82c36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x39e3a82c36

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd0558e7b18
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xd0558e7b18

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc75594bc2a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc75594bc2a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x082d8ed16d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x082d8ed16d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc8b9d267d0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc8b9d267d0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6232a3d635
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6232a3d635

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc947da6527
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc947da6527

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x617935f17a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x617935f17a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0d9c88d409
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x0d9c88d409

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xae5df1bc55
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xae5df1bc55

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfdd91a808e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xfdd91a808e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa855036d8d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xa855036d8d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7e4c344956
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7e4c344956

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7ec8bc1a67
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7ec8bc1a67

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x664c8ebe0d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x664c8ebe0d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x688f02465c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x688f02465c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xab38d75a72
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xab38d75a72

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0afe4829c7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0afe4829c7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfb3ed16217
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xfb3ed16217

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9d45088e36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9d45088e36

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe053e1ed13
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe053e1ed13

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc8e3ad3dea
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc8e3ad3dea

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc5e9efa7f6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc5e9efa7f6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbd7b6532fe
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xbd7b6532fe

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5aeebdeaca
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x5aeebdeaca

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x26b3f6022f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x26b3f6022f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x808784cb0b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x808784cb0b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa53cecef41
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa53cecef41

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3c5d092596
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3c5d092596

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x49dcdd63ef
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x49dcdd63ef

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xda5c65a6ba
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xda5c65a6ba

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe91774bac2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe91774bac2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8c8a67dd73
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x8c8a67dd73

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb9dd294316
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb9dd294316

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4c165bbfdd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x4c165bbfdd

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa8f39e7fbd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xa8f39e7fbd

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x59b34d6398
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x59b34d6398

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb0b7dd456a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xb0b7dd456a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5c82e00eeb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x5c82e00eeb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5bd1f5e1e7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x5bd1f5e1e7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaa2ed89ba4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xaa2ed89ba4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x39ae5e3c60
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x39ae5e3c60

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x076544398b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x076544398b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xdddd271394
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xdddd271394

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x228f25c61e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x228f25c61e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3e05781039
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3e05781039

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe8cbe1589c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe8cbe1589c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x76d5a80a64
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x76d5a80a64

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf0e8915fbf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf0e8915fbf

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x62de562a4f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x62de562a4f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd6952ddcf2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xd6952ddcf2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaf1828df24
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xaf1828df24

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1d7af508a4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1d7af508a4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7e653419fa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7e653419fa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xdd29ca7a4b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xdd29ca7a4b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1f698ed4bc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1f698ed4bc

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x652a14b1a9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x652a14b1a9

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8ddf4c5383
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x8ddf4c5383

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0fbd43420e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0fbd43420e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xeafc760521
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xeafc760521

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4b5b20788f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x4b5b20788f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x842b4f7dc6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x842b4f7dc6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe1a8ced820
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe1a8ced820

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1462062541
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x1462062541

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7d0928dba5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x7d0928dba5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa6d6fca9e8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa6d6fca9e8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4489e92398
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x4489e92398

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2881c7d49d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2881c7d49d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa9f207aa4a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa9f207aa4a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbfcd931ce9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xbfcd931ce9

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x07483258cb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x07483258cb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb11c15ca12
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb11c15ca12

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x55def8883e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x55def8883e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb372af55d6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb372af55d6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe68e3bc8c9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe68e3bc8c9

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa809d10a08
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa809d10a08

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe88ecdacde
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe88ecdacde

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfec55f26a6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xfec55f26a6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3190205ecb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3190205ecb

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8c8c5f50ca
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x8c8c5f50ca

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x9d00ae61fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x9d00ae61fa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x18f62e3aca
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x18f62e3aca

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbbf3aa4f18
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xbbf3aa4f18

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7f5c142ac3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x7f5c142ac3

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x724c0f4cca
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x724c0f4cca

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa95b365f27
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa95b365f27

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xfa60aac9c2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xfa60aac9c2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x77f511c10f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x77f511c10f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x828a016b2b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x828a016b2b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa3d6eb675b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa3d6eb675b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5c81082203
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x5c81082203

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6d12289c9f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6d12289c9f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x39403fb900
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x39403fb900

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7ec8db5db2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x7ec8db5db2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x71c58ef1c2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x71c58ef1c2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa8c23379c9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa8c23379c9

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2b3d9c1a21
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2b3d9c1a21

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1775fe8a10
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1775fe8a10

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc17b5b4984
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc17b5b4984

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xccd3fe3ee6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xccd3fe3ee6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd359fdf555
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xd359fdf555

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe2bc737023
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe2bc737023

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x200c2b74fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x200c2b74fa

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb3dd8a5997
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb3dd8a5997

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2bdca2566a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2bdca2566a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc80caf5ee6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc80caf5ee6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0a5c2a67a6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0a5c2a67a6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5d5407176d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x5d5407176d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa5c50ca722
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa5c50ca722

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x52102ce3fc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x52102ce3fc

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8d7a9b243b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x8d7a9b243b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe374888a9c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe374888a9c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf497f06157
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf497f06157

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xac72f76797
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xac72f76797

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x17b6a5bf73
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x17b6a5bf73

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbc1a538e36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xbc1a538e36

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5f7307ac20
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x5f7307ac20

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2f28e4eb80
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x2f28e4eb80

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x17b6ced6b5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x17b6ced6b5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x72c81bde94
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x72c81bde94

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xab5bbccc2e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xab5bbccc2e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x164857075a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x164857075a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x78051d23ee
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x78051d23ee

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf19f67bb7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xf19f67bb7d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2e9b0681a2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2e9b0681a2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaae12c46fc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xaae12c46fc

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x23cc1fbeff
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x23cc1fbeff

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xff59645502
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xff59645502

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x23eef18728
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x23eef18728

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x56a87a4ed7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x56a87a4ed7

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x22bae888d8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x22bae888d8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd198b23830
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xd198b23830

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x7dd621653c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x7dd621653c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x379783abe6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x379783abe6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xaa621c4920
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xaa621c4920

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x403cae1d50
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x403cae1d50

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xd868743b9a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xd868743b9a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1b0d8cb53b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1b0d8cb53b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc15224498a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xc15224498a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6c4aa14f9f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6c4aa14f9f

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xa99dce4367
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xa99dce4367

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3a966827f8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3a966827f8

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x640f0e3392
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x640f0e3392

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x3510c7f9b2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x3510c7f9b2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x248d40911e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x248d40911e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x0faac46561
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x0faac46561

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x57975078df
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x57975078df

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xbe320f3bf5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xbe320f3bf5

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8fbd4812f4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x8fbd4812f4

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc312570872
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc312570872

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x356db85f1e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x356db85f1e

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x5fca4859e1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x5fca4859e1

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xf9ea02490a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xf9ea02490a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x97fdc9e8a2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x97fdc9e8a2

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x97e36732e6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x97e36732e6

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2a569f3392
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x2a569f3392

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xdd0e7c756c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xdd0e7c756c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xecedbfab19
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xecedbfab19

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x726670717b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x726670717b

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x8c37c2c08a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x8c37c2c08a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe8ce7cee97
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xe8ce7cee97

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x2d65e9322c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x2d65e9322c

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xc72c069610
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xc72c069610

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x46d4dd4c57
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x46d4dd4c57

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xb19dd1f4c0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.xb19dd1f4c0

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x64981a7e59
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x64981a7e59

namespace JapanTaxLaw.BulkShortdcda7bd737c2.xe9a9435bea
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.xe9a9435bea

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x6797c47b12
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x6797c47b12

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x604b05773a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShortdcda7bd737c2.x604b05773a

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x4fb1339c2d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x4fb1339c2d

namespace JapanTaxLaw.BulkShortdcda7bd737c2.x1affda7dd3
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShortdcda7bd737c2.x1affda7dd3
