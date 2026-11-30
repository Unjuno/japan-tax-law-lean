import JapanTaxLaw.TransCont96c9f76de5Spec

namespace JapanTaxLaw.TransCont96c9f76de5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont96c9f76de5
