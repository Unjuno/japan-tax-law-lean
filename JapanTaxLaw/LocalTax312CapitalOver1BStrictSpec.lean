import JapanTaxLaw.LocalTax312CapitalOver1BStrict

/-
# LocalTax312CapitalOver1BStrictSpec — independent spec for 地方税法 Num 312/1

Needle 「七　資本金等の額を有する法人で資本金等の額が十億円を超えるもののうち、従業者数の合計数が五十人以下であるもの」.
The implementation uses `1_000_000_000 < capital`; this independent spec states the
statutory STRICT boundary as `1_000_000_000 < capital`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax312CapitalOver1BStrict

open JapanTaxLaw.TaxFinance

def specInScope (capital : Nat) : Prop := 1_000_000_000 < capital

theorem agree_scope (capital : Nat) : inScope capital ↔ specInScope capital := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax312CapitalOver1BStrict
