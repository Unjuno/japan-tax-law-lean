import JapanTaxLaw.TransCont2b92d5bc06Spec

namespace JapanTaxLaw.TransCont2b92d5bc06

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2b92d5bc06
