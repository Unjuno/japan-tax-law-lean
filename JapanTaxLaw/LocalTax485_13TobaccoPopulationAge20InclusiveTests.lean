import JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20InclusiveSpec

/- Kernel-decided boundary checks for 「市町村（特別区を含む。以下この項において同じ。）は、当該市町村に納付された当該年度のたばこ税（特別区たばこ税を含む。以下この項において同じ。）の額に相当する額が、当該年度の前々年度の全国のたばこ税の額の合計額に当該市町村のたばこ消費基礎人口（公表された最近の国勢調査の結果による当該市町村の二十歳以上の人口及び当該市町村以外の市町村に居住する者であつて当該市町村において従業し、又は当該市町村へ通学する者のうち二十歳以上のものの人口の合計をいう。以下この条において同じ。）に二を乗」. -/
namespace JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 19 = false := by decide  -- threshold_below
example : inScopeBool 20 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 21 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 20 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 19 := by unfold inScope; decide  -- outside (Prop)
example : inScope 20 ↔ specInScope 20 := agree_scope 20
example (age : Nat) : inScope age ↔ specInScope age := agree_scope age

end JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive
