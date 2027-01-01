/-
ForeignTaxRefundDelegation.lean
law_id: 337CO0000000227
revision: 337CO0000000227_20260401_508CO0000000083
raw: data/raw/337CO0000000227_20260401_508CO0000000083.law.json
source_path: LawBody[2]/MainProvision/MainProvision[2]/Article:17/Article#17/Paragraph#4/ParagraphSentence/Sentence#1 (clause: "法第十八条第一項又は第二項の規定による還付は、外国居住者等又は外国法人が総務省令、財務省令で定めるところにより還付請求書を提出した場合に限り、割引債の償還（買入消却を含む。）の際、還付する。")
normative_id: NORM|4adcea56ac31bde2f5cde62a57b1ac62f74275f60b4108ac560a4920805f0827
verbatim quote of modelled sentence:
  「法第十八条第一項又は第二項の規定による還付は、外国居住者等又は外国法人が総務省令、財務省令で定めるところにより還付請求書を提出した場合に限り、割引債の償還（買入消却を含む。）の際、還付する。」
variable contract:
  forms : Nat  -- number of refund request forms submitted
  redemptions : Nat  -- number of redemption (buyback) events
Scope: ONLY the gating of refunds on (a) submission of a refund request form and (b) redemption timing,
  abstracted as a count of allowed refunds = min(forms, redemptions). The foreign-resident/foreign-corporation
  distinction, the ordinance-specified form contents, and all other paragraphs of art.17 are NOT MODELLED.
LEGAL_REVIEW_PENDING (not a legal opinion).
No sorry / admit / axiom / Classical.choice.
-/

import JapanTaxLaw.TaxFinance

namespace JapanTaxLaw.ForeignTaxRefundDelegation

/-- 還付が認められる件数（申請件数と償還件数の小さい方） -/
def refundCount (forms redemptions : Nat) : Nat :=
  Nat.min forms redemptions

/-- 申請が1件以上かつ償還が1件以上あれば還付可能 -/
def refundAllowed (forms redemptions : Nat) : Bool :=
  forms > 0 && redemptions > 0

theorem zero_forms_zero (r : Nat) : refundCount 0 r = 0 := by
  simp [refundCount]

theorem zero_redemptions_zero (f : Nat) : refundCount f 0 = 0 := by
  simp [refundCount]

theorem refundCount_le_forms (f r : Nat) : refundCount f r ≤ f := by
  simp [refundCount, Nat.min_le_left]

theorem refundCount_le_redemptions (f r : Nat) : refundCount f r ≤ r := by
  simp [refundCount, Nat.min_le_right]

theorem refundAllowed_iff_positive (f r : Nat) :
    refundAllowed f r = true ↔ f > 0 ∧ r > 0 := by
  simp [refundAllowed]

end JapanTaxLaw.ForeignTaxRefundDelegation
