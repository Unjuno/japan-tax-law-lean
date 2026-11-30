import JapanTaxLaw.TransCont41b0ed4a2bSpec

namespace JapanTaxLaw.TransCont41b0ed4a2b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont41b0ed4a2b
