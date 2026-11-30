import JapanTaxLaw.TransConte58a874c4eSpec

namespace JapanTaxLaw.TransConte58a874c4e

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransConte58a874c4e
