import JapanTaxLaw.ProvisionalTariffCertificateIssuance

/-!
# Independent spec — provisional tariff certificate issuance, art. 2(1)

Normative unit: `NORM|3ab526d4718ab399dc3e742e9523bde07939aa331b959f07fbe56cfb940377e1`.

Pinned source: law 407M50000200018, revision
407M50000200018_20201221_502M60000200083, exact unit
NORM|3ab526d4718ab399dc3e742e9523bde07939aa331b959f07fbe56cfb940377e1.

Independent reading: where the minister determines that issuance is appropriate,
one of the two submitted copies is marked as certified and delivered to the
applicant. Appropriateness, eligibility, refusal notice, and timing are outside
this paragraph's model. Legal review remains pending.
-/

namespace JapanTaxLaw.ProvisionalTariffCertificateIssuance

def specIssuanceComplies (appropriate : Bool) (result : Option IssuanceRecord) : Bool :=
  match appropriate, result with
  | false, _ => true
  | true, none => false
  | true, some record => record.certificationWritten && record.markedCopyDelivered

theorem issuance_agrees_with_independent_spec :
    ∀ appropriate result,
      issuanceComplies appropriate result = specIssuanceComplies appropriate result := by
  intro appropriate result
  cases appropriate <;> cases result <;> rfl

end JapanTaxLaw.ProvisionalTariffCertificateIssuance
