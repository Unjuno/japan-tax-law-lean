import JapanTaxLaw.TransCont82ae4a2e1bSpec

namespace JapanTaxLaw.TransCont82ae4a2e1b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont82ae4a2e1b
