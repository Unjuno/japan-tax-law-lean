import JapanTaxLaw.TaxFinance

/-!
# FifthWheelGrossWeight — 自動車重量税法施行令 art.5(1)

Pinned source: law 346CO0000000275, revision
346CO0000000275_20230101_504CO0000000195, Article 5(1).

The exact raw clause reads `当該引自動車にあつてはその自動車検査証に記録される
車両総重量から第五輪荷重を控除し引重量を加えた重量とし`. This model
preserves the signed subtraction and adds that weight; it does not invent a
zero floor for an inconsistent input tuple.

The parenthetical vehicle/document conditions, the definition of the towing
weight, and the separate towed-vehicle rule are outside this arithmetic slice.
-/
namespace JapanTaxLaw.FifthWheelGrossWeight

/-- Recorded gross weight minus fifth-wheel load, then plus towing weight (kg). -/
def grossWeight (recorded fifthWheel towing : Nat) : Int :=
  Int.ofNat recorded - Int.ofNat fifthWheel + Int.ofNat towing

theorem nonnegative_of_fifthWheel_le_recorded
    (recorded fifthWheel towing : Nat) (h : fifthWheel ≤ recorded) :
    0 ≤ grossWeight recorded fifthWheel towing := by
  have hi : (Int.ofNat fifthWheel) ≤ Int.ofNat recorded := Int.ofNat_le.mpr h
  have ht : 0 ≤ Int.ofNat towing := Int.natCast_nonneg towing
  unfold grossWeight
  omega

theorem whenFifthWheelEqualsRecorded (recorded towing : Nat) :
    grossWeight recorded recorded towing = Int.ofNat towing := by
  simp [grossWeight]

theorem monotoneInTowing (recorded fifthWheel towing towing' : Nat) :
    towing ≤ towing' →
      grossWeight recorded fifthWheel towing ≤ grossWeight recorded fifthWheel towing' := by
  intro h
  have hi : (Int.ofNat towing) ≤ Int.ofNat towing' := Int.ofNat_le.mpr h
  unfold grossWeight
  omega

theorem monotoneInRecorded (recorded recorded' fifthWheel towing : Nat) :
    recorded ≤ recorded' →
      grossWeight recorded fifthWheel towing ≤ grossWeight recorded' fifthWheel towing := by
  intro h
  have hi : (Int.ofNat recorded) ≤ Int.ofNat recorded' := Int.ofNat_le.mpr h
  unfold grossWeight
  omega

end JapanTaxLaw.FifthWheelGrossWeight
