import JapanTaxLaw.TransCont6235e1668eSpec

namespace JapanTaxLaw.TransCont6235e1668e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6235e1668e
