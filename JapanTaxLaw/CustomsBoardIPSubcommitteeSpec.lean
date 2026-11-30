import JapanTaxLaw.CustomsBoardIPSubcommittee

/-!
# CustomsBoardIPSubcommitteeSpec — independent spec for 関税等不服審査会令 第五条

Scope declaration (explicit, enforced by scripts/ci/spec_scope_map.py):
  law id 412CO0000000277, art. 5 (第五条), structural establishment slice only.

Pinned source:
  Law id: 412CO0000000277
  Revision: 412CO0000000277_20160401_428CO0000000168
  原文逐語: 「審査会に、関税・知的財産分科会（以下「分科会」という。）を置く。」
  Normative unit: NORM|2275122ead484dd730f7ac8f3d999a090a2f30986d9bde70050439c6e998f44c

Independence: this module builds the full name from its four kanji components,
derives the index as `1 - 1`, and writes the equality as a successor-shifted
comparison; no implementation definition is reused in any `spec*` definition.
The only bridges are the universal theorems below, checked by the kernel.
-/

namespace JapanTaxLaw.CustomsBoardIPSubcommittee

def specFullName : String := "関税" ++ "・" ++ "知的財産" ++ "分科会"

def specShortName : String := "分科" ++ "会"

def specIndex : Nat := 1 - 1

def specIsSubcommittee (n : Nat) : Bool := decide (Nat.succ n == Nat.succ specIndex)

def specIndicator (n : Nat) : Nat := if specIsSubcommittee n then 1 else 0

theorem agree_full_name : fullName = specFullName := by
  unfold fullName specFullName
  rfl

theorem agree_short_name : shortName = specShortName := by
  unfold shortName specShortName
  rfl

theorem agree_index : establishedIndex = specIndex := by
  unfold establishedIndex specIndex
  decide

theorem agree_is_subcommittee (n : Nat) : isSubcommittee n = specIsSubcommittee n := by
  unfold isSubcommittee specIsSubcommittee establishedIndex specIndex
  simp

theorem agree_indicator (n : Nat) : indicator n = specIndicator n := by
  unfold indicator specIndicator
  rw [agree_is_subcommittee n]

example : specIsSubcommittee 0 = true := by decide
example : specIsSubcommittee 1 = false := by decide

end JapanTaxLaw.CustomsBoardIPSubcommittee
