import JapanTaxLaw.TaxFinance

/-
# OriginDelegationTarget — 炭素鋼製突合せ溶接式継手不当廉売関税政令 第一条第三項（原産地の委任）

Pinned source:
  Law id: 429CO0000000324
  Official title: 炭素鋼製突合せ溶接式継手に対して課する不当廉売関税に関する政令
  Law type: Cabinet Order (政令)
  Revision: 429CO0000000324_20180331_430CO0000000121
  Raw snapshot: data/raw/429CO0000000324_20180331_430CO0000000121.law.json
  sha256: 6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db
  Statutory article: 第一条 (attr.Num = "1"), 第三項
  Source path: LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/
               Paragraph#3/ParagraphSentence/Sentence#1
  Normative unit id: NORM|99720d5a635a331809eab5f61fdd9ded7e34eaec176c9a498a331cd11c709173

原文逐語（pinned, 一字一句改変なし, DELEGATION, verbatim-unique in whole law）:
  「この政令における原産地については、関税法施行令（昭和二十九年政令第百五十号）第四条の二第四項に定めるところによる。」

Variable contract:
  `year`, `order`, `art`, `sub`, `para : Nat` identify a candidate delegation
  target. Unit: ordinal (no physical dimension), domain Nat.
  This provision delegates the definition of 原産地 to the target
  (昭和29年政令150号 第四条の二 第四項), i.e. the tuple
  (29, 150, 4, 2, 4). `isDelegationTarget` holds exactly for that tuple.

Scope: ONLY the identity of the delegation target. The substantive rules of
the referenced ordinance are NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.OriginDelegationTarget

def targetYear : Nat := 29
def targetOrder : Nat := 150
def targetArticle : Nat := 4
def targetSubArticle : Nat := 2
def targetParagraph : Nat := 4

/-- 委任先か（昭和29年政令150号 第四条の二 第四項）。 -/
def isDelegationTarget (year order art sub para : Nat) : Bool :=
  decide (year == targetYear && order == targetOrder &&
          art == targetArticle && sub == targetSubArticle &&
          para == targetParagraph)

theorem exact_target : isDelegationTarget 29 150 4 2 4 = true := by decide
theorem wrong_paragraph : isDelegationTarget 29 150 4 2 3 = false := by decide
theorem wrong_subarticle : isDelegationTarget 29 150 4 1 4 = false := by decide
theorem wrong_order : isDelegationTarget 29 151 4 2 4 = false := by decide
theorem wrong_year : isDelegationTarget 30 150 4 2 4 = false := by decide

end JapanTaxLaw.OriginDelegationTarget
