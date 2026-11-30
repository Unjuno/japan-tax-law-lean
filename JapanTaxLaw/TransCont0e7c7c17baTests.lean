import JapanTaxLaw.TransCont0e7c7c17baSpec

namespace JapanTaxLaw.TransCont0e7c7c17ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0e7c7c17ba
