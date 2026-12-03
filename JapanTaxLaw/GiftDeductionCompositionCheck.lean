import JapanTaxLaw.GiftTax
import JapanTaxLaw.SpecialGiftRate

/-!
# GiftDeductionCompositionCheck — priority regression (Directive §6)

Pinned sources (already attested in the imported modules):

  * 相続税法 325AC0000000073 / 325AC0000000073_20260401_506AC0000000008
    art. 21-5: 基礎控除 600,000 円; art. 21-7: 一般税率表.
  * 租税特別措置法 332AC0000000026 / 332AC0000000026_20261101_507AC0000000013
    art. 70の2の4: 基礎控除 1,100,000 円; art. 70の2の5: 特例税率表.

This module is a bounded kernel-decided REGRESSION CHECK on the composition of
the two deductions and the two rate tables.  It is not a new tax computation.
It records the H/T/D/C/U candidate for the stale documentation statement in
`SpecialGiftRate.lean` lines 50-51 ("the same ¥600,000 basic deduction"),
contradicted by that module's own pinned constant `specialGiftBasicDeduction =
1_100_000` (lines 138-149).

H: The two statutory deductions differ (600,000 vs 1,100,000); a re-use of the
   general deduction in the special branch would change tax at 600,000 < x <=
   1,100,000.
T: Re-extract both constants from the pinned statutes; evaluate `giftTax` and
   `specialGiftTax` at x = 600000, 600001, 1100000, 1100001, 3100000.
D: PASS for the model — the special branch uses 1,100,000; the line 50-51
   comment is stale documentation, not an arithmetic error. Negative control:
   replacing the constant with 600,000 would make `specialGiftTax ... 1_100_000`
   non-zero, contradicting the kernel check below.
C: The eligibility facts (lineal ascendant, age >= 18) are caller-established;
   art. 70の2の5(3) mixed-property pro-rata is not modelled.
U: Official NTA worked examples and the 2026 revision's application timing are
   not re-verified here; human legal review pending.

Scope: finite boundary checks only; no universality claim beyond the imported
universal domination theorem.
-/

namespace JapanTaxLaw

open JapanTaxLaw

example : giftBasicDeduction = 600_000 := rfl
example : specialGiftBasicDeduction = 1_100_000 := rfl
example : specialGiftBasicDeduction - giftBasicDeduction = 500_000 := by decide

-- at the general deduction both taxes are zero
example : giftTax 600_000 = 0 := by decide
example : specialGiftTax ⟨true, true⟩ 600_000 = 0 := by decide

-- between the two deductions only the special branch is still zero
example : giftTax 600_001 = giftPortionTax 1 := by decide
example : specialGiftTax ⟨true, true⟩ 600_001 = 0 := by decide

-- at the special deduction the special tax is zero, general is not
example : specialGiftTax ⟨true, true⟩ 1_100_000 = 0 := by decide
example : giftTax 1_100_000 = giftPortionTax 500_000 := by decide
example : giftTax 1_100_000 = 50_000 := by decide

-- immediately above the special deduction
example : specialGiftTax ⟨true, true⟩ 1_100_001 = specialGiftPortionTax 1 := by decide
example : specialGiftTax ⟨true, true⟩ 3_100_000 = specialGiftPortionTax 2_000_000 := by decide

-- ineligible facts fall back to the general computation
example : specialGiftTax ⟨false, true⟩ 5_000_000 = giftTax 5_000_000 := by decide
example : specialGiftTax ⟨true, false⟩ 5_000_000 = giftTax 5_000_000 := by decide

end JapanTaxLaw
