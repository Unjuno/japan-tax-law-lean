import JapanTaxLaw.TransCont38f60d95faSpec

namespace JapanTaxLaw.TransCont38f60d95fa

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont38f60d95fa
