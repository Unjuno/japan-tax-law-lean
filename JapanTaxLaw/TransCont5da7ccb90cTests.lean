import JapanTaxLaw.TransCont5da7ccb90cSpec

namespace JapanTaxLaw.TransCont5da7ccb90c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont5da7ccb90c
