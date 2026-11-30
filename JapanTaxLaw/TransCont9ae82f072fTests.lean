import JapanTaxLaw.TransCont9ae82f072fSpec

namespace JapanTaxLaw.TransCont9ae82f072f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ae82f072f
