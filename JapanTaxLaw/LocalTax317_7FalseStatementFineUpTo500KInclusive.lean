import JapanTaxLaw.TaxFinance

/-
# LocalTax317_7FalseStatementFineUpTo500KInclusive — pinned clause 「前条第一項から第四項までの規定により提出すべき給与支払報告書、届出書若しくは公的年金等支払報告書を提出しなかつたとき、又は虚偽の記載をした給与支払報告書、届出書若しくは公的年金等支払報告書を提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 317_7, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|a1b20eac520612c58579c14ce96a774987730fbb8f2f98756485795fd5a7fbb1.
原文逐語: 「前条第一項から第四項までの規定により提出すべき給与支払報告書、届出書若しくは公的年金等支払報告書を提出しなかつたとき、又は虚偽の記載をした給与支払報告書、届出書若しくは公的年金等支払報告書を提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」
Scope: ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for a false 給与支払報告書/公的年金等支払報告書 under 地方税法 art. 317_7(1). The 一年以下の拘禁刑 imprisonment limb, the filing/non-filing conduct elements and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万円以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (fine : Nat) : Prop := fine <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (fine : Nat) : Bool := decide (fine <= 500_000)

end JapanTaxLaw.LocalTax317_7FalseStatementFineUpTo500KInclusive
