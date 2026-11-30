import JapanTaxLaw.TransCont55f621469bSpec

namespace JapanTaxLaw.TransCont55f621469b

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont55f621469b
