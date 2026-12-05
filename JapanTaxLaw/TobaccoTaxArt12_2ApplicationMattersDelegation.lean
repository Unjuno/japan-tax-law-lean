import JapanTaxLaw.TaxFinance

/-!
# TobaccoTaxArt12_2ApplicationMattersDelegation — DELEGATION

Pinned source:
  Law id: 359AC0000000072
  Official title: たばこ税法
  Law number: 昭和五十九年法律第七十二号
  Law type: Act
  Raw snapshot: data/raw/359AC0000000072_20260525_506AC0000000052.law.json
  sha256: 6079422da9d83bb97d68e5fd824b92563d7a0e183cabdf88fc0d9e0cd241e2cd
  Normative unit id: NORM|3e8efbf14aba17f155a6c0df08f72bfd03e566a2a7ce3bc9ca1c79c2d988a1a0
  Source path: LawBody[2]/MainProvision/MainProvision[2]/Article:12_2/Article#12_2/Paragraph#6/ParagraphSentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「前各項に定めるもののほか、第一項又は第二項の規定の適用に関し必要な事項は、政令で定める。」

Norm kind: DELEGATION — matters necessary for applying paragraphs 1-2 are prescribed by cabinet order. Computable slice: the cabinet-order designation
gate. Quote above is byte-verbatim from pinned source; English is descriptive only.

Variable contract:
  cabinetDesignated : Bool — caller-established cabinet-order prescription.
  inScope : Bool -> Bool — designation gate. No numeric amount/unit applies.
  Cabinet-order content and legal correctness are NOT MODELLED. Legal review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.TobaccoTaxArt12_2ApplicationMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.TobaccoTaxArt12_2ApplicationMattersDelegation
