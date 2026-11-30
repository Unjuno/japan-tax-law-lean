import JapanTaxLaw.ForeignResidentBondCreditTenPercent

/-!
# ForeignResidentBondCreditTenPercentSpec — independent restatement

Pinned: law 337CO0000000227 / art.17(1) item 1; needle 「…百分の十の税率…」.

Independent formulation: define the two prorated quantities directly as
floored rational products, then subtract with saturating subtraction. The
bridge to the implementation is proved separately; no implementation ids are
used in the spec definitions.
-/

namespace JapanTaxLaw.ForeignResidentBondCreditTenPercent

/-- 独立定式: 割合適用 = floor(amount * num / den)、den=0 は 0。 -/
def specProrate (amount : Nat) (num : Nat) (den : Nat) : Nat :=
  match den with
  | 0 => 0
  | _ => (amount * num) / den

/-- 独立定式: 税率は 10/100、優先的に 1/10 として適用。 -/
def specRate (gain : Nat) : Nat := (gain * 10) / 100

/-- 独立定式: 源泉所得税按分 - 期間対応差益按分 × 10%（下限 0）。 -/
def specCredit (withheld : Nat) (gain : Nat) (num : Nat) (den : Nat) : Nat :=
  specProrate withheld num den - specRate (specProrate gain num den)

theorem agreeProrate (amount num den : Nat) :
    ratioApplied amount num den = specProrate amount num den := by
  unfold ratioApplied specProrate
  by_cases h : den = 0 <;> simp [h]

theorem agreeRate (gain : Nat) : periodTax gain 1 1 = specRate gain := by
  unfold periodTax ratioApplied statutoryRateNum statutoryRateDen specRate
  simp

theorem agreeCredit (withheld gain num den : Nat) :
    credit withheld gain num den = specCredit withheld gain num den := by
  unfold credit specCredit periodTax
  rw [agreeProrate, agreeProrate]
  unfold statutoryRateNum statutoryRateDen specRate
  rfl

example : specCredit 100 100 1 2 = 45 := by decide
example : specCredit 0 100 4 2 = 0 := by decide

end JapanTaxLaw.ForeignResidentBondCreditTenPercent
