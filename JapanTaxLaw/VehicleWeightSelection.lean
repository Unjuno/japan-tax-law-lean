/-
VehicleWeightSelection.lean
law_id: 346CO0000000275
revision: 346CO0000000275_20230101_504CO0000000195
raw: data/raw/346CO0000000275_20230101_504CO0000000195.law.json
source_path: LawBody[2]/MainProvision/MainProvision[2]/Article:5/Article#5/Paragraph#1/ParagraphSentence/Sentence#1 (clause: "この場合において、当該自動車検査証に記録される車両総重量が二以上あるときは、そのうちの最も重いものとする。")
normative_id: NORM|ac398d08cdde2b090d37ff355bf267621d6b36aecc976472ddf09b1595e307a5
raw SHA-256 (lowercase): (see INVENTORY)
verbatim quote of modelled sentence:
  「この場合において、当該自動車検査証に記録される車両総重量が二以上あるときは、そのうちの最も重いものとする。」
variable contract:
  weights : List Nat  -- the total vehicle weights recorded on the vehicle inspection certificate
Scope: ONLY the selection of the heaviest recorded total weight when two or more total weights are recorded.
  The first paragraph's subtraction/addition rules, the definition of fifth-wheel load, the recorded-weight rule of
  the second paragraph, and the fourth paragraph's delegation to a Ministry of Finance ordinance are NOT MODELLED.
LEGAL_REVIEW_PENDING (not a legal opinion).
No sorry / admit / axiom / Classical.choice.
-/

import JapanTaxLaw.TaxFinance

namespace JapanTaxLaw.VehicleWeightSelection

/-- 記録された車両総重量のリスト -/
inductive RecordedWeights where
  | none : RecordedWeights
  | one : Nat → RecordedWeights
  | many : List Nat → RecordedWeights
  deriving Repr

/-- 最も重い記録重量を選択する -/
def selectHeaviest (weights : List Nat) : Nat :=
  match weights with
  | [] => 0
  | x :: xs => xs.foldl Nat.max x

/-- 記録重量が二以上あるか -/
def hasMultiple (weights : List Nat) : Bool :=
  weights.length >= 2

/-- 二以上あるときは最も重いものを選ぶ（境界観察用の上限付き件数） -/
def countWeights (weights : List Nat) : Nat := weights.length

theorem empty_selects_zero : selectHeaviest [] = 0 := by
  rfl

theorem single_selects_itself (w : Nat) : selectHeaviest [w] = w := by
  simp [selectHeaviest]

theorem multiple_selects_max (a b : Nat) (h : a ≤ b) :
    selectHeaviest [a, b] = b := by
  simp [selectHeaviest, Nat.max_eq_right h]

theorem hasMultiple_two (a b : Nat) : hasMultiple [a, b] = true := by
  simp [hasMultiple]

theorem hasMultiple_one (a : Nat) : hasMultiple [a] = false := by
  simp [hasMultiple]

theorem hasMultiple_empty : hasMultiple [] = false := by
  simp [hasMultiple]

theorem countWeights_empty : countWeights [] = 0 := by
  rfl

end JapanTaxLaw.VehicleWeightSelection
