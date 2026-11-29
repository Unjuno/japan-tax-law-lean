import JapanTaxLaw.TaxFinance

/-
# LocalTax150FiveHundredThousandInclusive — pinned clause 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 150, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|fc8fdb09b889eb98a86495695e97e8fd482d994bbbd747eb4cbae4df59a52407.
原文逐語: 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、」
Scope: ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 150(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax150FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「五十万以下」 — statutory threshold literal 500_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 500_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 500_000)

end JapanTaxLaw.LocalTax150FiveHundredThousandInclusive
