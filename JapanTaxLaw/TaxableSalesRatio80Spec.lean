import JapanTaxLaw.TaxableSalesRatio80

/-! Independent spec: reduce 80/100 to lowest terms 4/5. -/
namespace JapanTaxLaw.TaxableSalesRatio80

@[reducible] def specAtLeast80Percent (taxable total : Nat) : Prop :=
  4 * total <= 5 * taxable

theorem agreeAtLeast80Percent (taxable total : Nat) :
    specAtLeast80Percent taxable total ↔ atLeast80Percent taxable total := by
  unfold specAtLeast80Percent atLeast80Percent
  constructor
  · intro h
    have h' : 20 * (4 * total) <= 20 * (5 * taxable) := Nat.mul_le_mul_left 20 h
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'
  · intro h
    have h' : 20 * (4 * total) <= 20 * (5 * taxable) := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
    exact Nat.le_of_mul_le_mul_left h' (by decide : 0 < 20)

end JapanTaxLaw.TaxableSalesRatio80
