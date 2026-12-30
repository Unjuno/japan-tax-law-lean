import JapanTaxLaw.TaxFinance

/-!
# GasolineReturnNetQuantity — 揮発油税法施行令 art. 11(4)(3), bounded slice

Pinned source: Law `332CO0000000057`, revision
`332CO0000000057_20250401_507CO0000000006`, raw SHA-256
`ff4e72f733da35adde7e9000c9adbe50f1b6cd269cda90c407e7663f92d4802e`.

Pins the document quantity relation in item 3 to items 1 and 2 of the same
paragraph. The caller supplies both quantities; item 2's 1.35% calculation,
the underlying returned/introduced event, refund entitlement, and tax amount
in items 4–5 are outside this slice. For the exact subtraction theorem the
caller must establish that the deducted quantity does not exceed the original.
-/

namespace JapanTaxLaw.GasolineReturnNetQuantity

/-- Remaining quantity recorded in art. 11(4)(3), with caller-supplied values. -/
def netQuantity (originalQuantity deductedQuantity : Nat) : Nat :=
  originalQuantity - deductedQuantity

theorem netQuantity_exact (originalQuantity deductedQuantity : Nat)
    (h : deductedQuantity ≤ originalQuantity) :
    netQuantity originalQuantity deductedQuantity + deductedQuantity = originalQuantity := by
  exact Nat.sub_add_cancel h

example : netQuantity 10000 135 = 9865 := by decide
example : netQuantity 1000 13 = 987 := by decide
example : netQuantity 0 0 = 0 := by decide

end JapanTaxLaw.GasolineReturnNetQuantity
