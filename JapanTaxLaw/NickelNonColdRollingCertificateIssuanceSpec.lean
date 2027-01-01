import JapanTaxLaw.NickelNonColdRollingCertificateIssuance

namespace JapanTaxLaw.NickelNonColdRollingCertificateIssuance

def specIssuanceRequired (facts : CertificateFacts) : Prop :=
  facts.applicationFiled = true ∧
  facts.productNotColdRolledInSpecifiedCountry = true ∧
  facts.ministerRecognizesCondition = true

theorem agreesWithSpec (facts : CertificateFacts) :
    issuanceRequired facts = true ↔ specIssuanceRequired facts := by
  cases facts with
  | mk a b c => cases a <;> cases b <;> cases c <;>
      simp [issuanceRequired, specIssuanceRequired]

end JapanTaxLaw.NickelNonColdRollingCertificateIssuance
