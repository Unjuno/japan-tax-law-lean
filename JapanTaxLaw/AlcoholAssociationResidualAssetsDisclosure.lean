import JapanTaxLaw.TaxFinance

/-!
# AlcoholAssociationResidualAssetsDisclosure

Exact source unit: 酒税の保全及び酒類業組合等に関する法律施行規則
Article 10-3(1)(三), normative id
`NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833`.

This models the disclosure shape: residual property is always reported; when a
tax payment exists, also report that tax amount and the property amount after
deducting it. The signed post-tax subtraction preserves a negative arithmetic
result rather than assuming a statutory floor. The caller supplies the
pre-deduction residual property and whether/how much tax was paid.
-/

namespace JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure

structure Disclosure where
  residualProperty : Nat
  paidTaxAmount : Option Nat
  postTaxProperty : Option Int
  deriving DecidableEq, Repr

/-- Build the reported fields. A post-tax amount exists only when a tax was paid. -/
def disclose (residualProperty : Nat) (paidTax : Option Nat) : Disclosure :=
  { residualProperty := residualProperty
    paidTaxAmount := paidTax
    postTaxProperty := paidTax.map (fun tax => (residualProperty : Int) - (tax : Int)) }

theorem post_tax_subtraction (residualProperty paidTax : Nat) :
    (disclose residualProperty (some paidTax)).postTaxProperty =
      some ((residualProperty : Int) - (paidTax : Int)) := by rfl

end JapanTaxLaw.AlcoholAssociationResidualAssetsDisclosure
