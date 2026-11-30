import JapanTaxLaw.TransCont83e67174f8Spec

namespace JapanTaxLaw.TransCont83e67174f8

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont83e67174f8
