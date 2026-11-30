import JapanTaxLaw.TaxFinance
import JapanTaxLaw.GiftTax
import JapanTaxLaw.SpecialGiftRate

/-!
# GiftTaxCombinedRate — 贈与税の基礎控除・税率の合成回帰検証 (Series C priority)

Source (pinned, same as GiftTax.lean / SpecialGiftRate.lean):
  Law id: 325AC0000000073 (相続税法) / 332AC0000000026 (租税特別措置法)
  Revision: 325AC0000000073_20260401_506AC0000000008
  Amendment enforcement date: 2026-04-01 / 2026-11-01
  Raw snapshot sha256: C01BB9BE910CE849C82E26F1DD5D262DDF5BB55A1BF042512451460F275043A7

Regression harness for the reported "basic-deduction / rate synthesis" problem
(objective §6): interaction of the ¥600,000 general basic deduction (相続税法
art. 21-5) and the ¥1,100,000 special basic deduction (租税特別措置法 art. 70の2の4)
with the general and special rate tables.  It does **not** resolve the open
art. 70の2の5(2)–(6) interplay; it pins the model's behaviour at the deduction
boundaries so that any future change to `giftBasicDeduction` /
`specialGiftBasicDeduction` or to the rate tables is caught by the kernel.

Scope limits (explicit, as in SpecialGiftRate.lean):
  * Eligibility gates are caller-established booleans.
  * Mixed special/general property pro-rata (art. 70の2の5(3)) is NOT modelled.
  * This module only composes the two already-pinned models; it introduces no new
    statutory interpretation.
-/

namespace JapanTaxLaw

open JapanTaxLaw.TaxFinance

/-- Combined gift tax for a taxpayer who has *both* general and special (lineal-
    ascendant) gift property: apply the general table to the general base and the
    special table to the special base, after their respective basic deductions.
    Eligibility for the special portion is caller-established. -/
def combinedGiftTax (generalBase specialBase : Money) (specialEligible : Bool) : Money :=
  giftTax generalBase +
    (if specialEligible then specialGiftTax ⟨specialEligible, true⟩ specialBase
     else giftTax specialBase)

/-- At a zero general base the general portion contributes ¥0. -/
theorem combinedGiftTax_zero_general (s : Money) (e : Bool) :
    combinedGiftTax 0 s e = (if e then specialGiftTax ⟨e, true⟩ s else giftTax s) := by
  unfold combinedGiftTax
  simp [giftTax, giftPortionTax_zero]

/-- At a zero special base the special portion contributes ¥0 (eligible case). -/
theorem combinedGiftTax_zero_special_eligible (g : Money) :
    combinedGiftTax g 0 true = giftTax g + specialGiftTax ⟨true, true⟩ 0 := by
  unfold combinedGiftTax
  simp

/-- The special table zeroes out at its own 1,100,000 basic deduction. -/
theorem combinedGiftTax_special_zero_at_deduction :
    specialGiftTax ⟨true, true⟩ specialGiftBasicDeduction = 0 := by
  unfold specialGiftTax specialGiftBasicDeduction specialGiftPortionTax
  decide

/-- The general table at the general basic deduction is 0: the ¥600,000 basic
    deduction (art. 21-5) zeroes out the base before the rate table applies. -/
theorem giftTax_at_general_deduction :
    giftTax giftBasicDeduction = 0 := by decide

/-- Order-independence of saturating subtraction: applying the two basic
    deductions in either order to a single base yields the same residual
    (regression pin for the "synthesis" question). -/
theorem combined_deduction_order_independent (x : Money) :
    (x - giftBasicDeduction) - specialGiftBasicDeduction =
      (x - specialGiftBasicDeduction) - giftBasicDeduction := by
  unfold giftBasicDeduction specialGiftBasicDeduction
  by_cases h : x ≥ 1700000
  · have h1 : 600000 ≤ x := Nat.le_trans (by decide) h
    have h2 : 1100000 ≤ x := Nat.le_trans (by decide) h
    rw [Nat.sub_sub, Nat.sub_sub]
  · have hlt : x < 1700000 := Nat.lt_of_not_le h
    have hle : x ≤ 1699999 := Nat.le_of_lt_succ hlt
    have hxa : x - 600000 ≤ 1099999 := Nat.sub_le_sub_right hle 600000
    have hxa' : x - 600000 ≤ 1100000 := Nat.le_trans hxa (by decide)
    have hxb : x - 1100000 ≤ 599999 := Nat.sub_le_sub_right hle 1100000
    have hxb' : x - 1100000 ≤ 600000 := Nat.le_trans hxb (by decide)
    rw [Nat.sub_eq_zero_of_le hxa', Nat.sub_eq_zero_of_le hxb']

end JapanTaxLaw
