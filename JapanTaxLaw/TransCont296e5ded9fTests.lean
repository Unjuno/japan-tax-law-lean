import JapanTaxLaw.TransCont296e5ded9fSpec

namespace JapanTaxLaw.TransCont296e5ded9f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont296e5ded9f
