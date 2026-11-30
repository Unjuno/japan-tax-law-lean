import JapanTaxLaw.TransCont59ed375b64Spec

namespace JapanTaxLaw.TransCont59ed375b64

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont59ed375b64
