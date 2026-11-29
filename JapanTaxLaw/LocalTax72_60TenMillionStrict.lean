import JapanTaxLaw.TaxFinance

/-
# LocalTax72_60TenMillionStrict — pinned clause 「税額が千万円を超える場合には、情」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_60, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ac00cce6d3e15b9368160b76d426cf96a9d2dad7f5ac049670ba2604c6d03f52.
原文逐語: 「税額が千万円を超える場合には、情」
Scope: ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 72_60(2). The 情状判断, the 罰金 ceiling and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_60TenMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「千万を超える」 — statutory threshold literal 10_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 10_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (10_000_000 < amount)

end JapanTaxLaw.LocalTax72_60TenMillionStrict
