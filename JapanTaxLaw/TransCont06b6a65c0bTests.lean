import JapanTaxLaw.TransCont06b6a65c0bSpec

namespace JapanTaxLaw.TransCont06b6a65c0b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont06b6a65c0b
