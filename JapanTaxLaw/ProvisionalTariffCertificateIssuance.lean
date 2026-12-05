import JapanTaxLaw.TaxFinance

/-!
# ProvisionalTariffCertificateIssuance — 関税暫定措置法証明書発給省令 第二条第一項

Pinned current-enforced source:
  Law id: 407M50000200018
  Revision: 407M50000200018_20201221_502M60000200083
  Raw snapshot: data/raw/407M50000200018_20201221_502M60000200083.law.json
  SHA-256: ca512c52b79164a9bfb9dd607f37afdf64c66a8afec0878e6049399a2afcca25
  Exact source path:
    LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/
    Paragraph#1/ParagraphSentence/Sentence#1
  Normative unit:
    NORM|3ab526d4718ab399dc3e742e9523bde07939aa331b959f07fbe56cfb940377e1

Verbatim clause:
  「農林水産大臣は、前条の規定による申請を受けた場合において、証明書を
  発給することを適当と認めるときは、当該申請に係る申請書二通のうち一通
  に、証明する旨を記入し、これを証明書として当該申請をした者に交付する
  ものとする。」

Scope: when the minister's caller-established appropriateness decision is true,
the model requires a certification mark on one of the two application copies
and delivery of that marked copy to the applicant. A selected copy is encoded
by Fin 2, which has exactly two values. The minister's discretion and the
appropriateness decision, application eligibility, receipt facts, the refusal
notice in paragraph 2, the 15-day deadline in paragraph 4, and all other
provisions are caller-established or NOT MODELLED. Human legal review pending.
-/

namespace JapanTaxLaw.ProvisionalTariffCertificateIssuance

/-- Record for one selected copy among the application's two copies. -/
structure IssuanceRecord where
  selectedCopy : Fin 2
  certificationWritten : Bool
  markedCopyDelivered : Bool
deriving DecidableEq, Repr

/-- Under art. 2(1), an appropriate application must receive a certificate
    written on one of its two copies and that marked copy must be delivered. -/
def issuanceComplies (appropriate : Bool) (result : Option IssuanceRecord) : Bool :=
  match appropriate, result with
  | false, _ => true
  | true, none => false
  | true, some record => record.certificationWritten && record.markedCopyDelivered

theorem appropriate_case_requires_mark_and_delivery
    (copy : Fin 2) (marked delivered : Bool) :
    issuanceComplies true (some ⟨copy, marked, delivered⟩) = (marked && delivered) := by
  rfl

theorem appropriate_case_without_issuance_fails :
    issuanceComplies true none = false := rfl

theorem appropriateness_outside_scope_does_not_invent_issuance_rule
    (result : Option IssuanceRecord) : issuanceComplies false result = true := by
  cases result with
  | none => rfl
  | some record => cases record with | mk copy marked delivered => rfl

end JapanTaxLaw.ProvisionalTariffCertificateIssuance
