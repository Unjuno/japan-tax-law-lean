import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt2TransitionalMeasuresDelegation — DELEGATION

Pinned source:
  Law id: 325AC0000000073
  Official title: 相続税法
  Law number: 昭和二十五年法律第七十三号
  Law type: Act (法律)
  Raw snapshot: data/raw/325AC0000000073_*.law.json
  sha256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Normative unit id: NORM|0d6c173c63138d9f3902403df6e679ba190473c52b64025e05d5450d2bc2af5a
  Source path: LawBody[83]/SupplProvision/SupplProvision[2]/Article:2/Article#2/Paragraph#7/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、この法律の施行に関し必要な経過措置は、政令で定める。」

Norm kind: DELEGATION — transitional measures necessary for enforcement of the Act are prescribed by cabinet order. The computable slice models the
cabinet-order designation gate. The statutory quote above is byte-verbatim
from the pinned source; English prose here is descriptive only.

Variable contract (meaning / domain / type):
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — the designation gate.
  No numeric amount/unit applies (structural gate). Cabinet-order content and
  legal correctness are NOT MODELLED. Human legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt2TransitionalMeasuresDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.InheritanceTaxArt2TransitionalMeasuresDelegation
