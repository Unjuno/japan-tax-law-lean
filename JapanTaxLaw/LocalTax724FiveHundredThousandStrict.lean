import JapanTaxLaw.TaxFinance

/-
# LocalTax724FiveHundredThousandStrict — pinned clause 「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 724, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|0f67383e84be3662229d09ac322080ef449093eb11284655de83424babc43504.
原文逐語: 「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」
Scope: ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 724(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax724FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「五十万を超える」 — statutory threshold literal 500_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 500_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (500_000 < amount)

end JapanTaxLaw.LocalTax724FiveHundredThousandStrict
