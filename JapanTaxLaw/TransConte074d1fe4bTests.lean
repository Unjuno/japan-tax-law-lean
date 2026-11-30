import JapanTaxLaw.TransConte074d1fe4bSpec

namespace JapanTaxLaw.TransConte074d1fe4b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte074d1fe4b
