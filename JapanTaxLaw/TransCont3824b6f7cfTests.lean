import JapanTaxLaw.TransCont3824b6f7cfSpec

namespace JapanTaxLaw.TransCont3824b6f7cf

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3824b6f7cf
