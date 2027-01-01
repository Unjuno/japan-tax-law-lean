/-!
# Independent specification for the exact supplementary Article 1 caption.

The spec is a proposition over raw strings and does not import implementation.
-/
namespace JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

def isExactCaption (text : String) : Prop := text = "（施行期日）"

theorem exact_is_caption : isExactCaption "（施行期日）" := rfl

theorem missing_parentheses_is_not_caption : ¬ isExactCaption "施行期日" := by
  simp [isExactCaption]

theorem different_word_is_not_caption : ¬ isExactCaption "（施行日）" := by
  simp [isExactCaption]

end JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec
