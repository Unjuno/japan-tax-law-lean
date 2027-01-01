import JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M
import JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6MSpec

namespace JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M

theorem implementation_agrees_with_spec (appointedByCabinetOrder : Bool) (elapsedMonths : Nat) :
    commencementPermitted appointedByCabinetOrder elapsedMonths =
      specCommencementPermitted appointedByCabinetOrder elapsedMonths := by
  cases appointedByCabinetOrder <;> simp [commencementPermitted, specCommencementPermitted,
    windowMonths, specWindowMonths] <;> rfl

example : commencementPermitted true 0 = true := by decide
example : commencementPermitted true 1 = true := by decide
example : commencementPermitted true 5 = true := by decide
example : commencementPermitted true 6 = true := by decide
example : commencementPermitted true 7 = false := by decide
example : commencementPermitted false 5 = false := by decide

example : specCommencementPermitted true 6 = true := by decide
example : specCommencementPermitted true 7 = false := by decide
example : specCommencementPermitted false 0 = false := by decide

example (appointedByCabinetOrder : Bool) (elapsedMonths : Nat) :
    commencementPermitted appointedByCabinetOrder elapsedMonths =
      specCommencementPermitted appointedByCabinetOrder elapsedMonths :=
  implementation_agrees_with_spec appointedByCabinetOrder elapsedMonths

end JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M
