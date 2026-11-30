import JapanTaxLaw.TransCont45bcca18ccSpec

namespace JapanTaxLaw.TransCont45bcca18cc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont45bcca18cc
