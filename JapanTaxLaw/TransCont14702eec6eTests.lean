import JapanTaxLaw.TransCont14702eec6eSpec

namespace JapanTaxLaw.TransCont14702eec6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont14702eec6e
