import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt32AnalogousCauseDelegation — DELEGATION

Pinned source:
  Law id: 325AC0000000073
  Official title: 相続税法
  Law number: 昭和二十五年法律第七十三号
  Law type: Act (法律)
  Raw snapshot: data/raw/325AC0000000073_*.law.json
  sha256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Normative unit id: NORM|883148d90edf3fe071e3dc5012205b766888c9525a0ee25cf72b0cbda54a533b
  Source path: LawBody[3]/MainProvision/MainProvision[3]/Article:32/Article#32/Paragraph#1/Item#9/Subitem1#3/Subitem1Sentence/Sentence#1

原文逐語（pinned, 一字一句改変なし）:
  「イ及びロに類する事由として政令で定める事由」

Norm kind: DELEGATION — causes analogous to items イ and ロ are those
designated by cabinet order. The computable slice models the designation gate.
The statutory quote above is byte-verbatim from the pinned source; English
prose here is descriptive only.

Variable contract (meaning / domain / type):
  cabinetDesignated : Bool — caller-established cabinet-order designation as
    an analogous cause.
  inScope : Bool -> Bool — the designation gate.
  No numeric amount/unit applies (structural gate). Cabinet-order content, the
  content of items イ/ロ, and legal correctness are NOT MODELLED. Human legal
  review pending.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation

/-- The cabinet-order designation gate. -/
def inScope (cabinetDesignated : Bool) : Bool :=
  cabinetDesignated

/-- A designated analogous cause is in scope. -/
theorem designated_in_scope : inScope true = true := rfl

/-- An undesignated cause is out of scope. -/
theorem undesignated_out_of_scope : inScope false = false := rfl

end JapanTaxLaw.InheritanceTaxArt32AnalogousCauseDelegation
