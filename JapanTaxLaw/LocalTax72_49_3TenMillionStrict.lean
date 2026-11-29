import JapanTaxLaw.TaxFinance

/-
# LocalTax72_49_3TenMillionStrict — pinned clause 「千万円を超える額でその免れた税額に相当する額以下の額とすることができる。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_49_3, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0689448bf2d1d0afc3d869fc0626f890e910d72db1d39f4185b54ecd5c4549a8.
原文逐語: 「千万円を超える額でその免れた税額に相当する額以下の額とすることができる。」
Scope: ONLY the 千万を超える STRICT ceiling on the statutory amount (at most 10,000,000) in 地方税法 art. 72_49_3(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_49_3TenMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「千万を超える」 — statutory threshold literal 10_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 10_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (10_000_000 < amount)

end JapanTaxLaw.LocalTax72_49_3TenMillionStrict
