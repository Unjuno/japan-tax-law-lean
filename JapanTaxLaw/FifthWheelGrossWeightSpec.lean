import JapanTaxLaw.FifthWheelGrossWeight

/-! Independent spec: add the towing weight before subtracting the fifth-wheel
load. Signed arithmetic keeps the source subtraction exact for every input. -/
namespace JapanTaxLaw.FifthWheelGrossWeight

def specGrossWeight (recorded fifthWheel towing : Nat) : Int :=
  Int.ofNat recorded + Int.ofNat towing - Int.ofNat fifthWheel

theorem agreeGrossWeight (recorded fifthWheel towing : Nat) :
    specGrossWeight recorded fifthWheel towing =
      grossWeight recorded fifthWheel towing := by
  unfold specGrossWeight grossWeight
  omega

end JapanTaxLaw.FifthWheelGrossWeight
