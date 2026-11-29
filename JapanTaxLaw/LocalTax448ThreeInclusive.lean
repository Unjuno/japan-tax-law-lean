import JapanTaxLaw.TaxFinance

/-
# LocalTax448ThreeInclusive — pinned clause 「円ホ三輪以上のもの（総務省令で定」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 448, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|fd267950c0dd5cc37bab6938c5da1110a2b00980fbb92fb7396a802746ada745.
原文逐語: 「円ホ三輪以上のもの（総務省令で定」
Scope: ONLY the 三以上 INCLUSIVE FLOOR on the number of wheels (at least 3) in 地方税法 art. 448(1). The adjacent cubic-centimetre/kilowatt decimals (〇・〇二リットル, 〇・二五キロワット, etc.), all other thresholds/tax amounts, the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax448ThreeInclusive

open JapanTaxLaw.TaxFinance

/-- 「三以上」 — statutory threshold literal 3; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := 3 <= amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (3 <= amount)

end JapanTaxLaw.LocalTax448ThreeInclusive
