import JapanTaxLaw.TransCont8ee6b7b133Spec

namespace JapanTaxLaw.TransCont8ee6b7b133

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8ee6b7b133
