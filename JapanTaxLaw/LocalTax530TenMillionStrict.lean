import JapanTaxLaw.TaxFinance

/-
# LocalTax530TenMillionStrict — pinned clause 「千万円を超える場合には、情状により、同項の」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 530, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|8ffbb9a5828aeb2721ce17c063519a3788819f51aeee598f97ba8fc4653c570d.
原文逐語: 「千万円を超える場合には、情状により、同項の」
Scope: ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 530(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax530TenMillionStrict

open JapanTaxLaw.TaxFinance

/-- 「千万を超える」 — statutory threshold literal 10_000_000; STRICT boundary. -/
def inScope (amount : Nat) : Prop := 10_000_000 < amount

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (10_000_000 < amount)

end JapanTaxLaw.LocalTax530TenMillionStrict
