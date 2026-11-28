import JapanTaxLaw.LocalTax483ThreeMillionStrictSpec

/- Kernel-decided boundary checks for 「、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該申告納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、」. -/
namespace JapanTaxLaw.LocalTax483ThreeMillionStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 2_999_999 = false := by decide  -- threshold_below
example : inScopeBool 3_000_000 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 3_000_001 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 3_000_000 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 3_000_001 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 3_000_001 ↔ specInScope 3_000_001 := agree_scope 3_000_001
example (amount : Nat) : inScope amount ↔ specInScope amount := agree_scope amount

end JapanTaxLaw.LocalTax483ThreeMillionStrict
