import JapanTaxLaw.TaxFinance

/-
# LocalTax80ThreeHundredThousandInclusive — pinned clause 「その違反行為をした者は、三十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 80, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ed044a065878357c3acee071aadacee640d0f397e5adadd44dc0926e1fb5e67a.
原文逐語: 「その違反行為をした者は、三十万円以下」
Scope: ONLY the 三十万円以下 (a fine of at most 300,000 yen for a false declaration of a 納税管理人) INCLUSIVE ceiling in 地方税法 art. 80(1). The 虚偽の申告手段, the 承認・認定 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax80ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax80ThreeHundredThousandInclusive
