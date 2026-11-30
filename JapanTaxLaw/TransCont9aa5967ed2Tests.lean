import JapanTaxLaw.TransCont9aa5967ed2Spec

namespace JapanTaxLaw.TransCont9aa5967ed2

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9aa5967ed2
