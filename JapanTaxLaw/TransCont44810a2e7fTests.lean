import JapanTaxLaw.TransCont44810a2e7fSpec

namespace JapanTaxLaw.TransCont44810a2e7f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont44810a2e7f
