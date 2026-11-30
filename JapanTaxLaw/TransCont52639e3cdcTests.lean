import JapanTaxLaw.TransCont52639e3cdcSpec

namespace JapanTaxLaw.TransCont52639e3cdc

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont52639e3cdc
