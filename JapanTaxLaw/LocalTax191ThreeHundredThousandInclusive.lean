import JapanTaxLaw.TaxFinance

/-
# LocalTax191ThreeHundredThousandInclusive — pinned clause 「をした者は、三十万円以下の罰金」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 191, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|a520bd03e3e20661955bd155e27a5d2f13668a99a735d90241a316175ee036cc.
原文逐語: 「をした者は、三十万円以下の罰金」
Scope: ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 191(1). The 虚偽申告・不正手段の構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax191ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax191ThreeHundredThousandInclusive
