import JapanTaxLaw.TransCont887568fba9Spec

namespace JapanTaxLaw.TransCont887568fba9

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont887568fba9
