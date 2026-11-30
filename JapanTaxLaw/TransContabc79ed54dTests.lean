import JapanTaxLaw.TransContabc79ed54dSpec

namespace JapanTaxLaw.TransContabc79ed54d

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransContabc79ed54d
