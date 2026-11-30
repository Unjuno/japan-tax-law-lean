import JapanTaxLaw.TaxFinance

/-
# LocalTax733_7ThreeHundredThousandInclusive — pinned clause 「三十万円以下」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_7 (ArticleTitle 「第七百三十三条の七」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|6ae1ca6abdfa42e839b0e68c79536e51e9302bc411d5bde42d7022d2c296f9ce.
原文逐語: 「三十万円以下」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 733_7(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_7ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax733_7ThreeHundredThousandInclusive
