import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation — DELEGATION

Pinned source:
  Law id: 325AC0000000073
  Official title: 相続税法
  Law number: 昭和二十五年法律第七十三号
  Law type: Act (法律)
  Raw snapshot: data/raw/325AC0000000073_*.law.json
  sha256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Normative unit id: NORM|c4f87f3069e0b3986f99376c992c3024ff63ce9bba02177b41dd4671b8b17fdc
  Source path: LawBody[3]/MainProvision/MainProvision[5]/Article:48_2/Article#48_2/Paragraph#7/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、特定物納に関し必要な事項は、政令で定める。」

Norm kind: DELEGATION — matters necessary concerning specified goods are prescribed by cabinet order. The computable slice models the
cabinet-order designation gate. The statutory quote above is byte-verbatim
from the pinned source; English prose here is descriptive only.

Variable contract (meaning / domain / type):
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — the designation gate.
  No numeric amount/unit applies (structural gate). Cabinet-order content and
  legal correctness are NOT MODELLED. Human legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation
