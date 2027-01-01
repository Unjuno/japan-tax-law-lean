import JapanTaxLaw.FixedAssetEvalSupplementaryCaption
import JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

namespace JapanTaxLaw.FixedAssetEvalSupplementaryCaptionTests
open JapanTaxLaw.FixedAssetEvalSupplementaryCaption
open JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

example : classify sourceText = some Caption.enforcementDate := exact_caption_classifies
example : classify "施行期日" = none := near_miss_without_parentheses
example : classify "（施行日）" = none := near_miss_other_heading
example : isExactCaption "（施行期日）" := exact_is_caption
example : ¬ isExactCaption "施行期日" := missing_parentheses_is_not_caption
example : ¬ isExactCaption "（施行日）" := different_word_is_not_caption

theorem implementation_spec_correspondence (text : String) :
    (classify text = some Caption.enforcementDate) ↔ isExactCaption text := by
  by_cases h : text = "（施行期日）" <;>
    simp [classify, sourceText, isExactCaption, h]

end JapanTaxLaw.FixedAssetEvalSupplementaryCaptionTests
