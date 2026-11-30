import JapanTaxLaw.TaxFinance

/-
# LocalTax609FiveHundredThousandStrict — pinned clause 「加算した金額。次項において「加算後累積納付税額」という。）が五十万円を超えるときは、前項に規定する不申告加算金額は、同項の規定にかかわら」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 609 (ArticleTitle 「第六百九条」), paragraph 3.
Raw: C:\Users\junny\japan-tax-law-lean\data\raw\325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b325ee536477715ebf485d2c0189b171d53f0dc959a94ff74702d1dde4e15f76.
原文逐語: 「加算した金額。次項において「加算後累積納付税額」という。）が五十万円を超えるときは、前項に規定する不申告加算金額は、同項の規定にかかわら」
Scope: ONLY the 五十万を超える STRICT ceiling on the standalone statutory literal 500,000 in 地方税法 art. 609(3), needle 「加算した金額。次項において「加算後累積納付税額」という。）が五十万円を超えるときは、前項に規定する不申告加算金額は、同項の規定にかかわら」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax609FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「五十万を超える」 — statutory threshold literal 500_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 500_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (500_000 < amount)

end JapanTaxLaw.LocalTax609FiveHundredThousandStrict
