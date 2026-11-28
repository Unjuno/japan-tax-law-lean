import JapanTaxLaw.TaxFinance

/-
# LocalTax321_8OneHundredMillionStrict — pinned clause 「）現在における資本金の額又は出資金の額が一億円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 321_8, paragraph 63.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|6b243622dbdaf834d2685b44672647e83c36fb911fddfaaa903eccefde4783ca.
原文逐語: 「）現在における資本金の額又は出資金の額が一億円を超える」
Scope: ONLY the 一億円を超える STRICT floor on the 資本金の額又は出資金の額 (corporation with capital exceeding 100,000,000 yen) in 地方税法 art. 321_8(63), item 1. The 事業年度開始の日, the 公共法人等 special rule and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax321_8OneHundredMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「一億を超える」 — statutory threshold literal 100_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 100_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (100_000_000 < amount)

end JapanTaxLaw.LocalTax321_8OneHundredMillionStrict
