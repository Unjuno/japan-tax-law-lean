import JapanTaxLaw.TransCont68d88ece6eSpec

namespace JapanTaxLaw.TransCont68d88ece6e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont68d88ece6e
