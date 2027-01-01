import JapanTaxLaw.FifthWheelGrossWeightSpec

/-! Kernel-decided boundaries, including a signed counterexample to the old
implicit natural-number zero floor for inconsistent inputs. -/
namespace JapanTaxLaw.FifthWheelGrossWeight

example : grossWeight 10000 3000 2000 = 9000 := by decide
example : grossWeight 10000 10000 2000 = 2000 := by decide
example : grossWeight 10000 12000 1000 = -1000 := by decide
example : grossWeight 0 0 0 = 0 := by decide
example : specGrossWeight 10000 3000 2000 = 9000 := by decide
example : specGrossWeight 10000 12000 1000 = -1000 := by decide
example : specGrossWeight 10000 3000 2000 = grossWeight 10000 3000 2000 :=
  agreeGrossWeight 10000 3000 2000
example : specGrossWeight 10000 12000 1000 = grossWeight 10000 12000 1000 :=
  agreeGrossWeight 10000 12000 1000
example : 0 ≤ grossWeight 10000 3000 2000 :=
  nonnegative_of_fifthWheel_le_recorded 10000 3000 2000 (by decide)
example : grossWeight 10000 10000 2000 = 2000 :=
  whenFifthWheelEqualsRecorded 10000 2000
example : grossWeight 10000 3000 2000 ≤ grossWeight 10000 3000 3000 :=
  monotoneInTowing 10000 3000 2000 3000 (by decide)
example : grossWeight 10000 3000 2000 ≤ grossWeight 11000 3000 2000 :=
  monotoneInRecorded 10000 11000 3000 2000 (by decide)

end JapanTaxLaw.FifthWheelGrossWeight
