import JapanTaxLaw.TransCont8a01d4f565Spec

namespace JapanTaxLaw.TransCont8a01d4f565

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8a01d4f565
