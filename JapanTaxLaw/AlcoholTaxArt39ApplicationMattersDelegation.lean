import JapanTaxLaw.TaxFinance

/-!
# AlcoholTaxArt39ApplicationMattersDelegation — DELEGATION

Pinned source:
  Law id: 328AC0000000006
  Official title: 酒税法
  Law number: 昭和二十八年法律第六号
  Law type: Act
  Raw snapshot: data/raw/328AC0000000006_20260525_506AC0000000052.law.json
  sha256: 01d87149a80f64fa70d8b6eafffead6341982d902c4d206630cbc3f91c781e70
  Normative unit id: NORM|8718b2bc27041c33f79a01974df07f9329b88f2cf668a3651be809214c4d6be1
  Source path: LawBody[62]/SupplProvision/SupplProvision[8]/Article:39/Article#39/Paragraph#26/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、これらの規定の適用に関し必要な事項は、政令で定める。」

Norm kind: DELEGATION — matters necessary for applying these provisions are prescribed by cabinet order. Computable slice: the cabinet-order designation
gate. Quote above is byte-verbatim from pinned source; English is descriptive only.

Variable contract:
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — designation gate. No numeric amount/unit applies.
  Cabinet-order content and legal correctness are NOT MODELLED. Legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation
