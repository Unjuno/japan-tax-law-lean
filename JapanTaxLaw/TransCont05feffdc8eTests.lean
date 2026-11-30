import JapanTaxLaw.TransCont05feffdc8eSpec

namespace JapanTaxLaw.TransCont05feffdc8e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont05feffdc8e
