import JapanTaxLaw.CustomsDutyTaxBaseSpec

namespace JapanTaxLaw.CustomsDutyTaxBase

def sampleInput : TaxBaseInput := ⟨12500, 7⟩

example : baseValue .importedGoodsPrice sampleInput = 12500 := by decide
example : baseValue .importedGoodsQuantity sampleInput = 7 := by decide
example (input : TaxBaseInput) :
    baseValue .importedGoodsPrice input = input.priceYen := priceBasis_returns_price input
example (input : TaxBaseInput) :
    baseValue .importedGoodsQuantity input = input.quantityUnits := quantityBasis_returns_quantity input
example (kind : TaxBaseKind) (input : TaxBaseInput) :
    baseValue kind input = specBaseValue kind input := implementation_matches_spec kind input

end JapanTaxLaw.CustomsDutyTaxBase
