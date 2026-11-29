import JapanTaxLaw.TaxFinance

/-
# LocalTax700_60ThreeHundredThousandInclusive — pinned clause 「ずれかに該当する場合には、その違反行為をした者は、三十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 700_60, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8700106aee04bfd2408cfa2537f10f427bb891f2535b768e9de753720bcbe6e1.
原文逐語: 「ずれかに該当する場合には、その違反行為をした者は、三十万円以下」
Scope: ONLY the 三十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 700_60(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax700_60ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax700_60ThreeHundredThousandInclusive
