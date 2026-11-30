import JapanTaxLaw.TaxFinance

/-
# LocalTax72_24_7FiveStrict — pinned clause 「五項までに規定する標準税率を超える税率で事業税」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 72_24_7 (ArticleTitle 「第七十二条の二十四の七」), paragraph 9.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|71044a795444efbe721971dcfb6c1bbb4c0f73590ffc0213cf67e349cc5201a7.
原文逐語: 「五項までに規定する標準税率を超える税率で事業税」
Scope: ONLY the 五を超える STRICT ceiling on the standalone statutory literal 5 in 地方税法 art. 72_24_7(9), needle 「五項までに規定する標準税率を超える税率で事業税」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax72_24_7FiveStrict

open JapanTaxLaw.TaxFinance

/-- 「五を超える」 — statutory threshold literal 5; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 5 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (5 < amount)

end JapanTaxLaw.LocalTax72_24_7FiveStrict
