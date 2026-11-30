import JapanTaxLaw.TransCont2cec3c4ac8Spec

namespace JapanTaxLaw.TransCont2cec3c4ac8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2cec3c4ac8
