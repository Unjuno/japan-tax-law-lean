import JapanTaxLaw.TransCont572973270fSpec

namespace JapanTaxLaw.TransCont572973270f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont572973270f
