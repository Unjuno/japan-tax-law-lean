import JapanTaxLaw.TransCont9f2b6b8e9fSpec

namespace JapanTaxLaw.TransCont9f2b6b8e9f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9f2b6b8e9f
