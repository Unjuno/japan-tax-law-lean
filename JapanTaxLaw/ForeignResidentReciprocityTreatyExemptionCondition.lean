import JapanTaxLaw.TaxFinance

/-!
# ForeignResidentReciprocityTreatyExemptionCondition

Pinned source: law `428M60000048005`, revision
`428M60000048005_20260101_506M60000048004`, Article 3(1), table cell 5.
Normative unit `NORM|2c362fdc76cfac6ece5677bdc7ac897e0c1ac58cf8785cd0a3ab21c7cce183bf`.

The fragment records three alternative condition patterns associated with a
treaty exemption: no domestic permanent/fixed establishment; non-attribution
to an establishment; or an amount not exceeding a certain limit. This model
records only whether one of these patterns is present. Treaty interpretation,
the actual establishment/attribution/amount determinations, and tax exemption
eligibility are not decided here. Human legal review remains pending.
-/

namespace JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition

/-- Caller-established truth values for the three patterns in the source cell. -/
structure TreatyExemptionConditionFacts where
  noDomesticEstablishment : Bool
  notAttributableToEstablishment : Bool
  amountWithinTreatyLimit : Bool
  deriving DecidableEq, Repr

/-- Structural presence of any listed alternative, not a legal eligibility test. -/
def recordsListedAlternative (facts : TreatyExemptionConditionFacts) : Bool :=
  facts.noDomesticEstablishment || facts.notAttributableToEstablishment ||
    facts.amountWithinTreatyLimit

theorem no_alternative_not_recorded :
    recordsListedAlternative ⟨false, false, false⟩ = false := by decide

theorem each_alternative_is_recorded :
    recordsListedAlternative ⟨true, false, false⟩ = true ∧
    recordsListedAlternative ⟨false, true, false⟩ = true ∧
    recordsListedAlternative ⟨false, false, true⟩ = true := by decide

end JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition
