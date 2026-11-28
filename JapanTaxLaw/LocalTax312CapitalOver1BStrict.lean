import JapanTaxLaw.TaxFinance

/-
# LocalTax312CapitalOver1BStrict — pinned clause 「七　資本金等の額を有する法人で資本金等の額が十億円を超えるもののうち、従業者数の合計数が五十人以下であるもの」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 312, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|b225d375fed74a26efdb76fb14d9efd26b1d3821d60dbbfc082a90e34f3e0db9.
原文逐語: 「七　資本金等の額を有する法人で資本金等の額が十億円を超えるもののうち、従業者数の合計数が五十人以下であるもの」
Scope: ONLY the 十億円を超える (capital > 1000000000) STRICT capital floor in the 均等割 table row 七 of 地方税法 art. 312(1). The 五十人以下 employee condition, the rate amounts, the adjacent 一億円を超え十億円以下 bracket and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax312CapitalOver1BStrict

open JapanTaxLaw.TaxFinance

/-- 「十億円を超える」 — statutory threshold literal 1_000_000_000; STRICT boundary. -/
def inScope (capital : Nat) : Prop := 1_000_000_000 < capital

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (capital : Nat) : Bool := decide (1_000_000_000 < capital)

end JapanTaxLaw.LocalTax312CapitalOver1BStrict
