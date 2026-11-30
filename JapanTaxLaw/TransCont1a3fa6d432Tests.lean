import JapanTaxLaw.TransCont1a3fa6d432Spec

namespace JapanTaxLaw.TransCont1a3fa6d432

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1a3fa6d432
