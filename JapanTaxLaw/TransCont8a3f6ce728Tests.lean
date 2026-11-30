import JapanTaxLaw.TransCont8a3f6ce728Spec

namespace JapanTaxLaw.TransCont8a3f6ce728

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8a3f6ce728
