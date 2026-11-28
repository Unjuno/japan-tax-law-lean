import JapanTaxLaw.TaxFinance

/-
# InheritanceTax38FiveTenthsInclusive — pinned clause 「五以上である場合には、延納税額を不動産等の価額」

Pinned: law 325AC0000000073 (相続税法), revision 325AC0000000073_20260401_506AC0000000008,
article Num 38, paragraph 2.
Raw: data/raw/325AC0000000073_20260401_506AC0000000008.law.json (SHA-256 c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7). Normative unit: NORM|14895b5a37272601c3b08d05bca8d37d6a111634b926807c4c5375f179de1131.
原文逐語: 「五以上である場合には、延納税額を不動産等の価額」
Scope: ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納年割額 division in 相続税法 art. 38(2). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.InheritanceTax38FiveTenthsInclusive

open JapanTaxLaw.TaxFinance

/-- 「五以上」 — statutory threshold literal 5; INCLUSIVE boundary. -/
def inScope (tenths : Nat) : Prop := 5 <= tenths

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (tenths : Nat) : Bool := decide (5 <= tenths)

end JapanTaxLaw.InheritanceTax38FiveTenthsInclusive
