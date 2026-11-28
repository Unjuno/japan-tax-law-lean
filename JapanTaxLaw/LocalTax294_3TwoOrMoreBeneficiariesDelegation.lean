import JapanTaxLaw.TaxFinance

/-
# LocalTax294_3TwoOrMoreBeneficiariesDelegation — pinned clause 「受益者が二以上ある場合における第一項の規定の適用、前項」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 294_3, paragraph 3.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|ba7653ddfd95b9dee37114d7c6f715c278050149b3cbf7481252dc97e9c771e5.
原文逐語: 「受益者が二以上ある場合における第一項の規定の適用、前項」
Scope: ONLY the 二以上 (two or more) INCLUSIVE count threshold on the 受益者 (beneficiaries) in 地方税法 art. 294_3(3). The 信託財産の給付判定 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation

open JapanTaxLaw.TaxFinance

/-- 「二以上」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (beneficiaries : Nat) : Prop := 2 <= beneficiaries

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (beneficiaries : Nat) : Bool := decide (2 <= beneficiaries)

end JapanTaxLaw.LocalTax294_3TwoOrMoreBeneficiariesDelegation
