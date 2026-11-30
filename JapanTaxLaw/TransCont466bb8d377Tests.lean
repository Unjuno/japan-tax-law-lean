import JapanTaxLaw.TransCont466bb8d377Spec

namespace JapanTaxLaw.TransCont466bb8d377

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont466bb8d377
