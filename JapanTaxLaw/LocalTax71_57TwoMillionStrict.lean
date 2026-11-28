import JapanTaxLaw.TaxFinance

/-
# LocalTax71_57TwoMillionStrict — pinned clause 「前項の納入しなかつた金額が二百万円を超える場合には、情状により、同項の罰金の額」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 71_57, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b265cbf7e7774f8ede360ce146d35494a9a6a42e3e0cf72d679a675202d649c6.
原文逐語: 「前項の納入しなかつた金額が二百万円を超える場合には、情状により、同項の罰金の額」
Scope: ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 71_57(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax71_57TwoMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「二百万を超える」 — statutory threshold literal 2_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 2_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2_000_000 < amount)

end JapanTaxLaw.LocalTax71_57TwoMillionStrict
