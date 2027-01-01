import JapanTaxLaw.FY1995BondRepaymentPlanCaption
import JapanTaxLaw.FY1995BondRepaymentPlanCaptionSpec

namespace JapanTaxLaw.FY1995BondRepaymentPlanCaptionTests
open JapanTaxLaw.FY1995BondRepaymentPlanCaption
open JapanTaxLaw.FY1995BondRepaymentPlanCaptionSpec

example : classify sourceText = true := exact_caption_classifies
example : isRepaymentPlanCaption .repaymentPlanSubmissionToDiet = true := rfl
example : classify "償還計画の国会への提出" = false := missing_parentheses_rejected
example : classify "（特例公債の減債）" = false := different_heading_rejected
example : specIsExactCaption "（償還計画の国会への提出）" = true := exact_is_caption
example : specIsExactCaption "償還計画の国会への提出" = false := missing_parentheses_is_not_caption
example : specIsExactCaption "（特例公債の減債）" = false := different_word_is_not_caption

theorem implementation_spec_correspondence (text : String) :
    classify text = specIsExactCaption text := by rfl

end JapanTaxLaw.FY1995BondRepaymentPlanCaptionTests
