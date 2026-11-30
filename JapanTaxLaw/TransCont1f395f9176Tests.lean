import JapanTaxLaw.TransCont1f395f9176Spec

namespace JapanTaxLaw.TransCont1f395f9176

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1f395f9176
