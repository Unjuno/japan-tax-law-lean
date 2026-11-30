import JapanTaxLaw.TransConte7d226808fSpec

namespace JapanTaxLaw.TransConte7d226808f

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte7d226808f
