import JapanTaxLaw.TaxFinance

/-!
# NationalTaxAppealsBranchDeputyAppointmentDelegation — DELEGATION

Pinned source:
  Law id: 345CO0000000050
  Official title: 国税不服審判所組織令
  Revision: 345CO0000000050_20010106_412CO0000000307
  Enforcement date: 2001-01-06
  Raw snapshot: data/raw/345CO0000000050_20010106_412CO0000000307.law.json
  raw SHA-256: 1084c2d40d7dd4535dfdd548819a261dfcf33d50952ab927b2b5db95345cc6da
  Normative unit id: NORM|35a13101d938c5a9c05255d24d04e44109960098179da222845b9be835da34e7
  Source path: LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/ParagraphSentence/Sentence

原文逐語（pinned, 一字一句改変なし）:
  「国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。」

Norm kind: DELEGATION. For branches designated by Ministry of Finance ordinance,
one deputy national tax judge (次席国税審判官) is appointed, filled with a
national tax judge (国税審判官). Caller-established `ordinanceDesignated`.
Not modelled: which branches are designated, ordinance contents, national tax
judge eligibility facts, legal correctness. Human legal review pending.
No `sorry`, `admit`, `axiom`, `Classical.choice`, `propext`, or `Quot.sound`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation

/-- True exactly for a branch designated by 財務省令 in scope. -/
def appointedForDesignatedBranch (ordinanceDesignated : Bool) (deputyCount : Nat) (filledWithNationalTaxJudge : Bool) : Bool :=
  ordinanceDesignated && deputyCount == 1 && filledWithNationalTaxJudge

/-- A designated branch appoints exactly one deputy filled with a national tax judge. -/
theorem designated_one_national_tax_judge :
    appointedForDesignatedBranch true 1 true = true := rfl

/-- Without ordinance designation, no appointment is asserted. -/
theorem no_ordinance_designation :
    appointedForDesignatedBranch false 1 true = false := rfl

/-- Zero deputies does not satisfy 各一人. -/
theorem zero_deputies :
    appointedForDesignatedBranch true 0 true = false := rfl

/-- Two deputies does not satisfy 各一人. -/
theorem two_deputies :
    appointedForDesignatedBranch true 2 true = false := rfl

/-- The filling person must be a national tax judge. -/
theorem not_filled_with_national_tax_judge :
    appointedForDesignatedBranch true 1 false = false := rfl

end JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegation
