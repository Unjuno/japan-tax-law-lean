import JapanTaxLaw.TransCont61dfeea148Spec

namespace JapanTaxLaw.TransCont61dfeea148

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont61dfeea148
