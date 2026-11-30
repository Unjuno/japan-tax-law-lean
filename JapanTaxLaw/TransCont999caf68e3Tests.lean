import JapanTaxLaw.TransCont999caf68e3Spec

namespace JapanTaxLaw.TransCont999caf68e3

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont999caf68e3
