import JapanTaxLaw.TransCont5d2b758e34Spec

namespace JapanTaxLaw.TransCont5d2b758e34

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5d2b758e34
