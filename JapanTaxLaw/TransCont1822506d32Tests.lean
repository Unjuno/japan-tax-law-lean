import JapanTaxLaw.TransCont1822506d32Spec

namespace JapanTaxLaw.TransCont1822506d32

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1822506d32
