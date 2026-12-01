import JapanTaxLaw.DefenseCorpPublicCapital100M

/-
# DefenseCorpPublicCapital100MSpec — 防衛特別法人税省令 5(2)(1) の独立定式

Pinned: law 507M60000040031, revision 507M60000040031_20260414_508M60000040042,
Article 5 Paragraph 2 Item 1; needle 「…一億円を超える法人…」.

Independent restatement: capital strictly above 100,000,000 yen satisfies the
threshold. Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.DefenseCorpPublicCapital100M

/-- 独立定式: 一億 = 100000000。 -/
def specThreshold : Nat := 100000000

/-- 独立定式: 100000000 < capital。 -/
def specExceeds (capital : Nat) : Bool :=
  specThreshold < capital

theorem agreeThreshold : capitalThreshold = specThreshold := by
  unfold capitalThreshold specThreshold
  rfl

theorem agreeExceeds (capital : Nat) :
    exceeds100M capital = specExceeds capital := by
  unfold exceeds100M specExceeds
  rw [agreeThreshold]

example : specExceeds 100000000 = false := by decide
example : specExceeds 100000001 = true := by decide

end JapanTaxLaw.DefenseCorpPublicCapital100M
