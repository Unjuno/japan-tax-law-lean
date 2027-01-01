import JapanTaxLaw.GasolineReturnNetQuantity

/-!
Independent restatement of the exact item 1 minus item 2 relation in
Automobile Gasoline Tax Enforcement Order art. 11(4)(3). Both inputs are
external document quantities. This spec does not validate the 1.35% row.
-/

namespace JapanTaxLaw.GasolineReturnNetQuantity

def specNetQuantity (quantityInItemOne quantityInItemTwo : Nat) : Nat :=
  quantityInItemOne - quantityInItemTwo

theorem implementation_agrees_with_spec (q1 q2 : Nat) :
    netQuantity q1 q2 = specNetQuantity q1 q2 := rfl

example : specNetQuantity 10000 135 = 9865 := by decide
example : specNetQuantity 1000 13 = 987 := by decide

end JapanTaxLaw.GasolineReturnNetQuantity
