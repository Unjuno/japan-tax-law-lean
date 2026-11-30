import JapanTaxLaw.TransCont21d491f5e8Spec

namespace JapanTaxLaw.TransCont21d491f5e8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont21d491f5e8
