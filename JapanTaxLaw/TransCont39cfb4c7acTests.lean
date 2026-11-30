import JapanTaxLaw.TransCont39cfb4c7acSpec

namespace JapanTaxLaw.TransCont39cfb4c7ac

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont39cfb4c7ac
