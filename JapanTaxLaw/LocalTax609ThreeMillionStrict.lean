import JapanTaxLaw.TaxFinance

/-
# LocalTax609ThreeMillionStrict — pinned clause 「した税額）が三百万円を超えるときは、同項」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 609, paragraph 4.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|3a63650a4f97549850f3c839dc030bed629cf0647c3ec752aa312ade4ccff28f.
原文逐語: 「した税額）が三百万円を超えるときは、同項」
Scope: ONLY the 三百万円を超える STRICT threshold on the 加算後累積納付税額 (adjusted cumulative paid tax amount exceeding 3,000,000 yen) in 地方税法 art. 609(4). The 控除額算定, the 不申告判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax609ThreeMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「三百万を超える」 — statutory threshold literal 3_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 3_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3_000_000 < amount)

end JapanTaxLaw.LocalTax609ThreeMillionStrict
