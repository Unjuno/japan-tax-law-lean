import JapanTaxLaw.TaxFinance

/-
# LocalTax706ElderlyAge65Inclusive — pinned clause 「前項の規定にかかわらず、市町村は、当該年度の初日において、当該市町村の国民健康保険税の納税義務者が老齢等年金給付（国民年金法による老齢基礎年金その他の同法又は厚生年金保険法による老齢、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるもの及びこれらの年金たる給付に類する老齢若しくは退職、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるものをいう。以下この節において同じ。）の支払を受けている年齢六十五歳以上の被保険者である世帯主（災害その他の特別の事情があ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 706, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|18c2b567043904599481385623674784a2c07a2fbb140687800282cb01df2589.
原文逐語: 「前項の規定にかかわらず、市町村は、当該年度の初日において、当該市町村の国民健康保険税の納税義務者が老齢等年金給付（国民年金法による老齢基礎年金その他の同法又は厚生年金保険法による老齢、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるもの及びこれらの年金たる給付に類する老齢若しくは退職、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるものをいう。以下この節において同じ。）の支払を受けている年齢六十五歳以上の被保険者である世帯主（災害その他の特別の事情があ」
Scope: ONLY the 六十五歳以上 (insured receiving old-age pension aged 65 or over) INCLUSIVE age floor in 地方税法 art. 706(2) for the 国民健康保険税 特別徴収 exception. The 老齢等年金給付 definition, the 年度の初日 base date and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax706ElderlyAge65Inclusive

open JapanTaxLaw.TaxFinance

/-- 「六十五歳以上」 — statutory threshold literal 65; INCLUSIVE boundary. -/
def inScope (age : Nat) : Prop := 65 <= age

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (age : Nat) : Bool := decide (65 <= age)

end JapanTaxLaw.LocalTax706ElderlyAge65Inclusive
