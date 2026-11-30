import JapanTaxLaw.TransCont3cf55cbcddSpec

namespace JapanTaxLaw.TransCont3cf55cbcdd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont3cf55cbcdd
