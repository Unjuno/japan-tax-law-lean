import JapanTaxLaw.TransCont9ecc3b5840Spec

namespace JapanTaxLaw.TransCont9ecc3b5840

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont9ecc3b5840
