import JapanTaxLaw.TransCont0449570a9eSpec

namespace JapanTaxLaw.TransCont0449570a9e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0449570a9e
