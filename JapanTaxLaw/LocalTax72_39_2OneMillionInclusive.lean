import JapanTaxLaw.TaxFinance

/-
# LocalTax72_39_2OneMillionInclusive — pinned clause 「百万円以下である場合、その猶予の期」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_39_2, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8069077b18ab0ce7ac61ef8cad9b4af748b2d0df9248f79d270616b944955424.
原文逐語: 「百万円以下である場合、その猶予の期」
Scope: ONLY the 百万以下 INCLUSIVE ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 72_39_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_39_2OneMillionInclusive

open JapanTaxLaw.TaxFinance

/-- 「百万以下」 — statutory threshold literal 1_000_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 1_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 1_000_000)

end JapanTaxLaw.LocalTax72_39_2OneMillionInclusive
