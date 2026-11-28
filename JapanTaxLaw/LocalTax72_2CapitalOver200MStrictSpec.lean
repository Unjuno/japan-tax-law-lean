import JapanTaxLaw.LocalTax72_2CapitalOver200MStrict

/-
# LocalTax72_2CapitalOver200MStrictSpec — independent spec for 地方税法 Num 72_2/1

Needle 「法人との間に完全支配関係がある全ての特定法人が有する株式及び出資の全部を当該全ての特定法人のうちいずれか一のものが有するものとみなした場合において当該いずれか一のものと当該法人との間に当該いずれか一のものによる完全支配関係があることとなるときの当該法人のうち払込資本の額（地方税法等の一部を改正する法律（令和六年法律第四号）の公布の日以後に、特定親法人（当該事業年度において当該法人と他の法人との間に当該他の法人による完全支配関係がある場合における当該他の法人をいう。以下（２）に」.
The implementation uses `200_000_000 < capital`; this independent spec states the
statutory STRICT boundary as `200_000_000 < capital`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_2CapitalOver200MStrict

open JapanTaxLaw.TaxFinance

def specInScope (capital : Nat) : Prop := 200_000_000 < capital

theorem agree_scope (capital : Nat) : inScope capital ↔ specInScope capital := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_2CapitalOver200MStrict
