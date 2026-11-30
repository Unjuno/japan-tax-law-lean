import JapanTaxLaw.TransConte5d2892a6cSpec

namespace JapanTaxLaw.TransConte5d2892a6c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte5d2892a6c
