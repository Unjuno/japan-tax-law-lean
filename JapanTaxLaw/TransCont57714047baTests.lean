import JapanTaxLaw.TransCont57714047baSpec

namespace JapanTaxLaw.TransCont57714047ba

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont57714047ba
