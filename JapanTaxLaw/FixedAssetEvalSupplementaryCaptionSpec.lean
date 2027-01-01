/-!
# Independent specification for the exact supplementary Article 1 caption.

Law id: `328M50000002091`; revision
`328M50000002091_20240425_506M60000008045`; supplementary provision Article 1.
Normative unit: `NORM|14210336e28b1434c0c5addbaca9f0a4d9735342fe10be09011167f8b00cdcfe`.

The spec is a proposition over raw strings and does not import implementation.
-/
namespace JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec

def specIsExactCaption (text : String) : Bool := text == "（施行期日）"

theorem exact_is_caption : specIsExactCaption "（施行期日）" = true := rfl

theorem missing_parentheses_is_not_caption : specIsExactCaption "施行期日" = false := by
  decide

theorem different_word_is_not_caption : specIsExactCaption "（施行日）" = false := by
  decide

end JapanTaxLaw.FixedAssetEvalSupplementaryCaptionSpec
