import JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth

/-
# PetrochemicalApprovalDeemedFilingOneMonthSpec — 経過措置政令 15(1) の独立定式

Pinned: law 420CO0000000164, revision 420CO0000000164_20090401_421CO0000000107,
Article 15 Paragraph 1; needle 「…同日の翌日から起算して一月以内に…みなす」.

Independent restatement: filing strictly after the base day but within one
month, together with confirmation, yields deemed approval. Agreement is a
separate bridge.
-/

namespace JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth

/-- 独立定式: 一 = 1。 -/
def specMonth : Nat := 1

/-- 独立定式: base < filing <= base + oneMonth。 -/
def specWindow (baseDay filingDay oneMonthDays : Nat) : Bool :=
  baseDay < filingDay && filingDay <= baseDay + oneMonthDays

/-- 独立定式: 期限内提出 && 確認。 -/
def specDeemed (baseDay filingDay oneMonthDays : Nat) (confirmed : Bool) : Bool :=
  specWindow baseDay filingDay oneMonthDays && confirmed

theorem agreeMonth : monthCount = specMonth := by
  unfold monthCount specMonth
  rfl

theorem agreeWindow (b f d : Nat) :
    filedInWindow b f d = specWindow b f d := by
  unfold filedInWindow specWindow
  rfl

theorem agreeDeemed (b f d : Nat) (c : Bool) :
    deemed b f d c = specDeemed b f d c := by
  unfold deemed specDeemed
  rw [agreeWindow]

example : specWindow 10 11 30 = true := by decide
example : specDeemed 10 41 30 true = false := by decide

end JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth
