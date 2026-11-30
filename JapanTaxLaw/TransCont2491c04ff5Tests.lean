import JapanTaxLaw.TransCont2491c04ff5Spec

namespace JapanTaxLaw.TransCont2491c04ff5

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2491c04ff5
