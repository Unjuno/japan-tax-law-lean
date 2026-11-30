import JapanTaxLaw.TransCont2fa813be63Spec

namespace JapanTaxLaw.TransCont2fa813be63

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2fa813be63
