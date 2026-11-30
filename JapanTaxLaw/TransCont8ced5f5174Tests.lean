import JapanTaxLaw.TransCont8ced5f5174Spec

namespace JapanTaxLaw.TransCont8ced5f5174

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ced5f5174
