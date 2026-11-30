import JapanTaxLaw.TransCont301bf76b8aSpec

namespace JapanTaxLaw.TransCont301bf76b8a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont301bf76b8a
