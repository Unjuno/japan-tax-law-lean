import JapanTaxLaw.TransCont1cda9ed126Spec

namespace JapanTaxLaw.TransCont1cda9ed126

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont1cda9ed126
