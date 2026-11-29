import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1141674ef1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1141674ef1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2ef7b701e5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2ef7b701e5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xbedc1e9a8f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xbedc1e9a8f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe3ffead521
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe3ffead521

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xea76ec57f8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xea76ec57f8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd552662d0c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd552662d0c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xff19417b06
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xff19417b06

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0bbba362ff
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0bbba362ff

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0ab261bbc2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0ab261bbc2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5eba87b32b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5eba87b32b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd5d6ac8cc5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd5d6ac8cc5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xae63317bac
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xae63317bac

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe6f7b5a2d4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe6f7b5a2d4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1036159c89
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1036159c89

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x983a21f821
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x983a21f821

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2ef289ebc5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2ef289ebc5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe050833427
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe050833427

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x02ac605364
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x02ac605364

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa2cceb8058
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa2cceb8058

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe58262fdd0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe58262fdd0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0a1063a722
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0a1063a722

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x91171b282a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x91171b282a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf0b74caf50
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf0b74caf50

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x417db8f497
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x417db8f497

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x16c4347a36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x16c4347a36

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4c9efa2e55
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4c9efa2e55

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xcabfc551a8
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xcabfc551a8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x15da33ef26
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x15da33ef26

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa893432bfe
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa893432bfe

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x15ca42d1e0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x15ca42d1e0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5b4b7bf250
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5b4b7bf250

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7d9f49ab25
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7d9f49ab25

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xba50a7ac02
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xba50a7ac02

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1116d073d8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1116d073d8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x368b226b55
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x368b226b55

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x98962644f1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x98962644f1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x11fb6b81e4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x11fb6b81e4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x806f36a4a2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x806f36a4a2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x31bce78aa6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x31bce78aa6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xaee01db803
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xaee01db803

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xeeadc367c1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xeeadc367c1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3a1600c70f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3a1600c70f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x70aee84626
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x70aee84626

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdc39cca82d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdc39cca82d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xff1f3136df
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xff1f3136df

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x74ce7ebf9a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x74ce7ebf9a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xcb9b8cdcfd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xcb9b8cdcfd

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6e4370a599
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6e4370a599

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xce819d41bc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xce819d41bc

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0badd6b773
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0badd6b773

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1301add3ec
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1301add3ec

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x53ff30e314
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x53ff30e314

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2fb82c08c5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2fb82c08c5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4e9791941c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4e9791941c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8205b4a9b4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8205b4a9b4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x67bb4132b6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x67bb4132b6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb2a189ee51
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb2a189ee51

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x693b3ef0e7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x693b3ef0e7

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf7fed0a429
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf7fed0a429

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x84ff55ffab
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x84ff55ffab

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3b919c8324
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3b919c8324

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7c8c67d7c8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7c8c67d7c8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd31d7bb189
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd31d7bb189

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x527551224b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x527551224b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x02976bd90b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x02976bd90b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xec0cae4b03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xec0cae4b03

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc5db202d84
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc5db202d84

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x06f8415829
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x06f8415829

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7b81f06d93
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7b81f06d93

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5bf492d017
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5bf492d017

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3cb5ede92a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3cb5ede92a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xaa86f275b6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xaa86f275b6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc9bfabe427
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc9bfabe427

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x89a912c492
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x89a912c492

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6da6036069
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6da6036069

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1c5d618a99
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1c5d618a99

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x69187593ec
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x69187593ec

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa4beb55b68
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa4beb55b68

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8e8ccf754e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8e8ccf754e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x85c50fe2d2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x85c50fe2d2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5044fa35c9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5044fa35c9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7b9d1b191c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7b9d1b191c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0bc76786d4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0bc76786d4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf7ade2c03f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf7ade2c03f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x47dcac63a3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x47dcac63a3

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xbd3131745e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xbd3131745e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5b948d5e3b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5b948d5e3b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb8e632992c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb8e632992c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x617f142c9e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x617f142c9e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9d0a19cd0e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9d0a19cd0e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x68b3ed7f83
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x68b3ed7f83

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9ffa0147e5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9ffa0147e5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdfdf0ac56b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdfdf0ac56b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x502541ed55
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x502541ed55

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4eab7e5ba4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4eab7e5ba4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xfb1ea390b0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xfb1ea390b0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8b4ce07d24
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8b4ce07d24

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb2c4fc8fbc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb2c4fc8fbc

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x87db4aba69
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x87db4aba69

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9634993ee4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9634993ee4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x50ff37856a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x50ff37856a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe9783719e1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe9783719e1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x58270443ba
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x58270443ba

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x805ccee638
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x805ccee638

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdc4f5c60ad
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdc4f5c60ad

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2cb3f0facb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2cb3f0facb

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x29dfe72b13
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x29dfe72b13

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf35f94e36c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf35f94e36c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1ec936ade9
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1ec936ade9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x10bdc98576
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x10bdc98576

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x828d195f16
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x828d195f16

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa5791d25bd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa5791d25bd

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3a399260d9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3a399260d9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8e0c0c7ef1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8e0c0c7ef1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0046b23fd6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0046b23fd6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2ed860537e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2ed860537e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf25ef571aa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf25ef571aa

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x70f2f43305
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x70f2f43305

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x25b4bde7d9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x25b4bde7d9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x217950bb6d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x217950bb6d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1de7f8eb62
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1de7f8eb62

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa055707f2f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa055707f2f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb7b9335ea6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb7b9335ea6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9fae164190
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9fae164190

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6f40c31cb9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6f40c31cb9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x769b6ffd80
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x769b6ffd80

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x46f4569f96
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x46f4569f96

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb3203e60bd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb3203e60bd

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe405125ba8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe405125ba8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc5d27ee89c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc5d27ee89c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1692900307
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1692900307

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xbc0533a209
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xbc0533a209

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xda8fe1a2b3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xda8fe1a2b3

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc453a4da7f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc453a4da7f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc134fb0029
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc134fb0029

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8cf26be0b6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8cf26be0b6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1625514838
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1625514838

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf90a537072
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf90a537072

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1939a1b838
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1939a1b838

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb2e1b73187
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb2e1b73187

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9f6dc22977
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9f6dc22977

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd604107abe
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd604107abe

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe9c73abba6
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe9c73abba6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xcb5f9861d5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xcb5f9861d5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x484578dc68
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x484578dc68

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc8961155d7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc8961155d7

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x53e518aeae
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x53e518aeae

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc74a590a23
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc74a590a23

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0b9d59686c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0b9d59686c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0ff8dd76b2
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0ff8dd76b2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1978027bd6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1978027bd6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x442bf9309e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x442bf9309e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2403cab328
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2403cab328

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7e98918fc8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7e98918fc8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7a18e85b5e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7a18e85b5e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe3c75dc17e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe3c75dc17e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa9d0e27185
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa9d0e27185

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x06c9cdf74d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x06c9cdf74d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5e1dc4e50d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5e1dc4e50d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3eb2e6c57b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3eb2e6c57b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x59115f81f0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x59115f81f0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x59d4bb6a79
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x59d4bb6a79

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x73793e48eb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x73793e48eb

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1ce3b33d0b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1ce3b33d0b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x57a2f7c498
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x57a2f7c498

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x831aaf7d36
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x831aaf7d36

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x39528625f4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x39528625f4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xbd079ba829
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xbd079ba829

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x11b9813d5c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x11b9813d5c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xeb7f8db40d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xeb7f8db40d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x59ea341ca2
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x59ea341ca2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb8e7ef1997
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb8e7ef1997

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe0ec0bcfa0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe0ec0bcfa0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x26c75a893f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x26c75a893f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd9d40253e9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd9d40253e9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1a055cc98c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1a055cc98c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7d66d81ed5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7d66d81ed5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7be52131ee
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7be52131ee

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5bddcab97b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5bddcab97b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2c2882f222
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2c2882f222

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa913621ded
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa913621ded

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb7c3f79636
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb7c3f79636

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xab9bf6bf27
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xab9bf6bf27

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc78f05c635
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc78f05c635

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x96cc3bd636
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x96cc3bd636

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6ccebf77c9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6ccebf77c9

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x116b04ea15
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x116b04ea15

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x975b5e19a6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x975b5e19a6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xaa1eeab3f5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xaa1eeab3f5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x19bd90d7ca
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x19bd90d7ca

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7cc96afc8d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7cc96afc8d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x113000ebba
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x113000ebba

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x569fa73aef
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x569fa73aef

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2184e5ff15
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2184e5ff15

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf57e92bba7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf57e92bba7

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb71d3aec4f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb71d3aec4f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf6eaba6893
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf6eaba6893

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2c1ce9717f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2c1ce9717f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb90bbf8f4b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb90bbf8f4b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6c45c12956
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6c45c12956

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdb27f9b17a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdb27f9b17a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe99b7e9f4d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe99b7e9f4d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7a077c3ed2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7a077c3ed2

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6a62183a63
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6a62183a63

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x30b8334386
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x30b8334386

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdeb797df18
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdeb797df18

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa7a78c8cfc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa7a78c8cfc

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x00548d0617
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x00548d0617

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2aed571451
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2aed571451

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x569c8e46bf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x569c8e46bf

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x285d8a260d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x285d8a260d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2657bda64a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2657bda64a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2319d52b03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2319d52b03

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1864bbbf64
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1864bbbf64

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x093f07c8f4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x093f07c8f4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x889729bdf1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x889729bdf1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4f53651d1d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4f53651d1d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x20308f7cda
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x20308f7cda

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x5fd5bfa570
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x5fd5bfa570

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa50c843474
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa50c843474

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x29105b80bd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x29105b80bd

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0fb81aabb1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0fb81aabb1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x505764438d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x505764438d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x21b3d7c12b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x21b3d7c12b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7a050a547b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7a050a547b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x63370ade49
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x63370ade49

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd4e203b966
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd4e203b966

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x07711f5eed
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x07711f5eed

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3528b58e3a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3528b58e3a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4eb3df90c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4eb3df90c4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x9f043898d6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x9f043898d6

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc8366006a5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc8366006a5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc9ed89700a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc9ed89700a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x86eaa33712
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x86eaa33712

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa53c385144
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa53c385144

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x546eafab45
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x546eafab45

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc28c922827
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc28c922827

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x259b57963f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x259b57963f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x83224c1733
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x83224c1733

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1d8f66a6c5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1d8f66a6c5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc6b02d6b98
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc6b02d6b98

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0009a456e0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0009a456e0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x38d755b35f
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x38d755b35f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x042b3bac7d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x042b3bac7d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2aefe7d290
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2aefe7d290

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf5b5245030
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf5b5245030

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x19efc8a92b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x19efc8a92b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6f16bc46e4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6f16bc46e4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xadeea405ec
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xadeea405ec

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x614c62c1da
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x614c62c1da

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x2a777f3a6d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x2a777f3a6d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0bcb182b47
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0bcb182b47

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8fd3bcd670
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8fd3bcd670

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf8ca2b4d11
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf8ca2b4d11

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x7025c53879
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x7025c53879

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x066758a302
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x066758a302

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x245a72bcee
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x245a72bcee

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1dd85ebff0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1dd85ebff0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe1d4372179
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe1d4372179

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3fad7c64a1
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3fad7c64a1

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x43e14c1cb0
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x43e14c1cb0

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x22305f6efe
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x22305f6efe

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc32a71c170
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc32a71c170

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x66afbf4031
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x66afbf4031

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xfd0781f99b
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xfd0781f99b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x8c69fa3959
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x8c69fa3959

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xec31af6ebd
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xec31af6ebd

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x62fb342da8
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x62fb342da8

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x74aff08067
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x74aff08067

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xfeb5d42bc4
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xfeb5d42bc4

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x441e4a441c
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x441e4a441c

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1806ca050d
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1806ca050d

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x1c895fb2ae
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x1c895fb2ae

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf56734f6ad
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf56734f6ad

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc96fdda485
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc96fdda485

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x609d116b4a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x609d116b4a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xebdec301e5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xebdec301e5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x47b497e02e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x47b497e02e

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x96208ee99a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x96208ee99a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xce180a64cc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xce180a64cc

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xbda4866a2b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xbda4866a2b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x312f44e807
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x312f44e807

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x6821266441
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x6821266441

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0f5f4b1e1a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0f5f4b1e1a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xe52fa7f8dc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xe52fa7f8dc

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x418b4e369b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x418b4e369b

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd523401337
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd523401337

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xea5c2d3361
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xea5c2d3361

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xb19efc9c17
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xb19efc9c17

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4dd17f7193
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4dd17f7193

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc6b45c2c08
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc6b45c2c08

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xd02ca6dc03
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xd02ca6dc03

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xf0eff34198
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xf0eff34198

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x298840e569
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.x298840e569

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x3a64fe1641
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x3a64fe1641

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xdd781ae218
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xdd781ae218

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x0950f74fb5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x0950f74fb5

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.x4fda4a248f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.x4fda4a248f

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xc51b61727a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort2ff8ec1d13df.xc51b61727a

namespace JapanTaxLaw.BulkShort2ff8ec1d13df.xa12ed585ea
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort2ff8ec1d13df.xa12ed585ea
