import JapanTaxLaw.TransCont87a4d6d591Spec

namespace JapanTaxLaw.TransCont87a4d6d591

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont87a4d6d591
