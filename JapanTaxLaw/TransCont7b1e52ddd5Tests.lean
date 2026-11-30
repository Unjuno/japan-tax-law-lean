import JapanTaxLaw.TransCont7b1e52ddd5Spec

namespace JapanTaxLaw.TransCont7b1e52ddd5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont7b1e52ddd5
