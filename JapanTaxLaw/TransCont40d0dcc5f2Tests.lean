import JapanTaxLaw.TransCont40d0dcc5f2Spec

namespace JapanTaxLaw.TransCont40d0dcc5f2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont40d0dcc5f2
