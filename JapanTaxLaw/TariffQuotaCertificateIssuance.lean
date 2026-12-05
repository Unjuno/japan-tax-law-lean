import JapanTaxLaw.TaxFinance

/-!
# TariffQuotaCertificateIssuance — 関税割当制度に関する政令 第二条第三項

Pinned current-enforced source:
  Law id: 336CO0000000153 (関税割当制度に関する政令)
  Revision: 336CO0000000153_20260401_508CO0000000085
  Raw snapshot: data/raw/336CO0000000153_20260401_508CO0000000085.law.json
  SHA-256: 81bef06a836f14b4e6f076be5de85026b4131c88fd2277eea91e310676edf27e
  Exact source path:
    LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/
    Paragraph#3/ParagraphSentence/Sentence#1
  Normative unit: NORM|282152f0b92546257eaa9ae7e6c83335308f69bf136379bca3c5f85d9c330388

Verbatim clause:
  「前項の割当ては、割当数量を記載した関税割当証明書（以下「証明書」
  という。）を発給して行うものとする。」

Scope: for an allocation being made under the preceding paragraph, this
module checks that the process issues a certificate and records the allocated
quantity on it. Whether a party qualifies for allocation, the amount allotted,
certificate validity, application and issuance facts, and all other provisions
are caller-established or NOT MODELLED. Human legal review remains pending.
-/

namespace JapanTaxLaw.TariffQuotaCertificateIssuance

/-- A performed allocation follows art. 2(3)'s certificate and recorded-quantity
    procedure. No allocation event imposes no procedure check in this slice. -/
def allocationProcedureComplies
    (allocationMade certificateIssued quotaQuantityRecorded : Bool) : Bool :=
  !allocationMade || (certificateIssued && quotaQuantityRecorded)

theorem allocation_requires_certificate_and_quantity
    (certificateIssued quotaQuantityRecorded : Bool) :
    allocationProcedureComplies true certificateIssued quotaQuantityRecorded =
      (certificateIssued && quotaQuantityRecorded) := by
  rfl

theorem no_allocation_is_vacuous
    (certificateIssued quotaQuantityRecorded : Bool) :
    allocationProcedureComplies false certificateIssued quotaQuantityRecorded = true := by
  rfl

end JapanTaxLaw.TariffQuotaCertificateIssuance
