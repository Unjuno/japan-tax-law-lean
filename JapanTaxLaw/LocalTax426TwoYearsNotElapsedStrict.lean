import JapanTaxLaw.TaxFinance

/-
# LocalTax426TwoYearsNotElapsedStrict — pinned clause 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 426, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|cac451f6cf7baa6733c28626a95b4f9488b710a6322352fef0f8472bc0fa6199.
原文逐語: 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者」
Scope: ONLY the 二年 STRICT upper bound on the elapsed period (elapsed < 2 years) in 地方税法 art. 426(1). The categorical 拘禁刑以上 context and other numerals are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax426TwoYearsNotElapsedStrict

open JapanTaxLaw.TaxFinance

/-- 「二を経過しない」 — statutory threshold literal 2; STRICT boundary. -/
def inScope (years : Nat) : Prop := years < 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (years < 2)

end JapanTaxLaw.LocalTax426TwoYearsNotElapsedStrict
