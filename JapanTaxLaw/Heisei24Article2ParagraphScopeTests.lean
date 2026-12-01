import JapanTaxLaw.Heisei24Article2ParagraphScopeSpec

namespace JapanTaxLaw.Heisei24Article2ParagraphScope
example : enforYear = 24 := rfl
example : inScope 2 2 = true := by decide
example : inScope 2 3 = true := by decide
example : inScope 2 1 = false := by decide
example : inScope 2 4 = false := by decide
example : inScope 3 2 = false := by decide
example : appliesEarly 24 1 1 2 2 = true := by decide
example : appliesEarly 24 1 1 2 3 = true := by decide
example : appliesEarly 24 1 1 2 4 = false := by decide
example : appliesEarly 24 1 2 2 2 = false := by decide
example : appliesEarly 23 1 1 2 2 = false := by decide
example (y m d a p : Nat) : appliesEarly y m d a p = specApplies y m d a p := agree_scope y m d a p
end JapanTaxLaw.Heisei24Article2ParagraphScope
