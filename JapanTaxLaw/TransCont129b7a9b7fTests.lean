import JapanTaxLaw.TransCont129b7a9b7fSpec

namespace JapanTaxLaw.TransCont129b7a9b7f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont129b7a9b7f
