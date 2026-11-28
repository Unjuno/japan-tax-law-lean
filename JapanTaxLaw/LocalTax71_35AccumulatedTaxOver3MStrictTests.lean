import JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrictSpec

/- Kernel-decided boundary checks for 「第三項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累」. -/
namespace JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrict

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

end JapanTaxLaw.LocalTax71_35AccumulatedTaxOver3MStrict
