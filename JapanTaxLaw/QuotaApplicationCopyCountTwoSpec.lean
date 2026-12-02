import JapanTaxLaw.QuotaApplicationCopyCountTwo

/-
# QuotaApplicationCopyCountTwoSpec — 関税割当申請書提出部数 二通 の独立定式

Pinned: law 347M50000040023, revision 347M50000040023_20010106_412M50000040069,
Article 1 Paragraph 1; needle 「…その提出部数は二通とする」.

Independent restatement: the required number of copies is exactly two.
Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.QuotaApplicationCopyCountTwo

/-- 独立定式: 二 = 2。 -/
def specCopies : Nat := 2

theorem agreeCopies : copiesRequired = specCopies := by
  unfold copiesRequired specCopies
  rfl

example : specCopies = 2 := by decide
example : 1 != specCopies := by decide

end JapanTaxLaw.QuotaApplicationCopyCountTwo
