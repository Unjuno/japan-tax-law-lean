import JapanTaxLaw.TaxFinance

/-
# LocalTax154LoadAtMost2TonsInclusive — pinned clause 「（２）　最大積載量が一トンを超え、二トン以下のもの」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 154, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|692c5b6981dbac35fd47ee4c45d147fb39eec5ffbddfd131dcb782ea3d5f8025.
原文逐語: 「（２）　最大積載量が一トンを超え、二トン以下のもの」
Scope: ONLY the 二トン以下 (maximum load capacity at most 2 tonnes) INCLUSIVE ceiling in 地方税法 art. 154(1) item (２) for the 自動車税 classification. The 一トンを超え lower bound, the 総排気量 brackets, the 標準税率 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二トン以下」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (load : Nat) : Prop := load <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (load : Nat) : Bool := decide (load <= 2)

end JapanTaxLaw.LocalTax154LoadAtMost2TonsInclusive
