import Std
import JapanTaxLaw.TaxFinance

/-
# SakeRiceIngredientRatioFiftyPercent — 酒税法 第三条（原料中政令物品の重量が米重量の百分の五十を超えない）
（米・米こうじ・水・清酒かす以外の政令物品の重量合計が米重量の50%以下でなければならない）

Pinned sources:
  Law id: 328AC0000000006
  Revision: current enforced revision in data/INVENTORY.json
  Article 3, relevant definition cell.
  Normative unit: NORM|2300ab1b8b793d7341abf61b4ab1efdec984a391d96db11a050a703ee8289ab8

Verbatim 原文 needle (scoped main Article 3, 4965 chars):
  「…その原料中当該政令で定める物品の重量の合計が米（こうじ米を含む。）の重量の百分の五十を超えないものに限る。」

Variable contract (cross-multiplied exact fraction; weights caller-established):
  percentBase = 百 = 100, capPercent = 五十 = 50
  withinCap otherWeight riceWeight =
      100 * otherWeight <= 50 * riceWeight
      （otherWeight / riceWeight <= 1/2, 「超えない」 inclusive）

Out of scope: the cabinet-order list of permitted items, the sake
classification, other articles and legal effects. No human legal review;
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent

/-- 原文の「百」= 100（百分率の基数）。 -/
def percentBase : Nat := 100

/-- 原文の「五十」= 50（上限割合）。 -/
def capPercent : Nat := 50

/-- 政令物品の重量が米重量の50%を超えない。 -/
def withinCap (otherWeight riceWeight : Nat) : Bool :=
  percentBase * otherWeight <= capPercent * riceWeight

theorem base_is_100 : percentBase = 100 := rfl
theorem cap_is_50 : capPercent = 50 := rfl

-- rice=100: other<=50 ok, 51 fails
theorem at_cap : withinCap 50 100 = true := by decide
theorem over_cap : withinCap 51 100 = false := by decide
theorem zero_other : withinCap 0 100 = true := by decide

end JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent
