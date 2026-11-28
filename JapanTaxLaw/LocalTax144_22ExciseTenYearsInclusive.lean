import JapanTaxLaw.TaxFinance

/-
# LocalTax144_22ExciseTenYearsInclusive — pinned clause 「免税証の交付を受け、免税軽油の引取りを行つたときは、その違反行為をした者は、十年以下の拘禁刑若し」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 144_22, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|4a60db1615e6b7dcd5a2dbd925dc871d77780f823e173d0120e99e6400ca243f.
原文逐語: 「免税証の交付を受け、免税軽油の引取りを行つたときは、その違反行為をした者は、十年以下の拘禁刑若し」
Scope: ONLY the 十年以下 (imprisonment for at most ten years) INCLUSIVE ceiling in 地方税法 art. 144_22(1) for the 免税軽油 evasion offence. The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive

open JapanTaxLaw.TaxFinance

/-- 「十年以下」 — statutory threshold literal 10; INCLUSIVE boundary. -/
def inScope (years : Nat) : Prop := years <= 10

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years <= 10)

end JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive
