import JapanTaxLaw.TaxFinance

/-
# LocalTax733_21FiveHundredThousandStrict — pinned clause 「免れた税額が五十万円を超える場合には、情状により」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 733_21, paragraph 5.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|45a781ca691701ef1d0825f7b17d7c27b81ab1d748232803b71b4555af494921.
原文逐語: 「免れた税額が五十万円を超える場合には、情状により」
Scope: ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 733_21(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax733_21FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

/-- 「五十万を超える」 — statutory threshold literal 500_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 500_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (500_000 < amount)

end JapanTaxLaw.LocalTax733_21FiveHundredThousandStrict
