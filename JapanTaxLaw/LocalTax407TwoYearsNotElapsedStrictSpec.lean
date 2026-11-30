import JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrict

/-
# LocalTax407TwoYearsNotElapsedStrictSpec — independent spec for 地方税法 Num 407/1

Needle 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつてから二年を経過しない者」.
The implementation uses `years < 2`; this independent spec states the
statutory STRICT boundary as `years < 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」/「を経過しない」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrict

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years < 2

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax407TwoYearsNotElapsedStrict
