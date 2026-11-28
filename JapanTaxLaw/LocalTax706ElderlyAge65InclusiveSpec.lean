import JapanTaxLaw.LocalTax706ElderlyAge65Inclusive

/-
# LocalTax706ElderlyAge65InclusiveSpec — independent spec for 地方税法 Num 706/2

Needle 「前項の規定にかかわらず、市町村は、当該年度の初日において、当該市町村の国民健康保険税の納税義務者が老齢等年金給付（国民年金法による老齢基礎年金その他の同法又は厚生年金保険法による老齢、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるもの及びこれらの年金たる給付に類する老齢若しくは退職、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるものをいう。以下この節において同じ。）の支払を受けている年齢六十五歳以上の被保険者である世帯主（災害その他の特別の事情があ」.
The implementation uses `65 <= age`; this independent spec states the
statutory INCLUSIVE boundary as `65 <= age`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax706ElderlyAge65Inclusive

open JapanTaxLaw.TaxFinance

def specInScope (age : Nat) : Prop := 65 <= age

theorem agree_scope (age : Nat) : inScope age ↔ specInScope age := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax706ElderlyAge65Inclusive
