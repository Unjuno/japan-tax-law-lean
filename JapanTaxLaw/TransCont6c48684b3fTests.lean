import JapanTaxLaw.TransCont6c48684b3fSpec

namespace JapanTaxLaw.TransCont6c48684b3f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6c48684b3f
