import JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3

/-!
Independent specification of the art. 8 para. 3 item 1 subitem イ area expression.
This form adds the portion of the tariff-law factory outside the duplicated
region to the provisional-measures factory area. The shared input record makes
the overlap bounds assumptions explicit.
-/
namespace JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3

theorem spec_agrees (a : Areas) :
    combinedArea a = independentCombinedArea a := combinedArea_eq_independent a

end JapanTaxLaw.CustomsFactoryOverlapAreaArt8P3
