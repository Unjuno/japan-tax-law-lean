import JapanTaxLaw.TransConte8d0b7d038Spec

namespace JapanTaxLaw.TransConte8d0b7d038

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte8d0b7d038
