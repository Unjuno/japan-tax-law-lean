import JapanTaxLaw.TransCont5ce3b16123Spec

namespace JapanTaxLaw.TransCont5ce3b16123

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5ce3b16123
