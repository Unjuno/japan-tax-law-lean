import JapanTaxLaw.TaxFinance

/-
# LocalTax700_68ThreeHundredThousandInclusive — pinned clause 「した者は、三十万円以下の罰金に処する。一第」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 700_68, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|261db6f82d6cdfdf406afc933bb01a56fa1b55d99383914bff4c281ba8369b6f.
原文逐語: 「した者は、三十万円以下の罰金に処する。一第」
Scope: ONLY the 三十万以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 700_68(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax700_68ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「三十万以下」 — statutory threshold literal 300_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 300_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 300_000)

end JapanTaxLaw.LocalTax700_68ThreeHundredThousandInclusive
