import JapanTaxLaw.CustomsJointDocumentDemand
import JapanTaxLaw.CustomsJointDocumentDemandSpec

/-
Boundary tests for the p1-p3 document demands (429CO0000000324 art.3).
Every `example` below is decided by the kernel (`by decide` or `rfl`).
LEGAL_REVIEW_PENDING. No sorry, admit, axiom or Classical.choice.
-/

namespace JapanTaxLaw.CustomsJointDocumentDemand

-- demand counts per origin class
example : demandCount .korea = 5 := by decide
example : demandCount .china = 3 := by decide
example : demandCount .other = 1 := by decide

-- truncation boundaries: zero cap, cap 1, saturation at 12
example : cappedCount .korea 0 = 0 := by decide
example : cappedCount .korea 1 = 1 := by decide
example : cappedCount .korea 12 = 5 := by decide

-- may/must distinction
example : (Doc.rateDocs, Mode.must) ∈ demands .korea := by decide
example : (demands .china).all (fun p => p.2 == Mode.may) = true := by decide
example : decide ((Doc.rateDocs, Mode.must) ∈ demands .korea) = true := by decide

-- agreement with the independent spec
example : demandCount .korea = specDemandCount .korea := agreeDemandCount .korea
example : demandCount .china = specDemandCount .china := agreeDemandCount .china
example : cappedCount .china 2 = specCappedCount .china 2 := agreeCappedCount .china 2
example : cappedCount .korea 12 = specCappedCount .korea 12 := agreeCappedCount .korea 12

end JapanTaxLaw.CustomsJointDocumentDemand
