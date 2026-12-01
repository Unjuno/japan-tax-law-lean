import Std
import JapanTaxLaw.TaxFinance

/-
# RateTruncateTenPercent — 阪神・淡路大震災被災者等国税臨時特例法施行令 第二十三条 第二項
（前項の割合に百分の十未満の端数があるときは、その端数を切り捨てる）

Pinned sources:
  Law id: 407CO0000000029 (阪神・淡路大震災の被災者等に係る国税関係法律の
    臨時特例に関する法律施行令)
  Revision: 407CO0000000029_20110101_422CO0000000058
  Raw snapshot: data/raw/407CO0000000029_20110101_422CO0000000058.law.json
  Article 23, Paragraph 2, ParagraphSentence, Sentence.
  Normative unit: NORM|7d8b767c59d53b8c1afe3f00eb81375f4b5887a798e732025b5f69ec38abdd47

Verbatim 原文 needle (scoped main Article 23, 621 chars):
  「前項の割合に百分の十未満の端数があるときは、その端数を切り捨てる。」

Variable contract (percentage points, caller establishes the ratio):
  percentBase = 百 = 100
  band        = 十 = 10
  truncateTen percent = (percent / band) * band
    （百分の十未満の端数を切り捨て → 10 percentage-point discrete steps）

Out of scope: derivation of the ratio from floor areas (para 1), the exempt tax
amount and 平成7–9年 (para 3), the parallel art. 25 rule, yen/unit truncation,
四捨五入, month rounding, other laws and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.RateTruncateTenPercent

/-- 原文の「百」= 100（百分率の基数）。 -/
def percentBase : Nat := 100

/-- 原文の「十」= 10（切り捨てる端数の閾値）。 -/
def band : Nat := 10

/-- 百分の十未満の端数を切り捨てた割合。 -/
def truncateTen (percent : Nat) : Nat :=
  (percent / band) * band

theorem base_is_100 : percentBase = 100 := rfl
theorem band_is_10 : band = 10 := rfl

-- 境界: 9→0, 10→10, 19→10, 20→20, 99→90, 100→100
theorem below_band : truncateTen 9 = 0 := by decide
theorem at_band : truncateTen 10 = 10 := by decide
theorem within_band : truncateTen 19 = 10 := by decide
theorem next_band : truncateTen 20 = 20 := by decide
theorem high_band : truncateTen 99 = 90 := by decide
theorem full : truncateTen 100 = 100 := by decide

end JapanTaxLaw.RateTruncateTenPercent
