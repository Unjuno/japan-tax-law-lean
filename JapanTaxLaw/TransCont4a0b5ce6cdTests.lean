import JapanTaxLaw.TransCont4a0b5ce6cdSpec

namespace JapanTaxLaw.TransCont4a0b5ce6cd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont4a0b5ce6cd
