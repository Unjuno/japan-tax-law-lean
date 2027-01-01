/-!
# Independent spec — FY1995BondRepaymentPlanCaption

Pinned normative unit: `NORM|11b384f61140b1ae67fc7d53b04726c88d4ccd9f3c9098be84e48132472acdc4`.
Law `408AC0000000002`, revision `408AC0000000002_19960223_000000000000000`, Article 3.
Raw SHA-256: `3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f`.
This is the ArticleCaption only; it excludes the Article 3 duty sentence.
-/
namespace JapanTaxLaw.FY1995BondRepaymentPlanCaptionSpec

def specIsExactCaption (text : String) : Bool := text == "（償還計画の国会への提出）"

theorem exact_is_caption : specIsExactCaption "（償還計画の国会への提出）" = true := rfl
theorem missing_parentheses_is_not_caption : specIsExactCaption "償還計画の国会への提出" = false := by decide
theorem different_word_is_not_caption : specIsExactCaption "（特例公債の減債）" = false := by decide

end JapanTaxLaw.FY1995BondRepaymentPlanCaptionSpec
