import JapanTaxLaw.TaxFinance

/-
# LocalTax603_2_2ExemptionPeriodOver2YearsStrict — pinned clause 「市町村は、土地の所有者等が、その所有する土地を前条第一項の規定に該当する土地（以下本項において「免除土地」という。）として使用し、又は使用させようとする場合において、市町村長が当該事実を認定したところに基づいて定める日から二年を経過する日までの期間（当該認定に係る建物若しくは構築物の建設又は特定施設の整備に要する期間が通常二年を超えることその他その期間を延長することにつきやむを得ない理由があると市町村長が認める場合には、土地の所有者等の申請に基づき五年を超えない範囲内で市町村」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 603_2_2, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|040068f9a106a0f172688d98c7157cefc7be09fe6250fcf54df11f83d4a00762.
原文逐語: 「市町村は、土地の所有者等が、その所有する土地を前条第一項の規定に該当する土地（以下本項において「免除土地」という。）として使用し、又は使用させようとする場合において、市町村長が当該事実を認定したところに基づいて定める日から二年を経過する日までの期間（当該認定に係る建物若しくは構築物の建設又は特定施設の整備に要する期間が通常二年を超えることその他その期間を延長することにつきやむを得ない理由があると市町村長が認める場合には、土地の所有者等の申請に基づき五年を超えない範囲内で市町村」
Scope: ONLY the 二年を超える (construction/development period normally exceeding two years) STRICT year floor in 地方税法 art. 603_2_2(1), authorising extension of the 納税義務の免除に係る期間. The 二年を経過する日までの期間 base period, the 五年を超えない範囲内 extension ceiling, the 市町村長認定 and 確認 conditions and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict

open JapanTaxLaw.TaxFinance

/-- 「二年を超える」 — statutory threshold literal 2; STRICT boundary. -/
def inScope (years : Nat) : Prop := 2 < years

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (years : Nat) : Bool := decide (2 < years)

end JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict
