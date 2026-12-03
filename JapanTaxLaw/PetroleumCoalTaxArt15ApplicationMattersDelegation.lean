import JapanTaxLaw.TaxFinance

/-!
# PetroleumCoalTaxArt15ApplicationMattersDelegation — DELEGATION

Pinned source:
  Law id: 353AC0000000025
  Official title: 石油石炭税法
  Law number: 昭和五十三年法律第二十五号
  Law type: Act
  Raw snapshot: data/raw/353AC0000000025_20260525_506AC0000000052.law.json
  sha256: b72f9fc1fde5b54cdb4862074330e7f2be99858780717f589e4932d1d115b625
  Normative unit id: NORM|5e1828b817bf67bb86d972f9acab0db3359cbacee12da918d33e119b6084be28
  Source path: LawBody[2]/MainProvision/MainProvision[3]/Article:15/Article#15/Paragraph#6/ParagraphSentence/Sentence#1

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

namespace JapanTaxLaw.PetroleumCoalTaxArt15ApplicationMattersDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A cabinet-designated matter is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated matter is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.PetroleumCoalTaxArt15ApplicationMattersDelegation
