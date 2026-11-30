import JapanTaxLaw.TransCont173149ab3fSpec

namespace JapanTaxLaw.TransCont173149ab3f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont173149ab3f
