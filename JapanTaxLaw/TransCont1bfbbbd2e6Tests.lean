import JapanTaxLaw.TransCont1bfbbbd2e6Spec

namespace JapanTaxLaw.TransCont1bfbbbd2e6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1bfbbbd2e6
