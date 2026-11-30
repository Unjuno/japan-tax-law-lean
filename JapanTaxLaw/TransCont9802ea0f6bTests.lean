import JapanTaxLaw.TransCont9802ea0f6bSpec

namespace JapanTaxLaw.TransCont9802ea0f6b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9802ea0f6b
