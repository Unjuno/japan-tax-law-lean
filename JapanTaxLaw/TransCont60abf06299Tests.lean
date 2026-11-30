import JapanTaxLaw.TransCont60abf06299Spec

namespace JapanTaxLaw.TransCont60abf06299

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont60abf06299
