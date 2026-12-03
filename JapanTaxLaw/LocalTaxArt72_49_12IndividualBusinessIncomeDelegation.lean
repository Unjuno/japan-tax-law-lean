import JapanTaxLaw.TaxFinance

/-!
# LocalTaxArt72_49_12IndividualBusinessIncomeDelegation — DELEGATION

Pinned source:
  Law id: 325AC0000000226
  Official title: 地方税法
  Law number: 昭和二十五年法律第二百二十六号
  Law type: Act
  Raw snapshot: data/raw/325AC0000000226_20261101_508AC0000000002.law.json
  sha256: 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53
  Normative unit id: NORM|a14924ee5bcab876da76d67ebe858fae269f4c50816c3799260e3014f57e53c3
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:72_49_12/Article#72_49_12/Paragraph#16/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、個人の事業の所得の算定について必要な事項は、政令で定める。」

Norm kind: DELEGATION — matters necessary for calculating individual business income are prescribed by cabinet order. The computable slice models the
cabinet-order designation gate. The statutory quote above is byte-verbatim
from the pinned source; English prose here is descriptive only.

Variable contract (meaning / domain / type):
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — the designation gate.
  No numeric amount/unit applies (structural gate). Cabinet-order content and
  legal correctness are NOT MODELLED. Human legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.LocalTaxArt72_49_12IndividualBusinessIncomeDelegation
