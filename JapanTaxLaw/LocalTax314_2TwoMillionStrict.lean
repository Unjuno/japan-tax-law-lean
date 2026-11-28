import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2TwoMillionStrict — pinned clause 「その超える金額（その金額が二百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ba5ed87054c506dda53a4c70945512c98ae5a4fb3c1e54d5a24b397201b858b0.
原文逐語: 「その超える金額（その金額が二百万円を超える」
Scope: ONLY the 二百万円を超える STRICT ceiling on the 超過金額 (the amount is capped at 2,000,000 yen) in 地方税法 art. 314_2(1), item 2. The 超過金額 computation, the 課税標準 details and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2TwoMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「二百万を超える」 — statutory threshold literal 2_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 2_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2_000_000 < amount)

end JapanTaxLaw.LocalTax314_2TwoMillionStrict
