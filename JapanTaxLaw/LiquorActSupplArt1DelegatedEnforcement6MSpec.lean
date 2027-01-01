import JapanTaxLaw.TaxFinance

/-!
# Independent specification: 酒税の保全及び酒類業組合等に関する法律 附則1条1項

Exact source unit: `NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9`.
This specification independently expresses a Cabinet-Order appointment and
an elapsed-month count no greater than six. It does not define the actual
appointed date or calendar-month arithmetic.
-/

namespace JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M

/-- Independent transcription of 六月 as an inclusive cap. -/
def specWindowMonths : Nat := 6

/-- A valid appointment must be made by Cabinet Order and lie within the cap. -/
def specCommencementPermitted (appointedByCabinetOrder : Bool) (elapsedMonths : Nat) : Bool :=
  decide (appointedByCabinetOrder = true ∧ elapsedMonths ≤ specWindowMonths)

theorem implementation_agrees_with_spec (appointedByCabinetOrder : Bool) (elapsedMonths : Nat) :
    commencementPermitted appointedByCabinetOrder elapsedMonths =
      specCommencementPermitted appointedByCabinetOrder elapsedMonths := by
  cases appointedByCabinetOrder <;> simp [commencementPermitted, specCommencementPermitted,
    windowMonths, specWindowMonths]

end JapanTaxLaw.LiquorActSupplArt1DelegatedEnforcement6M
