import JapanTaxLaw.TransCont86ec4e0b48Spec

namespace JapanTaxLaw.TransCont86ec4e0b48

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont86ec4e0b48
