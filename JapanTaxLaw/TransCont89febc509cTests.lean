import JapanTaxLaw.TransCont89febc509cSpec

namespace JapanTaxLaw.TransCont89febc509c

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont89febc509c
