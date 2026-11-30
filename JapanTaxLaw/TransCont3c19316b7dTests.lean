import JapanTaxLaw.TransCont3c19316b7dSpec

namespace JapanTaxLaw.TransCont3c19316b7d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3c19316b7d
