import JapanTaxLaw.TaxFinance

/-
# LocalTax324TwoMillionStrict — pinned clause 「前項の納入しなかつた金額が二百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 324, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|774efd73c5d3e8ab66cd17e7d1631f9d4d002fdebee3b8df4220822a7f6d1bde.
原文逐語: 「前項の納入しなかつた金額が二百万円を超える」
Scope: ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 324(4). The 罰金の額計算, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax324TwoMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「二百万を超える」 — statutory threshold literal 2_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 2_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2_000_000 < amount)

end JapanTaxLaw.LocalTax324TwoMillionStrict
