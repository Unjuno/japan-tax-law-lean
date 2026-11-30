import JapanTaxLaw.TransCont227824602eSpec

namespace JapanTaxLaw.TransCont227824602e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont227824602e
