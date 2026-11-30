import JapanTaxLaw.LocalTax609FiveHundredThousandStrict

/-
# LocalTax609FiveHundredThousandStrictSpec — independent spec for 地方税法 Num 609(3)

Needle 「加算した金額。次項において「加算後累積納付税額」という。）が五十万円を超えるときは、前項に規定する不申告加算金額は、同項の規定にかかわら」.
The implementation uses `500_000 < amount`; this independent spec states the
statutory STRICT boundary as `500_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax609FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 500_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax609FiveHundredThousandStrict
