import JapanTaxLaw.TransCont75af9365f3Spec

namespace JapanTaxLaw.TransCont75af9365f3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont75af9365f3
