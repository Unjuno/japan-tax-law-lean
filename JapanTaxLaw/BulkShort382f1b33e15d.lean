import JapanTaxLaw.TaxFinance

/-! Short-form dispatch gate; inputs unresolved. -/
namespace JapanTaxLaw.BulkShort382f1b33e15d.x6ee4a6d9dd
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6ee4a6d9dd

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6e97879b55
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6e97879b55

namespace JapanTaxLaw.BulkShort382f1b33e15d.x37e3c36f13
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x37e3c36f13

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd450638f91
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd450638f91

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7182b54848
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x7182b54848

namespace JapanTaxLaw.BulkShort382f1b33e15d.x36280e0623
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x36280e0623

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4f6c3e3fca
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4f6c3e3fca

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9410f66555
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9410f66555

namespace JapanTaxLaw.BulkShort382f1b33e15d.x532b42c6d5
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x532b42c6d5

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7d25644f2d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7d25644f2d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd762129b5e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd762129b5e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa8c0c5f769
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xa8c0c5f769

namespace JapanTaxLaw.BulkShort382f1b33e15d.xda68d77265
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xda68d77265

namespace JapanTaxLaw.BulkShort382f1b33e15d.x76af7ca072
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x76af7ca072

namespace JapanTaxLaw.BulkShort382f1b33e15d.x28649b7cd6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x28649b7cd6

namespace JapanTaxLaw.BulkShort382f1b33e15d.xef2b002310
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xef2b002310

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb9b07ba8b1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb9b07ba8b1

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7912691b46
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7912691b46

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5cef9a9738
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x5cef9a9738

namespace JapanTaxLaw.BulkShort382f1b33e15d.x39b6c919ea
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x39b6c919ea

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1bbfa0f165
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1bbfa0f165

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbaa679c84d
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbaa679c84d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf2beddabce
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf2beddabce

namespace JapanTaxLaw.BulkShort382f1b33e15d.xca5b073625
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xca5b073625

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf2c16c3b6a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf2c16c3b6a

namespace JapanTaxLaw.BulkShort382f1b33e15d.xee08c040fd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xee08c040fd

namespace JapanTaxLaw.BulkShort382f1b33e15d.xed0e94587f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xed0e94587f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7c4747feeb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7c4747feeb

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd4a52f2750
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd4a52f2750

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd40cb2a893
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd40cb2a893

namespace JapanTaxLaw.BulkShort382f1b33e15d.x04e40b4867
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x04e40b4867

namespace JapanTaxLaw.BulkShort382f1b33e15d.x963e764ebb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x963e764ebb

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1b2faf7fd8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1b2faf7fd8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x643e896ba1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x643e896ba1

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3e915df8b2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x3e915df8b2

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1879e7aacf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1879e7aacf

namespace JapanTaxLaw.BulkShort382f1b33e15d.xaf6345e8ca
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xaf6345e8ca

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf6c6450240
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf6c6450240

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9faa447e6b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9faa447e6b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x930c53e115
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x930c53e115

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6673c6c1c1
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6673c6c1c1

namespace JapanTaxLaw.BulkShort382f1b33e15d.xeb77db8ebe
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xeb77db8ebe

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb2e5bf33c4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb2e5bf33c4

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4bc56f15c2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4bc56f15c2

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd62232eea9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd62232eea9

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9e1da613c6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9e1da613c6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6e91ae4c2e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6e91ae4c2e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf6f543a452
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf6f543a452

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc107708fb3
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc107708fb3

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6e16912495
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x6e16912495

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4b72f3346b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4b72f3346b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x35c21211c4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x35c21211c4

namespace JapanTaxLaw.BulkShort382f1b33e15d.x29013567f5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x29013567f5

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6bb255b243
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6bb255b243

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6deda7a82e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6deda7a82e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9ff49a04b6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9ff49a04b6

namespace JapanTaxLaw.BulkShort382f1b33e15d.xac1701d08a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xac1701d08a

namespace JapanTaxLaw.BulkShort382f1b33e15d.xcd103ffd33
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xcd103ffd33

namespace JapanTaxLaw.BulkShort382f1b33e15d.x97171f559a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x97171f559a

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc368eb1212
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc368eb1212

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa0d1639a76
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xa0d1639a76

namespace JapanTaxLaw.BulkShort382f1b33e15d.x19685c86fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x19685c86fa

namespace JapanTaxLaw.BulkShort382f1b33e15d.x867e0d10a5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x867e0d10a5

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf588e6acde
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf588e6acde

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4bad9f18f0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4bad9f18f0

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0287ae1707
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x0287ae1707

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb4d5480053
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb4d5480053

namespace JapanTaxLaw.BulkShort382f1b33e15d.x681527d85e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x681527d85e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7ce53d2cab
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7ce53d2cab

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf8473293e6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xf8473293e6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9bafbd4fc2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9bafbd4fc2

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc6629fb3a0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc6629fb3a0

namespace JapanTaxLaw.BulkShort382f1b33e15d.x16ff513e6f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x16ff513e6f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x73ffd9fe95
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x73ffd9fe95

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0e8e40dc6c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x0e8e40dc6c

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdb02ab1730
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xdb02ab1730

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8fbe3936fd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8fbe3936fd

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1123b3fea5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1123b3fea5

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7d46cb964a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7d46cb964a

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf809330f76
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf809330f76

namespace JapanTaxLaw.BulkShort382f1b33e15d.xba7677efbc
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xba7677efbc

namespace JapanTaxLaw.BulkShort382f1b33e15d.x703aefe5bd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x703aefe5bd

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe21dbdb33f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe21dbdb33f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5baa60c323
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x5baa60c323

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb41f47aa9e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb41f47aa9e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x23dc523aec
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x23dc523aec

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf094ebb12c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf094ebb12c

namespace JapanTaxLaw.BulkShort382f1b33e15d.xaddc6b899f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xaddc6b899f

namespace JapanTaxLaw.BulkShort382f1b33e15d.xfad00e5622
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xfad00e5622

namespace JapanTaxLaw.BulkShort382f1b33e15d.xee96b7e426
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xee96b7e426

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb2851e16bd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb2851e16bd

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc01cd436bb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc01cd436bb

namespace JapanTaxLaw.BulkShort382f1b33e15d.x38e25ed638
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x38e25ed638

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4c624d8438
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x4c624d8438

namespace JapanTaxLaw.BulkShort382f1b33e15d.x2e3113c604
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x2e3113c604

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6886fc3f42
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6886fc3f42

namespace JapanTaxLaw.BulkShort382f1b33e15d.xce3aa0a8ab
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xce3aa0a8ab

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6b70c02bf0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x6b70c02bf0

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdc65bd2b2d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xdc65bd2b2d

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1fb07f73a6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1fb07f73a6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x43d1f00a6e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x43d1f00a6e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa8034f1159
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xa8034f1159

namespace JapanTaxLaw.BulkShort382f1b33e15d.x84cafad005
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x84cafad005

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc8e5a3a979
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc8e5a3a979

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe22c5374cb
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe22c5374cb

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf66b5b66c4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf66b5b66c4

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa27149abb4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xa27149abb4

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf625e1f079
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf625e1f079

namespace JapanTaxLaw.BulkShort382f1b33e15d.x652862ea0b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x652862ea0b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3281e14fa6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x3281e14fa6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x32cbc2c0ed
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x32cbc2c0ed

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8b9dbe941b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8b9dbe941b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x471e0e5735
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x471e0e5735

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd890a49f9f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd890a49f9f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x24883c2412
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x24883c2412

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc30cb9d0a8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xc30cb9d0a8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3ab0958498
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x3ab0958498

namespace JapanTaxLaw.BulkShort382f1b33e15d.xca09ffec42
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xca09ffec42

namespace JapanTaxLaw.BulkShort382f1b33e15d.x416e28de8b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x416e28de8b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x991e08d1fb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x991e08d1fb

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8b9c8a79db
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8b9c8a79db

namespace JapanTaxLaw.BulkShort382f1b33e15d.x71ad7a2c09
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x71ad7a2c09

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9c9cf24ccf
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x9c9cf24ccf

namespace JapanTaxLaw.BulkShort382f1b33e15d.x866084faa9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x866084faa9

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6cd7f56d01
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x6cd7f56d01

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc4e128f281
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xc4e128f281

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3229ac7e03
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3229ac7e03

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7cce5645e9
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x7cce5645e9

namespace JapanTaxLaw.BulkShort382f1b33e15d.x115135479a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x115135479a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3fb51536d8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3fb51536d8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x235a6ccab9
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x235a6ccab9

namespace JapanTaxLaw.BulkShort382f1b33e15d.xcc9b3b1abf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xcc9b3b1abf

namespace JapanTaxLaw.BulkShort382f1b33e15d.xcf1fd54275
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xcf1fd54275

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8668c9cf91
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8668c9cf91

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe0708639cf
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe0708639cf

namespace JapanTaxLaw.BulkShort382f1b33e15d.x90b246231c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x90b246231c

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0558ca8589
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x0558ca8589

namespace JapanTaxLaw.BulkShort382f1b33e15d.x15b87b18ea
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x15b87b18ea

namespace JapanTaxLaw.BulkShort382f1b33e15d.x826c559cb0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x826c559cb0

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdb43c77bc2
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xdb43c77bc2

namespace JapanTaxLaw.BulkShort382f1b33e15d.x090e555857
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x090e555857

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbd4d4e21b7
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbd4d4e21b7

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8a4df9fea2
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8a4df9fea2

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4cbf4a2445
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x4cbf4a2445

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3bb47c1b7d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3bb47c1b7d

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4ae8a7e1ea
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4ae8a7e1ea

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb5e967e0ce
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xb5e967e0ce

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf0686b4b94
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf0686b4b94

namespace JapanTaxLaw.BulkShort382f1b33e15d.xab43f8aa77
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xab43f8aa77

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd64f410dcb
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd64f410dcb

namespace JapanTaxLaw.BulkShort382f1b33e15d.x79ab0d4acd
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x79ab0d4acd

namespace JapanTaxLaw.BulkShort382f1b33e15d.x34ad0bb924
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x34ad0bb924

namespace JapanTaxLaw.BulkShort382f1b33e15d.x54c6e99536
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x54c6e99536

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3f4057c6af
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3f4057c6af

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd809c8f22e
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd809c8f22e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa5744d1e0f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xa5744d1e0f

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb62f3fe55d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xb62f3fe55d

namespace JapanTaxLaw.BulkShort382f1b33e15d.x861bddbfd5
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x861bddbfd5

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbb43e3fd9c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xbb43e3fd9c

namespace JapanTaxLaw.BulkShort382f1b33e15d.x2ae64c3e62
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x2ae64c3e62

namespace JapanTaxLaw.BulkShort382f1b33e15d.x37e5c48114
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x37e5c48114

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6dfaafe5fa
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6dfaafe5fa

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0f1b16d27e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x0f1b16d27e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4883218a11
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4883218a11

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6af8436902
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x6af8436902

namespace JapanTaxLaw.BulkShort382f1b33e15d.x70e623170f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x70e623170f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4477b743c8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x4477b743c8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7b70e3859e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7b70e3859e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc6863fde90
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc6863fde90

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8ee6a0c085
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8ee6a0c085

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1593d18f60
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1593d18f60

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc9f53e0a32
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc9f53e0a32

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0041a6a228
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x0041a6a228

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd4349503ed
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd4349503ed

namespace JapanTaxLaw.BulkShort382f1b33e15d.xfc28c30b03
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xfc28c30b03

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbe30410f7e
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbe30410f7e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9d712fb856
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x9d712fb856

namespace JapanTaxLaw.BulkShort382f1b33e15d.xcb5723ac83
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xcb5723ac83

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6c8f53c832
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x6c8f53c832

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5334720094
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x5334720094

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf533324dfa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xf533324dfa

namespace JapanTaxLaw.BulkShort382f1b33e15d.x875744967c
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x875744967c

namespace JapanTaxLaw.BulkShort382f1b33e15d.x93dcdaa31a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x93dcdaa31a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9c5bb124bc
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9c5bb124bc

namespace JapanTaxLaw.BulkShort382f1b33e15d.xfe04f9ee25
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xfe04f9ee25

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4b3008e4b4
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x4b3008e4b4

namespace JapanTaxLaw.BulkShort382f1b33e15d.x0a15cda378
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x0a15cda378

namespace JapanTaxLaw.BulkShort382f1b33e15d.x318b534b40
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x318b534b40

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdb53f4afe6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xdb53f4afe6

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdfa2f904fd
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xdfa2f904fd

namespace JapanTaxLaw.BulkShort382f1b33e15d.x069721d78b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x069721d78b

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbc43f9e4ba
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbc43f9e4ba

namespace JapanTaxLaw.BulkShort382f1b33e15d.x949e51b979
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x949e51b979

namespace JapanTaxLaw.BulkShort382f1b33e15d.x962eebf6e8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x962eebf6e8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1f330d6fd0
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1f330d6fd0

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd2fe256016
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd2fe256016

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd3eb832990
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd3eb832990

namespace JapanTaxLaw.BulkShort382f1b33e15d.x32dbcb6fc5
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x32dbcb6fc5

namespace JapanTaxLaw.BulkShort382f1b33e15d.x34707406f0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x34707406f0

namespace JapanTaxLaw.BulkShort382f1b33e15d.xfafea3af7a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xfafea3af7a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x35438ca621
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x35438ca621

namespace JapanTaxLaw.BulkShort382f1b33e15d.x791bce1c26
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x791bce1c26

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1d3ab0bbe1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1d3ab0bbe1

namespace JapanTaxLaw.BulkShort382f1b33e15d.x079e03130d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x079e03130d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa867b48a1e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xa867b48a1e

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc65fb94d03
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc65fb94d03

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8135d81765
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8135d81765

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6bd06d6440
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6bd06d6440

namespace JapanTaxLaw.BulkShort382f1b33e15d.x90e6f770a1
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x90e6f770a1

namespace JapanTaxLaw.BulkShort382f1b33e15d.xcfc551faae
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xcfc551faae

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8b1b5aff04
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8b1b5aff04

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8cc6731e8a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8cc6731e8a

namespace JapanTaxLaw.BulkShort382f1b33e15d.xac19ab560d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xac19ab560d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xca2288d22f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xca2288d22f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5e7fcdd626
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x5e7fcdd626

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb9c4cec683
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xb9c4cec683

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa0ac4866d7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xa0ac4866d7

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3c46afaaab
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3c46afaaab

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7986ef8bff
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x7986ef8bff

namespace JapanTaxLaw.BulkShort382f1b33e15d.x72046a92b1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x72046a92b1

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf500bccafa
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xf500bccafa

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd5faa94219
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd5faa94219

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1b081e4dc8
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1b081e4dc8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x272b2792f3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x272b2792f3

namespace JapanTaxLaw.BulkShort382f1b33e15d.x92651995ce
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x92651995ce

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf799a79d9a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xf799a79d9a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1bad14d0c4
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1bad14d0c4

namespace JapanTaxLaw.BulkShort382f1b33e15d.xa98a5fb9e1
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xa98a5fb9e1

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd00e32316f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd00e32316f

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd8045bf4b7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xd8045bf4b7

namespace JapanTaxLaw.BulkShort382f1b33e15d.x76bc6e51a0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x76bc6e51a0

namespace JapanTaxLaw.BulkShort382f1b33e15d.x51832671c0
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x51832671c0

namespace JapanTaxLaw.BulkShort382f1b33e15d.x111686c047
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x111686c047

namespace JapanTaxLaw.BulkShort382f1b33e15d.xccadee6a99
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xccadee6a99

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf2f2a8e12a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf2f2a8e12a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1b4903a0b9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1b4903a0b9

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb8aae5e291
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb8aae5e291

namespace JapanTaxLaw.BulkShort382f1b33e15d.x2f38426090
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x2f38426090

namespace JapanTaxLaw.BulkShort382f1b33e15d.xad55f6db50
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xad55f6db50

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5be5c7436f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x5be5c7436f

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb989bde82d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xb989bde82d

namespace JapanTaxLaw.BulkShort382f1b33e15d.x10484463e9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x10484463e9

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc88f11880d
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xc88f11880d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xda422f2379
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xda422f2379

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9b6d75d33f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x9b6d75d33f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x2ed72ead87
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x2ed72ead87

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3af0b3beb3
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3af0b3beb3

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3b9d1d835c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x3b9d1d835c

namespace JapanTaxLaw.BulkShort382f1b33e15d.x42b2a18b8c
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x42b2a18b8c

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc284a1e048
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc284a1e048

namespace JapanTaxLaw.BulkShort382f1b33e15d.x15192a52ad
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x15192a52ad

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc57f18af5a
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xc57f18af5a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1ab715fcb7
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1ab715fcb7

namespace JapanTaxLaw.BulkShort382f1b33e15d.xef303ea9b7
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xef303ea9b7

namespace JapanTaxLaw.BulkShort382f1b33e15d.x7482e24524
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x7482e24524

namespace JapanTaxLaw.BulkShort382f1b33e15d.x27654c1547
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x27654c1547

namespace JapanTaxLaw.BulkShort382f1b33e15d.xf9fceaff2e
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xf9fceaff2e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x6ee7b47384
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x6ee7b47384

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe232c4797b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe232c4797b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9d4d0a81ee
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9d4d0a81ee

namespace JapanTaxLaw.BulkShort382f1b33e15d.xaf823262c4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xaf823262c4

namespace JapanTaxLaw.BulkShort382f1b33e15d.xfdf23dfb62
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xfdf23dfb62

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe5f09a4ff8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe5f09a4ff8

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc66c7ff7c6
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc66c7ff7c6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x407d28d4fa
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x407d28d4fa

namespace JapanTaxLaw.BulkShort382f1b33e15d.x741e1a812a
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x741e1a812a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x4f7b38975f
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x4f7b38975f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1d7b263431
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x1d7b263431

namespace JapanTaxLaw.BulkShort382f1b33e15d.xd0f9aaf7b9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xd0f9aaf7b9

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb1c5c96fdc
def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment
theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by
  intro h
  cases t <;> cases r <;> simp [deemedApply] at h ⊢

theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by
  cases t <;> rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb1c5c96fdc

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbb2d5c014b
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbb2d5c014b

namespace JapanTaxLaw.BulkShort382f1b33e15d.xbfc13e1eb8
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xbfc13e1eb8

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe4f401d7c6
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xe4f401d7c6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x718acdda73
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x718acdda73

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3280018210
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x3280018210

namespace JapanTaxLaw.BulkShort382f1b33e15d.xc8579ca0ff
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xc8579ca0ff

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5a0a178c7c
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x5a0a178c7c

namespace JapanTaxLaw.BulkShort382f1b33e15d.x2d67063d7a
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x2d67063d7a

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1461f801b6
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1461f801b6

namespace JapanTaxLaw.BulkShort382f1b33e15d.x779a709faa
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x779a709faa

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb459650066
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb459650066

namespace JapanTaxLaw.BulkShort382f1b33e15d.x1a8de0703e
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x1a8de0703e

namespace JapanTaxLaw.BulkShort382f1b33e15d.x03636d3d4d
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x03636d3d4d

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdd9252548b
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.xdd9252548b

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9211617922
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x9211617922

namespace JapanTaxLaw.BulkShort382f1b33e15d.x40f6ce9c71
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x40f6ce9c71

namespace JapanTaxLaw.BulkShort382f1b33e15d.x854e897770
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x854e897770

namespace JapanTaxLaw.BulkShort382f1b33e15d.x713c982ab4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x713c982ab4

namespace JapanTaxLaw.BulkShort382f1b33e15d.x465ac92dcb
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x465ac92dcb

namespace JapanTaxLaw.BulkShort382f1b33e15d.x9f405a1d13
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x9f405a1d13

namespace JapanTaxLaw.BulkShort382f1b33e15d.x3c7a576b52
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x3c7a576b52

namespace JapanTaxLaw.BulkShort382f1b33e15d.x808e71b48f
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x808e71b48f

namespace JapanTaxLaw.BulkShort382f1b33e15d.x8035d143c9
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x8035d143c9

namespace JapanTaxLaw.BulkShort382f1b33e15d.x5802da9575
def appliesVia (target referenced : Bool) : Bool := target && referenced
theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by
  intro h
  cases t <;> cases r <;> simp [appliesVia] at h ⊢

end JapanTaxLaw.BulkShort382f1b33e15d.x5802da9575

namespace JapanTaxLaw.BulkShort382f1b33e15d.xe7a75aa7f0
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xe7a75aa7f0

namespace JapanTaxLaw.BulkShort382f1b33e15d.x216be5227b
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x216be5227b

namespace JapanTaxLaw.BulkShort382f1b33e15d.xb0f5359b34
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xb0f5359b34

namespace JapanTaxLaw.BulkShort382f1b33e15d.xdb042c4cd8
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.xdb042c4cd8

namespace JapanTaxLaw.BulkShort382f1b33e15d.x47f675bedf
def outcome (cond effect : Bool) : Bool := cond && effect
theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by
  intro h
  cases c <;> cases e <;> simp [outcome] at h ⊢

theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x47f675bedf

namespace JapanTaxLaw.BulkShort382f1b33e15d.x621113a3b4
def effectApplies (base rule : Bool) : Bool := base && rule
theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by
  intro h
  cases b <;> cases r <;> simp [effectApplies] at h ⊢

theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl

end JapanTaxLaw.BulkShort382f1b33e15d.x621113a3b4
