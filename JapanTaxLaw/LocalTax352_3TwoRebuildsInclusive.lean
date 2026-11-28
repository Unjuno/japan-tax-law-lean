import JapanTaxLaw.TaxFinance

/-
# LocalTax352_3TwoRebuildsInclusive — pinned clause 「二回以上改築された場合には、その最初に改築された日」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 352_3, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0dcae7b8b5fe161ea1b28725bced555d54759aa66d224c1c130ff1e9b8d79a45.
原文逐語: 「二回以上改築された場合には、その最初に改築された日」
Scope: ONLY the 二回以上 (house rebuilt two or more times after the disaster) INCLUSIVE count floor in 地方税法 art. 352_3(1). The disaster-date definition, the 課税標準特例 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二回以上」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (count : Nat) : Prop := 2 <= count

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (count : Nat) : Bool := decide (2 <= count)

end JapanTaxLaw.LocalTax352_3TwoRebuildsInclusive
