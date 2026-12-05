import JapanTaxLaw.TaxFinance

/-!
# GasolineTaxArt14_2ApplicationMattersDelegation — DELEGATION

Pinned source:
  Law id: 332AC0000000055
  Official title: 揮発油税法
  Law number: 昭和三十二年法律第五十五号
  Law type: Act
  Raw snapshot: data/raw/332AC0000000055_20260525_506AC0000000052.law.json
  sha256: e5e7d4286963a6424652cc86c75341a6c64d972e4e3e7ef22670ddcf2801de9a
  Normative unit id: NORM|0e632ffa3264f370461651a946b170d4b5671e28d0ea18f20b50688520d7d916
  Source path: LawBody[3]/MainProvision/MainProvision[3]/Article:14_2/Article#14_2/Paragraph#6/ParagraphSentence/Sentence#1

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

namespace JapanTaxLaw.GasolineTaxArt14_2ApplicationMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.GasolineTaxArt14_2ApplicationMattersDelegation
