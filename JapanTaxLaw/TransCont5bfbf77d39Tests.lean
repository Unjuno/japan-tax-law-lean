import JapanTaxLaw.TransCont5bfbf77d39Spec

namespace JapanTaxLaw.TransCont5bfbf77d39

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5bfbf77d39
