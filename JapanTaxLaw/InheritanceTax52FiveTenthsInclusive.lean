import JapanTaxLaw.TaxFinance

/-
# InheritanceTax52FiveTenthsInclusive — pinned clause 「五以上である場合における延納相続税額」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 52, paragraph 1.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|5e2d9b512699ffec1f3d55b8b23435a27d7812af9e1618b095b3f002e67b738a.
原文逐語: 「五以上である場合における延納相続税額」
Scope: ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納相続税額 in 相続税法 art. 52(1). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation, the 担保供与 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax52FiveTenthsInclusive

open JapanTaxLaw.TaxFinance

/-- 「五以上」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (tenths : Nat) : Prop := 5 <= tenths

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (tenths : Nat) : Bool := decide (5 <= tenths)

end JapanTaxLaw.InheritanceTax52FiveTenthsInclusive
