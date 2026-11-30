import JapanTaxLaw.TransCont752e89c852Spec

namespace JapanTaxLaw.TransCont752e89c852

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont752e89c852
