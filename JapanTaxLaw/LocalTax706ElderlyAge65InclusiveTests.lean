import JapanTaxLaw.LocalTax706ElderlyAge65InclusiveSpec

/- Kernel-decided boundary checks for 「前項の規定にかかわらず、市町村は、当該年度の初日において、当該市町村の国民健康保険税の納税義務者が老齢等年金給付（国民年金法による老齢基礎年金その他の同法又は厚生年金保険法による老齢、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるもの及びこれらの年金たる給付に類する老齢若しくは退職、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるものをいう。以下この節において同じ。）の支払を受けている年齢六十五歳以上の被保険者である世帯主（災害その他の特別の事情があ」. -/
namespace JapanTaxLaw.LocalTax706ElderlyAge65Inclusive

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 64 = false := by decide  -- threshold_below
example : inScopeBool 65 = true := by decide  -- threshold_at (inclusive)
example : inScopeBool 66 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : inScope 65 := by unfold inScope; decide  -- threshold_at (inclusive, Prop)
example : ¬ inScope 64 := by unfold inScope; decide  -- outside (Prop)
example : inScope 65 ↔ specInScope 65 := agree_scope 65
example (age : Nat) : inScope age ↔ specInScope age := agree_scope age

end JapanTaxLaw.LocalTax706ElderlyAge65Inclusive
