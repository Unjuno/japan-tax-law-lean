import JapanTaxLaw.TariffQuotaCertificateIssuanceSpec

/-!
# Regression tests — TariffQuotaCertificateIssuance

Pinned to current-enforced law 336CO0000000153, revision
336CO0000000153_20260401_508CO0000000085, art. 2(3), exact unit
NORM|282152f0b92546257eaa9ae7e6c83335308f69bf136379bca3c5f85d9c330388.
Legal review remains pending.
-/

namespace JapanTaxLaw.TariffQuotaCertificateIssuance

example : allocationProcedureComplies false false false = true := by decide
example : allocationProcedureComplies true false false = false := by decide
example : allocationProcedureComplies true true false = false := by decide
example : allocationProcedureComplies true false true = false := by decide
example : allocationProcedureComplies true true true = true := by decide
example (allocation certificate quantity) :
    allocationProcedureComplies allocation certificate quantity =
      specAllocationProcedureComplies allocation certificate quantity :=
  allocation_procedure_agrees_with_spec allocation certificate quantity

end JapanTaxLaw.TariffQuotaCertificateIssuance
