import JapanTaxLaw.TransConte734f4ec0bSpec

namespace JapanTaxLaw.TransConte734f4ec0b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte734f4ec0b
