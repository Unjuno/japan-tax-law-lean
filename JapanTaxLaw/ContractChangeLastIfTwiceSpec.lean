import JapanTaxLaw.ContractChangeLastIfTwice

/-
# ContractChangeLastIfTwiceSpec — law 325M50000040017 art.30 の独立定式

Pinned: law 325M50000040017, Article 30; needle 「…変更が二回以上行われた
場合には、最後の契約者の変更…」.

Independent restatement: with at least two changes, select the last; otherwise
select the sole change. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.ContractChangeLastIfTwice

/-- 独立定式: 二 = 2。 -/
def specThreshold : Nat := 2

/-- 独立定式: threshold <= length なら末尾、否则先頭。 -/
def specSelect (changes : List Nat) : Option Nat :=
  if specThreshold <= changes.length then changes.getLast?
  else changes.head?

theorem agreeThreshold : changeThreshold = specThreshold := by rfl

theorem agreeSelect (changes : List Nat) :
    selectChange changes = specSelect changes := by
  unfold selectChange specSelect
  rw [agreeThreshold]

example : specSelect [7, 9] = some 9 := by decide
example : specSelect [7] = some 7 := by decide

end JapanTaxLaw.ContractChangeLastIfTwice
