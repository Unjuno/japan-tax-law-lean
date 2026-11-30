import JapanTaxLaw.TransCont848aff3c48Spec

namespace JapanTaxLaw.TransCont848aff3c48

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont848aff3c48
