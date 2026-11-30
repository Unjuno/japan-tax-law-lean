import JapanTaxLaw.TransCont2e4430ca53Spec

namespace JapanTaxLaw.TransCont2e4430ca53

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2e4430ca53
