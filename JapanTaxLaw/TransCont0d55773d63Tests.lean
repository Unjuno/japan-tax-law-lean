import JapanTaxLaw.TransCont0d55773d63Spec

namespace JapanTaxLaw.TransCont0d55773d63

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0d55773d63
