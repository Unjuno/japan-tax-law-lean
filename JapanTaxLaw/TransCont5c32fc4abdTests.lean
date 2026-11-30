import JapanTaxLaw.TransCont5c32fc4abdSpec

namespace JapanTaxLaw.TransCont5c32fc4abd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5c32fc4abd
