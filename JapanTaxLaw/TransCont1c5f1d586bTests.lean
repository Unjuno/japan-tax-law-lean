import JapanTaxLaw.TransCont1c5f1d586bSpec

namespace JapanTaxLaw.TransCont1c5f1d586b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1c5f1d586b
