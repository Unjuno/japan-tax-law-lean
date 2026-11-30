import JapanTaxLaw.TransCont652ce5d66bSpec

namespace JapanTaxLaw.TransCont652ce5d66b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont652ce5d66b
