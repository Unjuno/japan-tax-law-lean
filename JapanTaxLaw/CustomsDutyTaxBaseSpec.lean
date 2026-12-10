import JapanTaxLaw.CustomsDutyTaxBase

/-! Independent restatement of the two bases named in Article 3(1). -/

namespace JapanTaxLaw.CustomsDutyTaxBase

def specBaseValue (kind : TaxBaseKind) (input : TaxBaseInput) : Nat :=
  match kind with
  | .importedGoodsPrice => input.priceYen
  | .importedGoodsQuantity => input.quantityUnits

theorem implementation_matches_spec (kind : TaxBaseKind) (input : TaxBaseInput) :
    baseValue kind input = specBaseValue kind input := by
  cases kind <;> rfl

end JapanTaxLaw.CustomsDutyTaxBase
