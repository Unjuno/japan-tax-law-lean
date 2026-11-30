import JapanTaxLaw.AuctionDepositFloor10

/-! Independent spec: express the same 10% floor as `10 * estimate <= 100 * deposit`.
The universal bridge uses elementary multiplication cancellation. -/
namespace JapanTaxLaw.AuctionDepositFloor10

@[reducible] def specAtLeastTenPercent (estimate deposit : Nat) : Prop :=
  10 * estimate <= 100 * deposit

theorem agreeAtLeastTenPercent (estimate deposit : Nat) :
    specAtLeastTenPercent estimate deposit ↔ atLeastTenPercent estimate deposit := by
  unfold specAtLeastTenPercent atLeastTenPercent
  constructor
  · intro h
    have h' : 10 * estimate <= 10 * (10 * deposit) := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
    exact Nat.le_of_mul_le_mul_left h' (by decide : 0 < 10)
  · intro h
    have h' : estimate * 10 <= (10 * deposit) * 10 := Nat.mul_le_mul_right 10 h
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'

end JapanTaxLaw.AuctionDepositFloor10
