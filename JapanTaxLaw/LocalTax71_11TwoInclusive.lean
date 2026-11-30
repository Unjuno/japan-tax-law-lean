import JapanTaxLaw.TaxFinance

/-
# LocalTax71_11TwoInclusive — pinned clause 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_11 (ArticleTitle 「第七十一条の十一」), paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|21723a60d0f2e221e8ea540b1b239aa757fcca6b8d05bc345e0d32d5e0401e8b.
原文逐語: 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」
Scope: ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 71_11(1), needle 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_11TwoInclusive

open JapanTaxLaw.TaxFinance

/-- 「二以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 2)

end JapanTaxLaw.LocalTax71_11TwoInclusive
