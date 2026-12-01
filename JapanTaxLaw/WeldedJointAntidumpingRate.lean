import Std
import JapanTaxLaw.TaxFinance

/-
# WeldedJointAntidumpingRate — 炭素鋼製突合せ溶接式継手不当廉売関税政令 第二条 第一項
（大韓民国 69.2%、TK 社 41.8%、中国 57.3% の税率選択）

Pinned sources:
  Law id: 429CO0000000324 (炭素鋼製突合せ溶接式継手に課する不当廉売関税に
    関する政令)
  Revision: 429CO0000000324_20180331_430CO0000000121
  Raw snapshot: data/raw/429CO0000000324_20180331_430CO0000000121.law.json
  Article 2, Paragraph 1, ParagraphSentence, Sentence 1 (caption 税率).
  Normative unit: NORM|36d5425547c0bb8ff28cfdffbcd1f652a40f1d70da9c431a5f17c1f2dd079c58

Verbatim 原文 needle (scoped main Article 2, 158 chars):
  「…大韓民国を原産地とするものにあっては六十九・二パーセント（ティーケー・
  コーポレーション…により生産された特定貨物にあっては、四十一・八パーセント）、
  中国を原産地とするものにあっては五十七・三パーセントとする。」

Variable contract (rates as exact per-mille integers; origin is caller-established):
  koreaRate = 六十九・二 = 692 / 1000
  tkRate    = 四十一・八 = 418 / 1000
  chinaRate = 五十七・三 = 573 / 1000
  rate origin tkProducer =
      Korea ∧ tkProducer → some tkRate
      Korea ∧ otherwise  → some koreaRate
      China              → some chinaRate
      other origin       → none  (the clause is silent)

All three kanji spellings are verbatim and helper-verified; no rounding stated.

Out of scope: definitions of 特定貨物/仮定不当廉売関税課税貨物, TK Corporation's
identity, goods scope, arts. 1/3/4/5, other laws and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.WeldedJointAntidumpingRate

/-- 起源: 大韓民国 / 中国（他の起源はルール対象外）。 -/
inductive Origin where
  | korea | china

/-- 税率（千分率、percent×10）。 -/
def koreaRate : Nat := 692
def tkRate : Nat := 418
def chinaRate : Nat := 573

/-- 原文の税率選択関数。 -/
def rate (origin : Origin) (tkProducer : Bool) : Option Nat :=
  match origin with
  | Origin.korea => if tkProducer then some tkRate else some koreaRate
  | Origin.china => some chinaRate

theorem korea_is_692 : koreaRate = 692 := rfl
theorem tk_is_418 : tkRate = 418 := rfl
theorem china_is_573 : chinaRate = 573 := rfl

theorem korea_other : rate Origin.korea false = some 692 := by decide
theorem korea_tk : rate Origin.korea true = some 418 := by decide
theorem china_rate : rate Origin.china false = some 573 := by decide
theorem china_rate_tk : rate Origin.china true = some 573 := by decide

end JapanTaxLaw.WeldedJointAntidumpingRate
