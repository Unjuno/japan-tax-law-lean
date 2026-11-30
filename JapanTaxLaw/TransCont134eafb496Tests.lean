import JapanTaxLaw.TransCont134eafb496Spec

namespace JapanTaxLaw.TransCont134eafb496

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont134eafb496
