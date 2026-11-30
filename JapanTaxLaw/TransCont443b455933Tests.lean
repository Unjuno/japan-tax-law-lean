import JapanTaxLaw.TransCont443b455933Spec

namespace JapanTaxLaw.TransCont443b455933

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont443b455933
