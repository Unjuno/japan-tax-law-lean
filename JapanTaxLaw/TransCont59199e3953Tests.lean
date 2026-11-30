import JapanTaxLaw.TransCont59199e3953Spec

namespace JapanTaxLaw.TransCont59199e3953

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59199e3953
