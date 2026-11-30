import JapanTaxLaw.TransCont8a192ec582Spec

namespace JapanTaxLaw.TransCont8a192ec582

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont8a192ec582
