import JapanTaxLaw.TaxFinance

/-
# LocalTax701_38ThreeHundredThousandInclusive — pinned clause 「三十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_38 (ArticleTitle 「第七百一条の三十八」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b8a76737687de99371193ab1f13b92d19f65138ff8892712e7c965890d3b552c.
原文逐語: 「三十万円以下」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 701_38(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_38ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax701_38ThreeHundredThousandInclusive
