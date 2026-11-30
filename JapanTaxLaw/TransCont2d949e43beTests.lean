import JapanTaxLaw.TransCont2d949e43beSpec

namespace JapanTaxLaw.TransCont2d949e43be

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont2d949e43be
