import JapanTaxLaw.TaxFinance

/-!
# NationalTaxFundsLawSupplementaryArt24PreservedActs

Pinned unit `NORM|0247806d0427fe7583aa9fb54e9a8f4e79bee3284b6127b9056a0856fbc3a845`.
Source: Act on Special Accounts for National Tax Revenues, Supplementary Provisions
Article 24(1), revision `329AC0000000036_20240101_431AC0000000003`.
The model captures only the stated transitional applicability trigger: an act by
the legacy-law officer before commencement keeps the cited old law in force for
that act. Actor classification, date comparison, and the old law's substantive
consequences are caller-established or outside this unit.
-/

namespace JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActs

def sourceText : String := "第百十三条の規定による改正前の国税収納金整理資金に関する法律（以下この条において「旧法」という。）第十七条第二号に規定する国税資金支払委託官の施行日前にした行為については、旧法の規定は、なおその効力を有する。"

/-- Facts whose legal classification is supplied by the caller. -/
structure ActFacts where
  isLegacyFundsPaymentEntrustmentOfficer : Bool
  occurredBeforeCommencement : Bool
  deriving DecidableEq, Repr

/-- Article 24(1) preserves old-law effect for the specified officer's prior acts. -/
def oldLawContinuesFor (facts : ActFacts) : Bool :=
  facts.isLegacyFundsPaymentEntrustmentOfficer && facts.occurredBeforeCommencement

theorem old_law_continues_iff (facts : ActFacts) :
    oldLawContinuesFor facts = true ↔
      facts.isLegacyFundsPaymentEntrustmentOfficer = true ∧
        facts.occurredBeforeCommencement = true := by
  cases facts with
  | mk officer beforeCommencement =>
      cases officer <;> cases beforeCommencement <;> simp [oldLawContinuesFor]

end JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActs
