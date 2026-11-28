import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7ThreeInclusive — pinned clause 「前項の規定により指定を取り消すときは、指定の取消しを受ける都道府県等について、三年以内」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 6.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|5b50fd04a6f67b375a63cfcd54684dc6fb578d39fcc8938590b8d8b9e4ed7f4b.
原文逐語: 「前項の規定により指定を取り消すときは、指定の取消しを受ける都道府県等について、三年以内」
Scope: ONLY the 三年以内 (a designation ban of at most three years imposed on a prefecture whose 指定 is revoked) INCLUSIVE ceiling in 地方税法 art. 314_7(6). The 第五項 revocation grounds, the 都道府県等 designation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以内」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 3

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 3)

end JapanTaxLaw.LocalTax314_7ThreeInclusive
