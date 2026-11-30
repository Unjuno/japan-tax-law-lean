import JapanTaxLaw.TransCont0ff4519e74Spec

namespace JapanTaxLaw.TransCont0ff4519e74

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0ff4519e74
