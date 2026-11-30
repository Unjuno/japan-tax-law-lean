import JapanTaxLaw.TransCont68ea01e5c4Spec

namespace JapanTaxLaw.TransCont68ea01e5c4

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont68ea01e5c4
