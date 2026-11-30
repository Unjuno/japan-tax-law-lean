import JapanTaxLaw.TransCont0ca35c4023Spec

namespace JapanTaxLaw.TransCont0ca35c4023

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ca35c4023
