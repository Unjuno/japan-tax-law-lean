import JapanTaxLaw.TariffQuotaCertificateIssuance

/-!
# Independent spec — tariff quota certificate issuance, art. 2(3)

Pinned source:
  Law id: 336CO0000000153
  Revision: 336CO0000000153_20260401_508CO0000000085
  Article: 第二条第三項
  Normative unit: NORM|282152f0b92546257eaa9ae7e6c83335308f69bf136379bca3c5f85d9c330388

Independent reading: when an allocation event is performed, both a certificate
must be issued and its allocated quantity must be recorded. The spec uses an
explicit three-case pattern and does not call the implementation definition.
Eligibility, amount determination, certificate validity, and other provisions
are outside scope. Legal review remains pending.
-/

namespace JapanTaxLaw.TariffQuotaCertificateIssuance

def specAllocationProcedureComplies : Bool → Bool → Bool → Bool
  | false, _, _ => true
  | true, false, _ => false
  | true, true, false => false
  | true, true, true => true

theorem allocation_procedure_agrees_with_spec :
    ∀ allocation certificate quantity,
      allocationProcedureComplies allocation certificate quantity =
        specAllocationProcedureComplies allocation certificate quantity := by
  intro allocation certificate quantity
  cases allocation <;> cases certificate <;> cases quantity <;> rfl

end JapanTaxLaw.TariffQuotaCertificateIssuance
