import JapanTaxLaw.TaxFinance

/-
# LocalTax321_8_2CorrectionRequestTwoMonthsInclusive — pinned clause 「国の税務官署が当該更正の通知をした日から二月以内に限り、総務省令の定めるところにより、市町村長に対し、当該法人税額又は法人税割額につき、更正の請求をすることができる。」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 321_8_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8b7daf645472f4258fddbc1a22a31a6a31eb28e500cca1b9a6e835d029bcb18b.
原文逐語: 「国の税務官署が当該更正の通知をした日から二月以内に限り、総務省令の定めるところにより、市町村長に対し、当該法人税額又は法人税割額につき、更正の請求をすることができる。」
Scope: ONLY the 二月以内 (correction request made within two months of the tax-office correction notice) INCLUSIVE deadline in 地方税法 art. 321_8_2(1) for the 法人税割額 correction request. The 前条申告書 conditions, the 総務省令 delegation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive

open JapanTaxLaw.TaxFinance

/-- 「二月以内」 — statutory threshold literal 2; INCLUSIVE boundary. -/
def inScope (months : Nat) : Prop := months <= 2

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (months : Nat) : Bool := decide (months <= 2)

end JapanTaxLaw.LocalTax321_8_2CorrectionRequestTwoMonthsInclusive
