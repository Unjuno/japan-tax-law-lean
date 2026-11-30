import JapanTaxLaw.TransCont36f919d32eSpec

namespace JapanTaxLaw.TransCont36f919d32e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont36f919d32e
