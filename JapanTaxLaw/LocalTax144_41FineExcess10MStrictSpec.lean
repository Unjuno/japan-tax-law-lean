import JapanTaxLaw.LocalTax144_41FineExcess10MStrict

/-
# LocalTax144_41FineExcess10MStrictSpec — independent spec for 地方税法 Num 144_41/4

Needle 「当該各項の罰金の額は、当該各項の規定にかかわらず、千万円を超える額でその納入しなかつた金額、免れた税額又は還付を受けた金額に相当する額以下の額とすることができる。」.
The implementation uses `10_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `10_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax144_41FineExcess10MStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 10_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_41FineExcess10MStrict
