import JapanTaxLaw.TransCont5db4c67129Spec

namespace JapanTaxLaw.TransCont5db4c67129

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5db4c67129
