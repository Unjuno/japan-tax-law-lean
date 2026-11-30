import JapanTaxLaw.TransCont46f2216d4fSpec

namespace JapanTaxLaw.TransCont46f2216d4f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont46f2216d4f
