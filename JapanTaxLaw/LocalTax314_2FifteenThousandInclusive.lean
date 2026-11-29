import JapanTaxLaw.TaxFinance

/-
# LocalTax314_2FifteenThousandInclusive — pinned clause 「命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧生命保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|d27d0064b2199c0b0673049d4a9f1ae0cf53b2a71aebdffb2e6ce46a0376d7ed.
原文逐語: 「命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧生命保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合」
Scope: ONLY the 一万五千以下 INCLUSIVE ceiling on the statutory amount (at most 15,000) in 地方税法 art. 314_2(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_2FifteenThousandInclusive

open JapanTaxLaw.TaxFinance

/-- 「一万五千以下」 — statutory threshold literal 15_000; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 15_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 15_000)

end JapanTaxLaw.LocalTax314_2FifteenThousandInclusive
