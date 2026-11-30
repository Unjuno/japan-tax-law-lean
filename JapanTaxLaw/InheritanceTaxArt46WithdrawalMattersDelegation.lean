import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt46WithdrawalMattersDelegation — DELEGATION

Pinned source:
  Law id: 325AC0000000073
  Official title: 相続税法
  Law number: 昭和二十五年法律第七十三号
  Law type: Act (法律)
  Raw snapshot: data/raw/325AC0000000073_*.law.json
  sha256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Normative unit id: NORM|901248df4238b682796d4e2f5a35803e753a34cd1425413b74dde1f384f134bd
  Source path: LawBody[3]/MainProvision/MainProvision[5]/Article:46/Article#46/Paragraph#12/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、物納の撤回に関する手続に関し必要な事項は、政令で定める。」

Norm kind: DELEGATION — matters necessary concerning withdrawal of goods are prescribed by cabinet order. The computable slice models the
cabinet-order designation gate. The statutory quote above is byte-verbatim
from the pinned source; English prose here is descriptive only.

Variable contract (meaning / domain / type):
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — the designation gate.
  No numeric amount/unit applies (structural gate). Cabinet-order content and
  legal correctness are NOT MODELLED. Human legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt46WithdrawalMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.InheritanceTaxArt46WithdrawalMattersDelegation
