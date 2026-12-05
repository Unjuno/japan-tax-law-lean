import JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3Spec

namespace JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3

example : combinedArea ⟨10, 7, 0, by omega, by omega⟩ = 17 := by decide
example : combinedArea ⟨10, 7, 3, by omega, by omega⟩ = 14 := by decide
example : combinedArea ⟨10, 7, 7, by omega, by omega⟩ = 10 := by decide
example (a : Areas) : combinedArea a = independentCombinedArea a := spec_agrees a

end JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3
