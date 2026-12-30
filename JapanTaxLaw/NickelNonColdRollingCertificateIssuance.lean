import JapanTaxLaw.TaxFinance

/-! Law 508M60000400060, revision 508M60000400060_20261031_508M60000400078,
Article 2(1), exact unit NORM|bb0c259ec1884d94561f27b2d0cc51d623dbc848101908947e115710586377ae.
The model records the certificate-issuance trigger and required statement only.
Application facts and the Minister's finding are caller-established. -/

namespace JapanTaxLaw.NickelNonColdRollingCertificateIssuance

structure CertificateFacts where
  applicationFiled : Bool
  productNotColdRolledInSpecifiedCountry : Bool
  ministerRecognizesCondition : Bool
  deriving DecidableEq, Repr

def issuanceRequired (facts : CertificateFacts) : Bool :=
  facts.applicationFiled && facts.productNotColdRolledInSpecifiedCountry &&
    facts.ministerRecognizesCondition

/-- If issued under this clause, the certificate states the described fact. -/
def requiredStatementPresent (facts : CertificateFacts) : Bool := issuanceRequired facts

theorem all_conditions_trigger : issuanceRequired ⟨true, true, true⟩ = true := by decide
theorem missing_application_blocks : issuanceRequired ⟨false, true, true⟩ = false := by decide
theorem missing_production_fact_blocks : issuanceRequired ⟨true, false, true⟩ = false := by decide
theorem missing_minister_finding_blocks : issuanceRequired ⟨true, true, false⟩ = false := by decide

end JapanTaxLaw.NickelNonColdRollingCertificateIssuance
