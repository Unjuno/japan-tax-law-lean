import JapanTaxLaw.TransCont4819035c5cSpec

namespace JapanTaxLaw.TransCont4819035c5c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4819035c5c
