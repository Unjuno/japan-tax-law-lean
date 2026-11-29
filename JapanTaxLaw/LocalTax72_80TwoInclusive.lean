import JapanTaxLaw.TaxFinance

/-
# LocalTax72_80TwoInclusive — pinned clause 「二以上ある場合における第一項の規定の適用、前項に規定する信託財産の給付を受けることとされている者に該当するかどうかの判定その他前二項の規」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_80, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c050734f5da4558741c7834788886ce0679f32b826bb64bd435c6959a6501890.
原文逐語: 「二以上ある場合における第一項の規定の適用、前項に規定する信託財産の給付を受けることとされている者に該当するかどうかの判定その他前二項の規」
Scope: ONLY the 二以上 INCLUSIVE ceiling on the statutory amount (at most 2) in 地方税法 art. 72_80(3). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_80TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以上」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 2 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2 <= amount)

end JapanTaxLaw.LocalTax72_80TwoInclusive
