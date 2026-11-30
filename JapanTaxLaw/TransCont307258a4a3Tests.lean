import JapanTaxLaw.TransCont307258a4a3Spec

namespace JapanTaxLaw.TransCont307258a4a3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont307258a4a3
