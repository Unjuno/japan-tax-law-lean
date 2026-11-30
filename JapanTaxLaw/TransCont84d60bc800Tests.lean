import JapanTaxLaw.TransCont84d60bc800Spec

namespace JapanTaxLaw.TransCont84d60bc800

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont84d60bc800
