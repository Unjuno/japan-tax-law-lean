import JapanTaxLaw.FixedAssetEvalSupplementaryCaption
import JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

namespace JapanTaxLaw.FixedAssetEvalSupplementaryCaptionTests
open JapanTaxLaw.FixedAssetEvalSupplementaryCaption
open JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

example : classify sourceText = true := exact_caption_classifies
example : isEnforcementCaption .enforcementDate = true := rfl
example : classify "施行期日" = false := near_miss_without_parentheses
example : classify "（施行日）" = false := near_miss_other_heading
example : specIsExactCaption "（施行期日）" = true := exact_is_caption
example : specIsExactCaption "施行期日" = false := missing_parentheses_is_not_caption
example : specIsExactCaption "（施行日）" = false := different_word_is_not_caption

theorem implementation_spec_correspondence (text : String) :
    classify text = specIsExactCaption text := by
  rfl

end JapanTaxLaw.FixedAssetEvalSupplementaryCaptionTests
