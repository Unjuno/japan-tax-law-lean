import JapanTaxLaw.TransCont6ab8eea313Spec

namespace JapanTaxLaw.TransCont6ab8eea313

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6ab8eea313
