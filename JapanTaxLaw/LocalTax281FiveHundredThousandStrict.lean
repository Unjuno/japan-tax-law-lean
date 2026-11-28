import JapanTaxLaw.TaxFinance

/-
# LocalTax281FiveHundredThousandStrict — pinned clause 「前項の免れた税額が五十万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 281, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|c3cf28b90515e2f1918b436ec5422e3902b838352bddbd6f8962a3092f017fa0.
原文逐語: 「前項の免れた税額が五十万円を超える」
Scope: ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 281(5). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax281FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「五十万を超える」 — statutory threshold literal 500_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 500_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (500_000 < amount)

end JapanTaxLaw.LocalTax281FiveHundredThousandStrict
