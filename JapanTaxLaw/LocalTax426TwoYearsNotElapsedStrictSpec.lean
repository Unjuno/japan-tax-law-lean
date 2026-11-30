import JapanTaxLaw.LocalTax426TwoYearsNotElapsedStrict

/-
# LocalTax426TwoYearsNotElapsedStrictSpec — independent spec for 地方税法 Num 426/1

Needle 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者」.
The implementation uses `years < 2`; this independent spec states the
statutory STRICT boundary as `years < 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」/「を経過しない」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax426TwoYearsNotElapsedStrict

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years < 2

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax426TwoYearsNotElapsedStrict
