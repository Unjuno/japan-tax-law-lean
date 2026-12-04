import Std
import JapanTaxLaw.TaxFinance

/-
# LocalGrantReviewThirtyDays — 地方交付税法 第十八条 第一項
（審査の申立てを受けた日から三十日以内に審査・通知）

Pinned sources:
  Law id: 325AC0000000211 (地方交付税法)
  Revision: current enforced revision in data/INVENTORY.json
  Article 18, Paragraph 1, ParagraphSentence, Sentence 1.
  Normative unit: NORM|4fe62f40ee6a7436281907b9b35d42ab5d505118a0cd30148c00b44c5889330d

Verbatim 原文 needle (scoped main Article 18, 330 chars):
  「総務大臣は、前項の審査の申立てを受けた場合においては、その申立てを受けた日から三十日以内にこれを審査して、その結果を当該地方団体に通知しなければならない。」

Variable contract (elapsed whole days; caller establishes day indices):
  dayLimit = 三十 = 30
  within30 days = days <= dayLimit   （「以内」 inclusive）

Out of scope: the substantive review criteria, the appeal procedure, other
paragraphs/articles, calendar conventions and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LocalGrantReviewThirtyDays

/-- 原文の「三十」= 30（日）。 -/
def dayLimit : Nat := 30

/-- 申立て日から三十日以内（上限 inclusive）。 -/
def within30 (days : Nat) : Bool :=
  days <= dayLimit

theorem limit_is_30 : dayLimit = 30 := rfl

theorem zero_days : within30 0 = true := by decide
theorem twenty_nine_days : within30 29 = true := by decide
theorem at_limit : within30 30 = true := by decide
theorem past_limit : within30 31 = false := by decide

end JapanTaxLaw.LocalGrantReviewThirtyDays
