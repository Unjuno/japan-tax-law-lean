import JapanTaxLaw.TransCont0169bc4f07Spec

namespace JapanTaxLaw.TransCont0169bc4f07

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0169bc4f07
