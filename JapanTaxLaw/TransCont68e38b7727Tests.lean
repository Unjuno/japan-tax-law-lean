import JapanTaxLaw.TransCont68e38b7727Spec

namespace JapanTaxLaw.TransCont68e38b7727

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont68e38b7727
