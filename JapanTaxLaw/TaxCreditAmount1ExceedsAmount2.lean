import JapanTaxLaw.TaxFinance

/-
# TaxCreditAmount1ExceedsAmount2 — 租税特別措置透明化法施行令 第二条（適用を第一号金額が第二号金額を超える場合に限る）

Pinned source:
  Law id: 422CO0000000067
  Official title: 租税特別措置の適用状況の透明化等に関する法律施行令
  Law type: Cabinet Order (政令)
  Revision: 422CO0000000067_20260731_508CO0000000101
  sha256: f65f12ef02c90a8fc38d5ec5e2de04efeb2ffa5899ac71fdebf116731f2724ad
  Statutory article: 第二条 (attr.Num = "2")
  Normative unit id: NORM|eeb5dcb6bb14e3f3317e72acebc60e8c634969ccd436e80e02bc176b1f711ca3

原文逐語（pinned, 一字一句改変なし, CONDITION, verbatim-unique in whole law）:
  「措置法第五十九条の二第一項（同項第一号に掲げる金額が同項第二号に掲げる金額を超える場合に限る。）の規定」

Variable contract:
  `amount1`, `amount2 : Nat` — the amounts listed in 同項第一号 and 同項第二号
  (第五十九条の二第一項 of 租税特別措置法; 円, Nat, no scaling). The cited
  tax-credit rule 措置法第五十九条の二第一項 applies ONLY when amount1 > amount2
  (「超える」, strict); equality or amount1 < amount2 is outside.

Scope: ONLY this condition gate. The substantive tax-credit rule and its
contents are NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.TaxCreditAmount1ExceedsAmount2

def applies (amount1 amount2 : Nat) : Bool :=
  decide (amount1 > amount2)

theorem equal_not_applicable : applies 5 5 = false := by decide
theorem less_not_applicable : applies 4 5 = false := by decide
theorem greater_applicable : applies 6 5 = true := by decide

end JapanTaxLaw.TaxCreditAmount1ExceedsAmount2
