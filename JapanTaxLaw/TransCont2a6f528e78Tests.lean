import JapanTaxLaw.TransCont2a6f528e78Spec

namespace JapanTaxLaw.TransCont2a6f528e78

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2a6f528e78
