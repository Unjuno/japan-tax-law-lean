import JapanTaxLaw.TransCont6c5ed1cf93Spec

namespace JapanTaxLaw.TransCont6c5ed1cf93

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont6c5ed1cf93
