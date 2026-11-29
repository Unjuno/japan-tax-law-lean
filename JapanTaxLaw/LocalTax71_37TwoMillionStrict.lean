import JapanTaxLaw.TaxFinance

/-
# LocalTax71_37TwoMillionStrict — pinned clause 「かつた金額が二百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、二百万円を超える額でその納入しなかつた金額に相」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_37, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|63d21ac4c9ae892c28ddd45395cb547b5f921808b6fd25f72ee220e9675709e7.
原文逐語: 「かつた金額が二百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、二百万円を超える額でその納入しなかつた金額に相」
Scope: ONLY the 二百万を超える STRICT ceiling on the statutory amount (at most 2,000,000) in 地方税法 art. 71_37(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_37TwoMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「二百万を超える」 — statutory threshold literal 2_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 2_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2_000_000 < amount)

end JapanTaxLaw.LocalTax71_37TwoMillionStrict
