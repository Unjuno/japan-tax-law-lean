import JapanTaxLaw.TransCont2c602f33a8Spec

namespace JapanTaxLaw.TransCont2c602f33a8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2c602f33a8
