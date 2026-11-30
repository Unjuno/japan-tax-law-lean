import JapanTaxLaw.TaxFinance

/-!
# NtaBasicCircular12_1IncomeAttribution — 所得税基本通達 12-1 帰属判定（解釈資料レイヤー、bounded slice）

Sources (pinned):
  Layer: L4_CIRCULAR (administrative interpretation; NOT statutory text)
  Source id: NTA_INCOME_BASIC_CIRCULAR_12_1
  Snapshot: data/raw_l4/NTA_INCOME_BASIC_CIRCULAR_12_1.html
  SHA256: 6d7c8e5c2dbede33097e680c7122b84e9e3ffe973fae6a2e6ea4e36b3cf0ced2
  原文逐語: 「法第12条の適用上、資産から生ずる収益を享受する者がだれであるかは、その収益の基因となる資産の真実の権利者がだれであるかにより判定すべきであるが、それが明らかでない場合には、その資産の名義者が真実の権利者であるものと推定する。」

Scope（計算可能な帰属判定のみ）:
  真実の権利者が判明している場合はその者に帰属し、
  不明の場合は資産の名義人を真実の権利者と推定する。

Scope / NOT MODELLED:
  - 事業所得（12-2 以降）の帰属判定、証拠評価、立証責任、実際の課税処理は NOT MODELLED。
  - 本モジュールは解釈資料レイヤーであり、L0 法令規範ではない。
  - 法的レビューは LEGAL_REVIEW_PENDING。
-/

namespace JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution

/-- Option.none は「真実の権利者が明らかでない」ことを表す。 -/
def attributedOwner (trueOwner : Option Nat) (nominalOwner : Nat) : Nat :=
  match trueOwner with
  | some t => t
  | none => nominalOwner

example : attributedOwner (some 7) 3 = 7 := by decide
example : attributedOwner none 3 = 3 := by decide

end JapanTaxLaw.NtaBasicCircular12_1IncomeAttribution
