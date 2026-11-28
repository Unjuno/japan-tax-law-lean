import JapanTaxLaw.TaxFinance

/-
# LocalTax724OneMillionStrict — pinned clause 「第一項の免れた税額又は前項の納入しなかつた金額が百万円を超える場合には」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 724, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|73f9cbafbb751533c51805dce62f3e2143b7b32644557913c3129480e287bae9.
原文逐語: 「第一項の免れた税額又は前項の納入しなかつた金額が百万円を超える場合には」
Scope: ONLY the 百万円を超える STRICT threshold on the 免れた税額又は納入しなかつた金額 (unpaid amount exceeding 1,000,000 yen) in 地方税法 art. 724(3). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax724OneMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「百万を超える」 — statutory threshold literal 1_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_000_000 < amount)

end JapanTaxLaw.LocalTax724OneMillionStrict
