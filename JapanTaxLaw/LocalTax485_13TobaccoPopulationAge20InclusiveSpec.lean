import JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive

/-
# LocalTax485_13TobaccoPopulationAge20InclusiveSpec — independent spec for 地方税法 Num 485_13/1

Needle 「市町村（特別区を含む。以下この項において同じ。）は、当該市町村に納付された当該年度のたばこ税（特別区たばこ税を含む。以下この項において同じ。）の額に相当する額が、当該年度の前々年度の全国のたばこ税の額の合計額に当該市町村のたばこ消費基礎人口（公表された最近の国勢調査の結果による当該市町村の二十歳以上の人口及び当該市町村以外の市町村に居住する者であつて当該市町村において従業し、又は当該市町村へ通学する者のうち二十歳以上のものの人口の合計をいう。以下この条において同じ。）に二を乗」.
The implementation uses `20 <= age`; this independent spec states the
statutory INCLUSIVE boundary as `20 <= age`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive

open JapanTaxLaw.TaxFinance

def specInScope (age : Nat) : Prop := 20 <= age

theorem agree_scope (age : Nat) : inScope age ↔ specInScope age := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax485_13TobaccoPopulationAge20Inclusive
