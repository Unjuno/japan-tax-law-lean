import JapanTaxLaw.TaxFinance

/-
# LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive — pinned clause 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_49_10, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1bb28e09be6f32e1f1e9fac6796c152ce36e0f416351f5152d39641cd6ce5240.
原文逐語: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 72_49_10(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive
