import JapanTaxLaw.TransConta739f2d5acSpec

namespace JapanTaxLaw.TransConta739f2d5ac

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConta739f2d5ac
