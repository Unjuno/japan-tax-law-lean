import JapanTaxLaw.TransCont13f9cdab82Spec

namespace JapanTaxLaw.TransCont13f9cdab82

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont13f9cdab82
