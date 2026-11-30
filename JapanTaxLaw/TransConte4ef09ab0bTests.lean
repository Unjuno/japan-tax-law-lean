import JapanTaxLaw.TransConte4ef09ab0bSpec

namespace JapanTaxLaw.TransConte4ef09ab0b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte4ef09ab0b
