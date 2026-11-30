import JapanTaxLaw.TaxFinance

/-
# LocalTax14_16TwoStrict — pinned clause 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 14_16 (ArticleTitle 「第十四条の十六」), paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|27e81f401af92de65ac4cf87844bbc9150bd53e35ee1b92424529f77618d9a19.
原文逐語: 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」
Scope: ONLY the 二をこえる STRICT ceiling on the standalone statutory literal 2 in 地方税法 art. 14_16(2), needle 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax14_16TwoStrict

open JapanTaxLaw.TaxFinance

/-- 「二をこえる」 — statutory threshold literal 2; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 2 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (2 < amount)

end JapanTaxLaw.LocalTax14_16TwoStrict
