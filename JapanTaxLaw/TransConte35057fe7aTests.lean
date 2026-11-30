import JapanTaxLaw.TransConte35057fe7aSpec

namespace JapanTaxLaw.TransConte35057fe7a

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte35057fe7a
