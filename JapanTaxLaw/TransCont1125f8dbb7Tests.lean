import JapanTaxLaw.TransCont1125f8dbb7Spec

namespace JapanTaxLaw.TransCont1125f8dbb7

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1125f8dbb7
