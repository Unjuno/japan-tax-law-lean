import JapanTaxLaw.TaxFinance

/-
# LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive — pinned clause 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 328_16, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|1cc49229a2514bba5e1c5bfaccf4d2f633cce0333554e125c1b0da989d7f702c.
原文逐語: 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 328_16(2). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive
