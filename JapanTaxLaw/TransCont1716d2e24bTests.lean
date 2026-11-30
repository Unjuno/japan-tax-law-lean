import JapanTaxLaw.TransCont1716d2e24bSpec

namespace JapanTaxLaw.TransCont1716d2e24b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1716d2e24b
