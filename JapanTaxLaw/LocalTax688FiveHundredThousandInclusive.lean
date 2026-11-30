import JapanTaxLaw.TaxFinance

/-
# LocalTax688FiveHundredThousandInclusive — pinned clause 「一五十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 688 (ArticleTitle 「第六百八十八条」), paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ad92ab361e3739f36e5890156bb1c947fca0668ea0b9ae2455529ef0daba404e.
原文逐語: 「一五十万円以下」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 688(4), needle 「一五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax688FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax688FiveHundredThousandInclusive
