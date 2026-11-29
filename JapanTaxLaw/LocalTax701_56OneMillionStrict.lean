import JapanTaxLaw.TaxFinance

/-
# LocalTax701_56OneMillionStrict — pinned clause 「前項の免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 701_56, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8cd88aa80e40e80414d8d2f95637b740ff574ad2c13a93bfc10977608ee49c6a.
原文逐語: 「前項の免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える」
Scope: ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 701_56(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax701_56OneMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「百万を超える」 — statutory threshold literal 1_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 1_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (1_000_000 < amount)

end JapanTaxLaw.LocalTax701_56OneMillionStrict
