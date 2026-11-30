import JapanTaxLaw.TransCont21b2f449b4Spec

namespace JapanTaxLaw.TransCont21b2f449b4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21b2f449b4
