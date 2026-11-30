import JapanTaxLaw.TransCont2299627803Spec

namespace JapanTaxLaw.TransCont2299627803

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2299627803
