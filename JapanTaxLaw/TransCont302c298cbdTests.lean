import JapanTaxLaw.TransCont302c298cbdSpec

namespace JapanTaxLaw.TransCont302c298cbd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont302c298cbd
