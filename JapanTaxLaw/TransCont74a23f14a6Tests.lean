import JapanTaxLaw.TransCont74a23f14a6Spec

namespace JapanTaxLaw.TransCont74a23f14a6

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont74a23f14a6
