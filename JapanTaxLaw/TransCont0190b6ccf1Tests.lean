import JapanTaxLaw.TransCont0190b6ccf1Spec

namespace JapanTaxLaw.TransCont0190b6ccf1

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont0190b6ccf1
