import JapanTaxLaw.TransCont0d3618f09bSpec

namespace JapanTaxLaw.TransCont0d3618f09b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0d3618f09b
