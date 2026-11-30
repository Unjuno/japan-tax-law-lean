import JapanTaxLaw.TransConte7444ce95eSpec

namespace JapanTaxLaw.TransConte7444ce95e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte7444ce95e
