import JapanTaxLaw.TransCont0deae40f0fSpec

namespace JapanTaxLaw.TransCont0deae40f0f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0deae40f0f
