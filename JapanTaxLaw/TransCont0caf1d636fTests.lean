import JapanTaxLaw.TransCont0caf1d636fSpec

namespace JapanTaxLaw.TransCont0caf1d636f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0caf1d636f
