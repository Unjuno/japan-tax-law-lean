import JapanTaxLaw.TransCont486c5a5691Spec

namespace JapanTaxLaw.TransCont486c5a5691

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont486c5a5691
