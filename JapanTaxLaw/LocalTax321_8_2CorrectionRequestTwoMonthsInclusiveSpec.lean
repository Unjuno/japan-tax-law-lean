import JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive

/-
# LocalTax321_8_2CorrectionRequestTwoMonthsInclusiveSpec — independent spec for 地方税法 Num 321_8_2/1

Needle 「国の税務官署が当該更正の通知をした日から二月以内に限り、総務省令の定めるところにより、市町村長に対し、当該法人税額又は法人税割額につき、更正の請求をすることができる。」.
The implementation uses `months <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `months <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (months : Nat) : Prop := months <= 2

theorem agree_scope (months : Nat) : inScope months ↔ specInScope months := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive
