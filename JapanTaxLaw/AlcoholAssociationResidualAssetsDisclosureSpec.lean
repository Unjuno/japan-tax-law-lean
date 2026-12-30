import JapanTaxLaw.TaxFinance

/-!
# Independent specification for 酒税保全法施行規則10条の3第1項3号

Exact normative id:
`NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833`.
The item always reports residual property. If tax has been paid, it also reports
the paid tax and the remaining property after subtraction. This spec expresses
the conditional report as separate fields, independently of the implementation.
-/

namespace JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure

structure SpecDisclosure where
  specResidual : Nat
  specTaxPaid : Option Nat
  specAfterTax : Option Int
  deriving DecidableEq, Repr

def specDisclose (residual : Nat) (paid : Option Nat) : SpecDisclosure :=
  { specResidual := residual
    specTaxPaid := paid
    specAfterTax := paid.map (fun tax => (residual : Int) - (tax : Int)) }

end JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure
